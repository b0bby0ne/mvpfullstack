#ifndef SP500EMA_SIGNALS_MQH
#define SP500EMA_SIGNALS_MQH

#define SIGNAL_BAR_COUNT 9

enum SetupFlag
{
   SETUP_PB23  = 1,
   SETUP_PB200 = 2,
   SETUP_E01   = 4,
   SETUP_E02   = 8,
   SETUP_E03   = 16,
   SETUP_E04   = 32,
   SETUP_E05   = 64,
   SETUP_E06   = 128,
   SETUP_E07   = 256,
   SETUP_LEGACY = 511,
   SETUP_SWEEP = 512,
   SETUP_RANGE = 1024,
   SETUP_ALL   = 2047
};

enum TrendFilterMode
{
   FILTER_DISABLED = 0,
   FILTER_ALIGNED = 1,
   FILTER_STRONG = 2,
   FILTER_STRONG_CANDLE = 3
};

enum TesterEntrySide
{
   ENTRY_BOTH = 0,
   ENTRY_BUY_ONLY = 1,
   ENTRY_SELL_ONLY = 2
};

enum TesterRegimeMode
{
   REGIME_DISABLED = 0,
   REGIME_EMA_DRIFT = 1,
   REGIME_PRICE_EFFICIENCY = 2,
   REGIME_BOTH = 3
};

struct RegimeContext
{
   double emaDrift;
   double netMove;
   double pathLength;
};

struct SignalBar
{
   datetime time;
   double open;
   double high;
   double low;
   double close;
   double ema23;
   double ema200;
   double atr;
};

struct SignalMatch
{
   uint buy;
   uint sell;
};

struct PendingPullback
{
   datetime bar;
   double extreme;
   double adverse;
   double atr;
};

struct PullbackTrigger
{
   datetime anchor;
   double level;
   double adverse;
   double atr;
   double anchorAdverse;
};

struct PullbackRetest
{
   datetime breakout;
   PullbackTrigger trigger;
};

double Pb23ProtectionLevel(const PullbackTrigger &trigger, const int side, const double buffer,
                          const bool anchorOnly)
{
   const double adverse = anchorOnly ? trigger.anchorAdverse : trigger.adverse;
   return adverse - side * buffer * trigger.atr;
}

datetime ConfirmPullback(PendingPullback &pending, const SignalBar &bar, const int side, const int window,
                         const int minBars = 1)
{
   if(pending.bar == 0)
      return 0;
   const long age = bar.time - pending.bar;
   if(age <= 0)
      return 0;
   const bool intact = side * (bar.close - bar.ema23) > 0.0;
   const bool confirmed = intact && age <= window * 60 && side * (bar.close - pending.extreme) > 0.0;
   const datetime anchor = confirmed && age >= minBars * 60 ? pending.bar : 0;
   if(!intact || age >= window * 60 || confirmed)
      pending.bar = 0;
   return anchor;
}

bool ConfirmBreakoutRetest(PullbackRetest &pending, const SignalBar &bar, const int side, const int window,
                           PullbackTrigger &ready)
{
   if(pending.breakout == 0)
      return false;
   const long age = bar.time - pending.breakout;
   if(age <= 0)
      return false;

   const double closeDistance = side * (bar.close - pending.trigger.level);
   const bool intact = closeDistance >= 0.0 && side * (bar.close - bar.ema23) > 0.0;
   const double adverse = side > 0 ? bar.low : bar.high;
   const bool touched = side * (adverse - pending.trigger.level) <= 0.10 * pending.trigger.atr;
   const bool confirmed = intact && closeDistance > 0.0 && touched && age <= window * 60;
   if(confirmed)
   {
      ready = pending.trigger;
      ready.adverse = side > 0 ? MathMin(ready.adverse, adverse) : MathMax(ready.adverse, adverse);
   }
   if(!intact || age >= window * 60 || confirmed)
      pending.breakout = 0;
   return confirmed;
}

bool PassesBreakoutQuote(const PullbackTrigger &setup, const int side, const double bid, const double ask,
                         const double capATR, const bool requireBreakoutSide)
{
   if(setup.anchor == 0 || (capATR < 0.0 && !requireBreakoutSide))
      return true;
   if(bid <= 0.0 || ask < bid || setup.atr <= 0.0)
      return false;
   const double extension = side * ((side > 0 ? ask : bid) - setup.level);
   return extension >= 0.0 && (capATR < 0.0 || extension <= capATR * setup.atr);
}

enum SwingRoomStatus
{
   SWING_ROOM_CLEAR,
   SWING_ROOM_BLOCKED,
   SWING_HISTORY_INVALID
};

SwingRoomStatus CheckSwingRoom(const MqlRates &rates[], const int side, const double price, const double minimumDistance)
{
   const int count = ArraySize(rates);
   if(count < 3 || price <= 0.0)
      return SWING_HISTORY_INVALID;
   for(int i = 1; i < count; ++i)
      if(rates[i].time - rates[i - 1].time != 60)
         return SWING_HISTORY_INVALID;

   for(int i = 1; i < count - 1; ++i)
   {
      const double level = side > 0 ? rates[i].high : -rates[i].low;
      const double distance = level - side * price;
      if(distance < 0.0 || distance >= minimumDistance)
         continue;
      const double older = side > 0 ? rates[i - 1].high : -rates[i - 1].low;
      const double newer = side > 0 ? rates[i + 1].high : -rates[i + 1].low;
      if(level >= older && level > newer)
         return SWING_ROOM_BLOCKED;
   }
   return SWING_ROOM_CLEAR;
}

uint ApplyPullbackWick(const uint setups, const SignalBar &bar, const int side,
                      const double referenceATR, const double penetration)
{
   if((setups & SETUP_PB23) == 0 || penetration < 0.0)
      return setups;
   const double depth = side > 0 ? bar.ema23 - bar.low : bar.high - bar.ema23;
   return depth <= penetration * referenceATR ? setups : setups & (SETUP_ALL ^ SETUP_PB23);
}

bool UsesWideSpreadPullback(const double bid, const double ask, const double minimumSpread)
{
   return minimumSpread > 0.0 && bid > 0.0 && ask >= bid && ask - bid >= minimumSpread * (1.0 - 1e-9);
}

bool ValidIndicator(const double value)
{
   return MathIsValidNumber(value) && value != EMPTY_VALUE && value > 0.0;
}

int EmaDirection(const double fast, const double slow)
{
   if(!ValidIndicator(fast) || !ValidIndicator(slow))
      return 0;
   return (fast > slow) - (fast < slow);
}

bool ValidSignalBar(const SignalBar &bar)
{
   return bar.time > 0 && ValidIndicator(bar.ema23) && ValidIndicator(bar.ema200) &&
          ValidIndicator(bar.atr) && ValidIndicator(bar.low) && ValidIndicator(bar.high) &&
          ValidIndicator(bar.open) && ValidIndicator(bar.close) &&
          bar.low <= MathMin(bar.open, bar.close) && bar.high >= MathMax(bar.open, bar.close);
}

bool Touches(const SignalBar &bar, const double level, const double band)
{
   return bar.low <= level + band && bar.high >= level - band;
}

bool BetweenAverages(const SignalBar &bar)
{
   return bar.close > MathMin(bar.ema23, bar.ema200) && bar.close < MathMax(bar.ema23, bar.ema200);
}

bool FarFromBoth(const SignalBar &bar, const int side, const double atr)
{
   return side * (bar.close - bar.ema200) >= 1.5 * atr &&
          side * (bar.close - bar.ema23) >= 0.75 * atr;
}

bool PreviouslyFar(const SignalBar &bars[], const int from, const int side, const bool both,
                   const double atr)
{
   for(int i = from; i < SIGNAL_BAR_COUNT; ++i)
   {
      if(bars[0].time - bars[i].time != i * 60)
         break;
      if(both ? FarFromBoth(bars[i], side, atr) : side * (bars[i].close - bars[i].ema200) >= 1.5 * atr)
         return true;
   }
   return false;
}

bool E07Breakout(const SignalBar &current, const SignalBar &previous)
{
   const double atr = previous.atr;
   return previous.ema23 < previous.ema200 && current.ema23 < current.ema200 &&
          previous.close - previous.ema200 <= -1.5 * atr && previous.close < previous.ema23 &&
          Touches(previous, previous.ema23, 0.05 * atr) && current.close > current.ema23 &&
          current.close < current.ema200 && current.close - current.open >= 0.75 * atr;
}

bool E07InCorridor(const SignalBar &bar)
{
   return bar.close > bar.ema23 && bar.close < bar.ema200;
}

bool E07RetestBar(const SignalBar &bar, const double atr)
{
   return E07InCorridor(bar) && bar.close > bar.open && Touches(bar, bar.ema23, 0.05 * atr);
}

bool E07Retest(const SignalBar &bars[], const int window)
{
   if(!E07RetestBar(bars[0], bars[1].atr))
      return false;
   for(int i = 1; i <= window; ++i)
   {
      if(bars[0].time - bars[i].time != i * 60 || bars[i].time - bars[i + 1].time != 60 ||
         !E07InCorridor(bars[i]))
         return false;
      if(E07Breakout(bars[i], bars[i + 1]))
         return true;
      if(E07RetestBar(bars[i], bars[i + 1].atr))
         return false;
   }
   return false;
}

bool PassesTrendFilter(const SignalBar &bars[], const int side, const TrendFilterMode mode)
{
   if(mode == FILTER_DISABLED)
      return true;
   const int older = SIGNAL_BAR_COUNT - 1;
   if(bars[0].time - bars[older].time != older * 60)
      return false;

   const SignalBar previous = bars[1];
   const double separation = side * (previous.ema23 - previous.ema200);
   const double slope = side * (previous.ema200 - bars[older].ema200);
   if(separation <= 0.0 || slope <= 0.0)
      return false;
   if(mode == FILTER_ALIGNED)
      return true;
   if(separation < 0.5 * previous.atr || slope < 0.15 * previous.atr)
      return false;
   if(mode == FILTER_STRONG)
      return true;

   const SignalBar current = bars[0];
   const double tail = side > 0 ? current.high - current.close : current.close - current.low;
   return side * (current.close - current.open) >= 0.25 * previous.atr &&
          tail <= 0.25 * (current.high - current.low);
}

uint SelectSetupCandidates(const uint raw, const uint enabled, const bool exclusive, const bool sideAllowed)
{
   const uint selected = raw & enabled;
   if(!sideAllowed || selected == 0 || (exclusive && (raw & (raw - 1)) != 0))
      return 0;
   return selected;
}

uint ApplyPullbackGap(const uint setups, const SignalBar &bar, const int side,
                     const double referenceATR, const double minimum, const double maximum)
{
   if((setups & SETUP_PB23) == 0 || (minimum == 0.0 && maximum == 0.0))
      return setups;
   const double gap = side * (bar.ema23 - bar.ema200);
   if(gap < minimum * referenceATR || (maximum > 0.0 && gap >= maximum * referenceATR))
      return setups & (SETUP_ALL ^ SETUP_PB23);
   return setups;
}

bool PassesRegime(const RegimeContext &context, const int side, const double atr, const TesterRegimeMode mode)
{
   if(mode == REGIME_DISABLED)
      return true;
   const bool drift = side * context.emaDrift >= 0.5 * atr;
   const double directedMove = side * context.netMove;
   const bool efficient = directedMove >= atr && directedMove >= 0.15 * context.pathLength;
   if(mode == REGIME_EMA_DRIFT)
      return drift;
   if(mode == REGIME_PRICE_EFFICIENCY)
      return efficient;
   return drift && efficient;
}

double SellConfirmationVolumeScale(const SignalBar &bar, const SignalBar &earlier, const double atr, const double spread,
                                  const double minDriftATR, const double minRejectionATR, const double maxSpreadATR,
                                  const double reducedScale)
{
   const bool weakDrift = minDriftATR > 0.0 && earlier.ema23 - bar.ema23 < minDriftATR * atr;
   const bool weakRejection = minRejectionATR > 0.0 && bar.ema23 - bar.close < minRejectionATR * atr;
   const bool wide = maxSpreadATR > 0.0 && spread > maxSpreadATR * atr;
   return weakDrift || weakRejection || wide ? reducedScale : 1.0;
}

double E01ConfirmationRiskScale(const SignalBar &bar, const double atr, const int side, const double minBodyATR,
                                const double minBreakATR, const double weakRiskScale)
{
   const bool weakBody = minBodyATR > 0.0 && side * (bar.close - bar.open) < minBodyATR * atr;
   const bool weakBreak = minBreakATR > 0.0 && side * (bar.close - bar.ema23) < minBreakATR * atr;
   return weakBody || weakBreak ? weakRiskScale : 1.0;
}

uint MatchesInDirection(const SignalBar &bars[], const int side)
{
   const SignalBar current = bars[0];
   const SignalBar previous = bars[1];
   const double atr = previous.atr;
   const double touchBand = 0.05 * atr;
   const double nearBand = 0.25 * atr;
   const double strength = 0.75 * atr;
   const double current200 = side * (current.close - current.ema200);
   const double previous200 = side * (previous.close - previous.ema200);
   const double current23 = side * (current.close - current.ema23);
   const double previous23 = side * (previous.close - previous.ema23);
   const double body = side * (current.close - current.open);
   uint matches = 0;

   if(current200 > 0.0 && previous200 > 0.0)
   {
      if(current23 > 0.0 && previous23 > 0.0 && Touches(current, current.ema23, touchBand))
         matches |= SETUP_PB23;
      if(Touches(current, current.ema200, touchBand))
         matches |= SETUP_PB200;

      if(BetweenAverages(previous) && previous23 < 0.0 && current23 > 0.0)
         matches |= SETUP_E01;

      const double older200 = side * (bars[2].close - bars[2].ema200);
      const double previousExtreme = (side > 0 ? previous.high : previous.low);
      if(previous200 <= nearBand && older200 > 0.0 && older200 <= nearBand &&
         bars[0].time - bars[2].time == 120 && current200 > nearBand &&
         side * (current.close - previousExtreme) > 0.0 && body > 0.0 &&
         PreviouslyFar(bars, 3, side, false, atr))
         matches |= SETUP_E03;

      if(body >= strength && FarFromBoth(current, side, atr) && !FarFromBoth(previous, side, atr))
         matches |= SETUP_E04;

      if(side > 0 && body > 0.0)
      {
         if(current23 > 0.0 && previous23 < 0.0 && previous.open - previous.close >= strength &&
            Touches(current, current.ema23, touchBand) && PreviouslyFar(bars, 2, side, true, atr))
            matches |= SETUP_E05;
         if(Touches(current, current.ema200, touchBand) && PreviouslyFar(bars, 2, side, false, atr))
            matches |= SETUP_E06;
      }
   }

   if(previous200 < 0.0 && previous23 < 0.0 && current200 > 0.0 && current23 > 0.0 && body >= strength)
      matches |= SETUP_E02;

   return matches;
}

bool PullbackSweep(const SignalBar &bars[], const int side, const int lookback)
{
   const SignalBar current = bars[0];
   const double atr = bars[1].atr;
   if(side * (current.close - current.ema200) <= 0.0 || side * (current.ema23 - current.ema200) <= 0.0 ||
      side * (current.close - current.open) <= 0.0)
      return false;

   double level = side > 0 ? bars[1].low : -bars[1].high;
   for(int i = 2; i <= lookback; ++i)
   {
      if(current.time - bars[i].time != i * 60)
         return false;
      level = MathMin(level, side > 0 ? bars[i].low : -bars[i].high);
   }
   const double extreme = side > 0 ? current.low : -current.high;
   return extreme <= level - 0.05 * atr && side * current.close >= level + 0.05 * atr;
}

bool RangeReversion(const SignalBar &bars[], const int side, const double minimumDistanceATR)
{
   const SignalBar current = bars[0];
   const SignalBar previous = bars[1];
   const int older = SIGNAL_BAR_COUNT - 1;
   const double atr = previous.atr;
   if(current.time - bars[older].time != older * 60 ||
      MathAbs(previous.ema23 - previous.ema200) > 2.0 * atr ||
      MathAbs(previous.ema200 - bars[older].ema200) > 0.25 * atr)
      return false;

   const double adverse = side > 0 ? current.low : current.high;
   return side * (current.close - current.open) >= 0.10 * atr &&
          side * (previous.ema23 - current.close) >= minimumDistanceATR * atr &&
          side * (previous.ema23 - adverse) >= (minimumDistanceATR + 0.25) * atr;
}

bool EvaluateSignals(const SignalBar &bars[], const uint enabled, SignalMatch &result,
                     const bool requireE07Retest = false, const int e07RetestWindow = 1, const int sweepLookback = 3,
                     const double rangeMinDistanceATR = 0.75)
{
   result.buy = 0;
   result.sell = 0;
   if(ArraySize(bars) < SIGNAL_BAR_COUNT)
      return false;
   for(int i = 0; i < SIGNAL_BAR_COUNT; ++i)
      if(!ValidSignalBar(bars[i]))
         return false;
   if(bars[0].time - bars[1].time != 60)
      return false;

   result.buy = MatchesInDirection(bars, 1) & enabled;
   result.sell = MatchesInDirection(bars, -1) & enabled;
   if((enabled & SETUP_E07) != 0 &&
      (requireE07Retest ? E07Retest(bars, MathMin(e07RetestWindow, SIGNAL_BAR_COUNT - 2)) : E07Breakout(bars[0], bars[1])))
      result.buy |= SETUP_E07;
   if((enabled & SETUP_SWEEP) != 0 && sweepLookback >= 2 && sweepLookback < SIGNAL_BAR_COUNT)
   {
      if(PullbackSweep(bars, 1, sweepLookback))
         result.buy |= SETUP_SWEEP;
      if(PullbackSweep(bars, -1, sweepLookback))
         result.sell |= SETUP_SWEEP;
   }
   if((enabled & SETUP_RANGE) != 0)
   {
      if(RangeReversion(bars, 1, rangeMinDistanceATR))
         result.buy |= SETUP_RANGE;
      if(RangeReversion(bars, -1, rangeMinDistanceATR))
         result.sell |= SETUP_RANGE;
   }
   return true;
}

string SetupNames(const uint setupMask)
{
   const string names[] = {"PB23", "PB200", "E01", "E02", "E03", "E04", "E05", "E06", "E07", "SWEEP", "RANGE"};
   string result = "";
   for(int i = 0; i < ArraySize(names); ++i)
      if((setupMask & (1 << i)) != 0)
         result += (result == "" ? "" : ",") + names[i];
   return result;
}

#endif
