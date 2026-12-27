#ifndef SP500EMA_RC3_MQH
#define SP500EMA_RC3_MQH
// Bits 0..6 are the RC2 controls. All new gates apply only to single-setup sells.
#define RC3_DEPTH 128
#define RC3_COUNTER 256
#define RC3_BREAK 512
#define RC3_COST 1024
#define RC3_GIVEBACK 2048
#define RC3_TAPER 4096

bool RC3Pass(uint rules,uint setup,int side,double bid,double ask,double atr,
             double ema23,double slope,double close,double previousLow)
{
   if(side!=-1 || (setup!=SETUP_E02 && setup!=SETUP_E01) || rules<128) return true;
   if(atr<=0 || bid<=0 || ask<bid) return false;
   const double depth=ema23-bid;
   if(setup==SETUP_E02)
   {
      if((rules & RC3_DEPTH)!=0 && depth<0.5*atr) return false;
      if((rules & RC3_COUNTER)!=0 && slope>0.02*atr && depth<0.5*atr) return false;
   }
   if(setup==SETUP_E01 && slope < -0.05*atr)
   {
      if((rules & RC3_BREAK)!=0 && depth<0.25*atr && close>=previousLow) return false;
      if((rules & RC3_COST)!=0 && ask-bid>0.22*atr) return false;
   }
   return true;
}

bool RC3FailedRecovery(uint rules,uint setup,int side,double initialATR,double mfe,
                       double fill,double ask,double close,double ema23,double ema200)
{
   return (rules & RC3_GIVEBACK)!=0 && setup==SETUP_PB23 && side==-1 &&
          initialATR>0 && mfe>=0.8*initialATR && ask>=fill+2.0*initialATR &&
          close>ema23 && close>ema200;
}

double RC3Size(uint rules,uint setup,int side,double atr,double bid,double ask,double ema23,double slope)
{
   if((rules & RC3_TAPER)==0 || side!=-1 || atr<=0) return 1.0;
   if(setup==SETUP_E01 && slope < -0.05*atr && ask-bid>0.22*atr) return 0.5;
   if(setup==SETUP_E02 && ema23-bid<0.5*atr) return 0.5;
   return 1.0;
}
#endif
