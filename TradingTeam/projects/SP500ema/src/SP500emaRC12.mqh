#ifndef SP500EMA_RC12_MQH
#define SP500EMA_RC12_MQH
input uint InpRC12Rules=0;
#define RC12_BRAKE 1
#define RC12_SELL 2
#define RC12_COST 4
#define RC12_SOFT 8
#define RC12_WIDE 16

bool RC12Valid(uint rules)
{
   return rules<=31 && (rules&24)!=24 && (rules==0 || (rules&7)!=0);
}

// Use only the quote before the request and indicators on closed candles.
bool RC12Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double slope)
{
   const bool buy=(rules&RC12_COST)!=0 && setup==SETUP_E04 && side==1;
   const bool sell=(rules&RC12_SELL)!=0 && setup==(SETUP_PB23|SETUP_E04) && side==-1;
   if(!buy && !sell) return true;
   if(bid<=0 || ask<bid || atr<=0 || !MathIsValidNumber(ask+bid+atr+slope)) return false;
   const bool soft=(rules&RC12_SOFT)!=0, wide=(rules&RC12_WIDE)!=0;
   const double limit=buy?(soft?0.35:(wide?0.33:0.34)):(soft?0.225:(wide?0.175:0.20));
   const double trend=soft?0.10:(wide?0.15:0.125);
   return ask-bid < limit*atr || side*slope >= trend*atr;
}

// Checked on M1 bar changes per ticket. Do not apply after gaps or on other signals.
bool RC12Brake(uint rules,uint setup,int side,long elapsed,double atr,double loss,double mfe)
{
   if((rules&RC12_BRAKE)==0 || setup!=SETUP_E04 || side!=1 ||
      elapsed<180 || elapsed>=240 || atr<=0 || mfe<0 || !MathIsValidNumber(atr+loss+mfe)) return false;
   const double limit=(rules&RC12_SOFT)!=0 ? 3.5 : ((rules&RC12_WIDE)!=0 ? 2.5 : 3.0);
   return loss>=limit*atr && mfe<1.25*atr;
}
#endif
