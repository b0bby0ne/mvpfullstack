#ifndef SP500EMA_RC14_MQH
#define SP500EMA_RC14_MQH
input uint InpRC14Rules = 0;
#define RC14_LOCK   1
#define RC14_SHIELD 2
#define RC14_SWEEP  4
#define RC14_LATE   8
#define RC14_MILD   16
#define RC14_TIGHT  32

bool RC14Valid(uint rules)
{
   return rules<=47 && (rules==0 || (rules & 15)!=0);
}

bool RC14Allow(uint rules,uint setup,int side,double bid,double atr,double ema23,double slope)
{
   if((rules & RC14_LATE)==0 || setup!=SETUP_E01 || side!=-1) return true;
   if(atr<=0 || bid<=0 || ema23<=0) return false;
   const double stretch=(rules & RC14_MILD)!=0 ? 0.85 : (rules & RC14_TIGHT)!=0 ? 0.65 : 0.75;
   return slope<=-0.10*atr || ema23-bid<stretch*atr;
}

// Price distance per position. Preserve any earlier trigger from the existing rules.
double RC14BreakEven(uint rules,uint setup,int side,double signalATR,double original)
{
   if(signalATR<=0 || signalATR==EMPTY_VALUE || !MathIsValidNumber(signalATR)) return original;
   double level=0;
   if((rules & RC14_LOCK)!=0 && setup==SETUP_E01 && side==-1) level=0.65;
   if((rules & RC14_SHIELD)!=0 && setup==SETUP_E04 && side==1) level=0.75;
   if((rules & RC14_SWEEP)!=0 && setup==SETUP_SWEEP && side==-1) level=1.05;
   if(level<=0) return original;
   if((rules & RC14_MILD)!=0) level+=0.10;
   if((rules & RC14_TIGHT)!=0) level-=0.10;
   return original>0 ? MathMin(original,level*signalATR) : level*signalATR;
}
#endif
