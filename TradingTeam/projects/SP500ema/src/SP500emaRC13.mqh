#ifndef SP500EMA_RC13_MQH
#define SP500EMA_RC13_MQH
input uint InpRC13Rules=0;
#define RC13_SNAP 1
#define RC13_E03 2
#define RC13_SWEEP 4
#define RC13_PULL 8
#define RC13_EASE 16
#define RC13_FIRM 32

bool RC13Valid(uint rules)
{
   return rules<64 && (rules&48)!=48 && (rules==0 || (rules&15)!=0);
}

// Exact setup masks only. Compare with the quote before the execution delay.
bool RC13Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double ema23,double slope)
{
   const bool e03=(rules&RC13_E03)!=0 && setup==SETUP_E03;
   const bool pull=(rules&RC13_PULL)!=0 && setup==SETUP_PB23 && side==-1;
   const bool sweep=(rules&RC13_SWEEP)!=0 && setup==SETUP_SWEEP && side==-1;
   if(!e03 && !pull && !sweep) return true;
   if(atr<=0 || bid<=0 || ask<bid || ema23<=0 || !MathIsValidNumber(bid+ask+atr+ema23+slope)) return false;
   const bool mild=(rules&RC13_EASE)!=0, strong=(rules&RC13_FIRM)!=0;
   if(e03)
      return side*((side==1?ask:bid)-ema23)<=0 || ask-bid < (mild?0.15:(strong?0.10:0.125))*atr;
   if(pull)
      return ema23-bid < (mild?1.0:(strong?0.5:0.75))*atr || -slope >= (mild?0.08:(strong?0.12:0.10))*atr;
   return bid>=ema23 || atr < (mild?0.0009:(strong?0.0007:0.0008))*bid;
}

// On the first closed minute only. The previous candle is the entry signal candle.
bool RC13Snap(uint rules,uint setup,int side,long age,double atr,double gap,double loss,double mfe)
{
   if((rules&RC13_SNAP)==0 || setup!=SETUP_E04 || side!=1 || age<60 || age>=120 ||
      atr<=0 || mfe<0 || !MathIsValidNumber(atr+gap+loss+mfe)) return false;
   const bool mild=(rules&RC13_EASE)!=0, strong=(rules&RC13_FIRM)!=0;
   return gap >= (mild?2.75:(strong?2.25:2.5))*atr && loss >= (mild?1.5:(strong?1.0:1.25))*atr && mfe<atr;
}
#endif
