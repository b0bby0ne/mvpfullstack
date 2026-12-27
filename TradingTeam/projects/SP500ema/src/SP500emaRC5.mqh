#ifndef SP500EMA_RC5_MQH
#define SP500EMA_RC5_MQH
#define RC5_ROOM   524288
#define RC5_HEAT  1048576
#define RC5_FLEX  2097152
#define RC5_WIDE  4194304

// Bid/ask are the decision quotes. The ATR predates the completed signal bar.
bool RC5Allow(uint rules,uint setup,int side,double bid,double ask,double atr,double ema200,double slope)
{
   if((rules & RC5_ROOM)!=0 && side==1 && setup==(SETUP_PB23|SETUP_PB200) && slope>=0)
      return atr>0 && ask>=ema200+0.5*atr;
   if((rules & RC5_HEAT)!=0 && side==-1 && setup==SETUP_PB23)
      return atr>0 && bid>0 && atr<=0.0005*bid;
   return true;
}

// Only SWEEP sells. Spread is sampled once at the first observation of the ticket.
double RC5Distance(uint rules,uint setup,int side,double spreadATR,double original)
{
   if(side!=-1 || setup!=SETUP_SWEEP || spreadATR<=0) return original;
   if((rules & RC5_WIDE)!=0 && spreadATR>=0.25) return MathMax(original,1.45);
   if((rules & RC5_FLEX)!=0)
      return original+MathMin(0.20,MathMax(0.0,spreadATR-0.15));
   return original;
}
#endif
