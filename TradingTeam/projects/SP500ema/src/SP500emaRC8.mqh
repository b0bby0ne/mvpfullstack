#ifndef SP500EMA_RC8_MQH
#define SP500EMA_RC8_MQH
input uint InpRC8Rules=0;
#define RC8_TREND 1
#define RC8_NEAR 2
#define RC8_GUARD 4
#define RC8_SOFT 8
#define RC8_BROAD 16

bool RC8Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double ema23,double ema200,double slope)
{
   if((rules & (RC8_TREND|RC8_NEAR))==0 || setup!=SETUP_SWEEP || side!=-1) return true;
   if(bid<=0 || ask<bid || atr<=0 || ema23<=0 || ema200<=0) return false;
   const double step=(rules & RC8_SOFT)!=0 ? 1.0 : ((rules & RC8_BROAD)!=0 ? -1.0 : 0.0);
   // Avoid expensive shorts far below EMA200 unless the decline is strong.
   if((rules & RC8_TREND)!=0 && ask-bid>=(0.15+0.025*step)*atr &&
      ema200-bid>=(3.0+0.25*step)*atr && -slope<(0.25-0.025*step)*atr) return false;
   if((rules & RC8_NEAR)!=0 && MathAbs(ema200-ema23)<(2.0-0.2*step)*atr && bid<ema23) return false;
   return true;
}

// Evaluate once on a new M1 bar, against the initial stop distance of this ticket.
bool RC8Guard(uint rules,uint setup,int side,long age,double risk,double loss)
{
   return (rules & RC8_GUARD)!=0 && setup==SETUP_SWEEP && side==-1 &&
          age>=180 && age<240 && risk>0 && loss>=0.5*risk;
}
#endif
