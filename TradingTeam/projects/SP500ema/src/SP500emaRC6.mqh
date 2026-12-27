#ifndef SP500EMA_RC6_MQH
#define SP500EMA_RC6_MQH
#define RC6_CHASE  8388608
#define RC6_STALL  16777216
#define RC6_LOCK   33554432
#define RC6_GUARD  67108864
#define RC6_SLOPE  134217728

bool RC6DualBuy(uint setup,int side)
{
   return side==1 && setup==(SETUP_PB23|SETUP_PB200);
}

// Only use completed candles and the quote available before sending the order.
bool RC6Allow(uint rules,uint setup,int side,double atr,double ask,double ema200,double slope)
{
   if((rules & RC6_CHASE)!=0 && RC6DualBuy(setup,side))
      return atr>0 && ask<ema200+atr;
   if((rules & RC6_SLOPE)!=0 && side==1 && setup==(SETUP_PB23|SETUP_E04))
      return atr>0 && slope>=0.03*atr;
   return true;
}

bool RC6Stalled(uint rules,uint setup,int side,long age,double atr,double loss,double mfe)
{
   return (rules & RC6_STALL)!=0 && RC6DualBuy(setup,side) && atr>0 &&
          age>=300 && age<360 && loss>=atr && mfe<0.75*atr;
}

double RC6BreakEven(uint rules,uint setup,int side,double original)
{
   if((rules & RC6_LOCK)==0 || !RC6DualBuy(setup,side)) return original;
   return original>0 ? MathMin(original,0.75) : 0.75;
}

double RC6Stop(uint rules,uint setup,int side,double original)
{
   if((rules & RC6_GUARD)!=0 && side==1 && setup==(SETUP_PB23|SETUP_E04))
      return MathMin(12.0,original);
   return original;
}
#endif
