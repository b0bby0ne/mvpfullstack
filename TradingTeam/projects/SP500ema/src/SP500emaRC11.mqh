#ifndef SP500EMA_RC11_MQH
#define SP500EMA_RC11_MQH
input uint InpRC11Rules=0;
#define RC11_LATE  1
#define RC11_HEAT  2
#define RC11_CAP   4
#define RC11_SOFT  8
#define RC11_WIDE 16

bool RC11Valid(uint rules)
{
   return rules<=31 && ((rules & RC11_SOFT)==0 || (rules & RC11_WIDE)==0);
}

// Quote is observed before the 200 ms tester delay. Indicators use completed bars.
bool RC11Allow(uint rules,uint setup,int side,double ask,double atr,double ema23,double slope)
{
   if(side!=1) return true;
   const bool late=(rules & RC11_LATE)!=0 && setup==SETUP_E01;
   const bool heat=(rules & RC11_HEAT)!=0 && setup==(SETUP_PB23|SETUP_E04);
   if(!late && !heat) return true;
   if(ask<=0 || atr<=0 || ema23<=0) return false;
   const bool soft=(rules & RC11_SOFT)!=0;
   const bool wide=(rules & RC11_WIDE)!=0;
   if(late) return ask-ema23 < (soft?0.85:(wide?0.75:0.80))*atr;
   return atr < (soft?0.00065:(wide?0.00055:0.00060))*ask ||
          slope >= (soft?0.18:(wide?0.22:0.20))*atr;
}

double RC11Stop(uint rules,uint setup,int side,double original)
{
   if((rules & RC11_CAP)==0 || setup!=SETUP_E02 || side!=-1 || original<=0) return original;
   return MathMin(original,(rules & RC11_SOFT)!=0 ? 9.0 : ((rules & RC11_WIDE)!=0 ? 7.0 : 8.0));
}
#endif
