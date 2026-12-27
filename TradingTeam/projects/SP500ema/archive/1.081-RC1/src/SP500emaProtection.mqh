#ifndef SP500EMA_PROTECTION_MQH
#define SP500EMA_PROTECTION_MQH

double DailyEntryRiskMultiplier(const double startingBalance, const double net, const double lossLimit,
                                const double softLoss, const double reduced)
{
   if(startingBalance <= 0.0 || net <= -startingBalance * lossLimit / 100.0)
      return 0.0;
   if(softLoss > 0.0 && net <= -startingBalance * softLoss / 100.0)
      return reduced;
   return 1.0;
}

double RiskLimitedVolume(const double affordable, const double minimum, const double maximum, const double step,
                         const double preferredScale)
{
   const double requested = MathMin(maximum, affordable * preferredScale);
   const double volume = NormalizeDouble(MathFloor(requested / step + 1e-9) * step, 8);
   if(volume >= minimum && volume <= maximum)
      return volume;
   if(preferredScale < 1.0)
   {
      const double firstStep = NormalizeDouble(MathCeil(minimum / step - 1e-9) * step, 8);
      if(firstStep >= minimum && firstStep <= MathMin(maximum, affordable))
         return firstStep;
   }
   return 0.0;
}

double TrailingReferenceATR(const double liveATR, const double entryATR, const double weight, const bool capOnly)
{
   if(entryATR <= 0.0 || weight <= 0.0 || (capOnly && liveATR <= entryATR))
      return liveATR;
   return liveATR + weight * (entryATR - liveATR);
}

double AdverseEntryPrice(const int side, const double price, const ulong deviationPoints, const double point)
{
   const double deviation = (double)deviationPoints * point;
   return side > 0 ? price + deviation : price - deviation;
}

bool EmaProtectionBroken(const int side, const double close, const double ema, const double band)
{
   return side * (close - ema) < -band;
}

double RoundToTick(const double value, const double tickSize, const int digits, const bool up)
{
   const double ticks = value / tickSize;
   const double rounded = up ? MathCeil(ticks - 1e-8) : MathFloor(ticks + 1e-8);
   return NormalizeDouble(rounded * tickSize, digits);
}

double ConservativeSizingStop(const int side, const double quote, const double stop, const double distance,
                              const double tickSize, const int digits)
{
   if(distance <= 0.0)
      return stop;
   const double reference = RoundToTick(quote - side * distance, tickSize, digits, side < 0);
   return side > 0 ? MathMin(stop, reference) : MathMax(stop, reference);
}

double LimitEntryPrice(const int side, const double quote, const double offset, const double brokerDistance,
                       const double tickSize, const int digits)
{
   return RoundToTick(quote - side * MathMax(offset, brokerDistance), tickSize, digits, side < 0);
}

bool CalculateTrailingStop(const int side, const double price, const double entry, const double oldStop,
                           const double triggerDistance, const double trailingDistance, const double minimumStep,
                           const double tickSize, const int digits, double &nextStop)
{
   if(oldStop <= 0.0 || tickSize <= 0.0 || side * (price - entry) < triggerDistance)
      return false;
   const double candidate = RoundToTick(price - side * trailingDistance, tickSize, digits, side < 0);
   if(candidate <= 0.0 || side * (candidate - oldStop) < MathMax(minimumStep, tickSize) - tickSize * 1e-8)
      return false;
   nextStop = candidate;
   return true;
}

bool CalculateBreakEvenStop(const int side, const double price, const double entry, const double oldStop,
                            const double triggerDistance, const double brokerDistance,
                            const double tickSize, const int digits, double &nextStop)
{
   if(oldStop <= 0.0 || tickSize <= 0.0 || triggerDistance <= 0.0 || side * (price - entry) < triggerDistance)
      return false;
   const double candidate = RoundToTick(entry, tickSize, digits, side < 0);
   const double tolerance = tickSize * 1e-8;
   if(candidate <= 0.0 || side * (candidate - oldStop) < tickSize - tolerance ||
      side * (price - candidate) < brokerDistance - tolerance)
      return false;
   nextStop = candidate;
   return true;
}

#endif
