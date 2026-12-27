#ifndef SP500EMA_LANE_RISK_MQH
#define SP500EMA_LANE_RISK_MQH

#define LaneRiskBuckets 22
#define LaneRiskMaxLookback 64

int LaneRiskIndex(uint setup, const int side)
{
   if(setup == 0 || (setup & (setup - 1)) != 0 || (side != 1 && side != -1))
      return -1;
   int index = 0;
   for(; setup > 1; setup >>= 1)
      index += 2;
   index += side < 0 ? 1 : 0;
   return index < LaneRiskBuckets ? index : -1;
}

class ClosedLaneRisk
{
private:
   int window;
   int filled[LaneRiskBuckets];
   int next[LaneRiskBuckets];
   double outcomes[LaneRiskBuckets][LaneRiskMaxLookback];

public:
   void Reset(const int lookback)
   {
      window = lookback;
      ArrayInitialize(filled, 0);
      ArrayInitialize(next, 0);
   }

   bool Record(const int index, const double netPerLot)
   {
      if(window <= 0 || window > LaneRiskMaxLookback || index < 0 || index >= LaneRiskBuckets ||
         !MathIsValidNumber(netPerLot))
         return false;
      outcomes[index][next[index]] = netPerLot;
      next[index] = (next[index] + 1) % window;
      if(filled[index] < window)
         ++filled[index];
      return true;
   }

   double Multiplier(const int index, const double threshold, const double reduced) const
   {
      if(window <= 0 || index < 0 || index >= LaneRiskBuckets || filled[index] < window)
         return 1.0;
      double gains = 0.0, losses = 0.0;
      for(int i = 0; i < window; ++i)
      {
         gains += MathMax(0.0, outcomes[index][i]);
         losses -= MathMin(0.0, outcomes[index][i]);
      }
      return losses > 0.0 && gains < threshold * losses ? reduced : 1.0;
   }
};

#endif
