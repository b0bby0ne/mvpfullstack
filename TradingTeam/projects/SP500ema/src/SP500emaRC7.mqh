#ifndef SP500EMA_RC7_MQH
#define SP500EMA_RC7_MQH
// Separate input keeps the 32-bit RC2 through RC6 configuration intact.
input uint InpRC7Rules = 0;
#define RC7_COST   1
#define RC7_DEPTH  2
#define RC7_RANGE  4
#define RC7_LOCK   8
#define RC7_SOFT   16

// SOFT is a neighbouring-threshold check for the three entry gates.
bool RC7Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double ema23)
{
   if((rules & (RC7_COST|RC7_DEPTH|RC7_RANGE))==0) return true;
   const bool cost=(rules & RC7_COST)!=0 && side==1 && setup==SETUP_SWEEP;
   const bool depth=(rules & RC7_DEPTH)!=0 && side==-1 && setup==SETUP_E02;
   const bool range=(rules & RC7_RANGE)!=0 && side==-1 && setup==SETUP_PB23;
   if(!cost && !depth && !range) return true;
   if(atr<=0 || bid<=0 || ask<bid || ema23<=0) return false;
   const bool soft=(rules & RC7_SOFT)!=0;
   if(cost) return ask-bid<(soft?0.27:0.25)*atr || ask-ema23<(soft?0.60:0.50)*atr;
   if(depth) return ema23-bid<(soft?2.25:2.00)*atr;
   return atr<(soft?0.000425:0.0004)*bid || ema23-bid<(soft?0.85:0.75)*atr;
}

double RC7BreakEven(uint rules,uint setup,int side,double original)
{
   if((rules & RC7_LOCK)==0 || side!=-1 || setup!=SETUP_SWEEP) return original;
   return original>0 ? MathMin(original,1.25) : 1.25;
}
#endif
