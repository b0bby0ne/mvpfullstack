#ifndef SP500EMA_RC10_MQH
#define SP500EMA_RC10_MQH
input uint InpRC10Rules=0;
#define RC10_GATE 1
#define RC10_BUFFER 2
#define RC10_DEEP 4
#define RC10_TIGHT 8
#define RC10_SOFT 16

bool RC10Valid(uint rules)
{
   const uint mode=rules & (RC10_BUFFER|RC10_DEEP|RC10_TIGHT);
   return rules<=31 && (mode==0 || (mode & (mode-1))==0) &&
          ((rules & RC10_SOFT)==0 || (rules & RC10_GATE)!=0);
}

bool RC10Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double ema23,double ema200)
{
   if((rules & RC10_GATE)==0 || side!=-1 || setup!=SETUP_E04) return true;
   if(atr<=0 || bid<=0 || ask<bid || ema23<=0 || ema200<=0) return false;
   const bool soft=(rules & RC10_SOFT)!=0;
   return ask-bid<(soft?0.25:0.24)*atr || ema200-ema23<(soft?6.0:5.0)*atr;
}

double RC10Stop(uint rules,uint setup,int side,double original)
{
   if(original<=0 || side!=1 || setup!=SETUP_E07) return original;
   if((rules & RC10_BUFFER)!=0) return 1.75;
   if((rules & RC10_DEEP)!=0) return 2.0;
   if((rules & RC10_TIGHT)!=0) return 1.25;
   return original;
}
#endif
