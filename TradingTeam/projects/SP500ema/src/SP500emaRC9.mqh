#ifndef SP500EMA_RC9_MQH
#define SP500EMA_RC9_MQH
input uint InpRC9Rules=0;
#define RC9_DRIFT 1
#define RC9_ROOM 2
#define RC9_STRETCH 4
#define RC9_SOFT 8
#define RC9_WIDE 16

// Only quotes and closed-bar indicators available at the entry decision.
bool RC9Allow(uint rules,uint setup,int side,double bid,double ask,double atr,
              double ema23,double ema200,double slope)
{
   const bool drift=(rules & RC9_DRIFT)!=0 && setup==SETUP_PB23 && side==-1;
   const bool room=(rules & RC9_ROOM)!=0 && setup==SETUP_E07 && side==1;
   const bool stretch=(rules & RC9_STRETCH)!=0 && setup==(SETUP_E01|SETUP_E04) && side==-1;
   if(!drift && !room && !stretch) return true;
   if(atr<=0 || ema23<=0 || ema200<=0 || bid<=0 || ask<bid) return false;
   const double gap=ema200-ema23;
   const bool soft=(rules & RC9_SOFT)!=0;
   const bool wide=(rules & RC9_WIDE)!=0;
   if(drift)
   {
      const double minGap=soft?1.25:(wide?0.75:1.0);
      const double minCost=soft?0.225:(wide?0.175:0.20);
      const double minFall=soft?0.09:(wide?0.11:0.10);
      return gap<minGap*atr || ask-bid<minCost*atr || -slope>=minFall*atr;
   }
   // E07 needs a preceding selloff, reject a flat EMA200.
   if(room) return -slope>=(soft?0.13:(wide?0.15:0.14))*atr;
   return gap<6.0*atr;
}
#endif
