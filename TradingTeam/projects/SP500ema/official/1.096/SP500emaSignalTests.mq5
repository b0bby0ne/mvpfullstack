#property strict

#include "../src/SP500emaSignals.mqh"
#include "../src/SP500emaProtection.mqh"
#include "../src/SP500emaResearch.mqh"
#include "../src/SP500emaLaneRisk.mqh"
#include "../src/SP500emaDemo.mqh"
#include "../src/SP500emaRC2.mqh"
#include "../src/SP500emaRC3.mqh"
#include "../src/SP500emaRC4.mqh"
#include "../src/SP500emaRC5.mqh"
#include "../src/SP500emaRC6.mqh"
#include "../src/SP500emaRC7.mqh"
#include "../src/SP500emaRC8.mqh"
#include "../src/SP500emaRC9.mqh"
#include "../src/SP500emaRC10.mqh"
#include "../src/SP500emaRC10Pause.mqh"
#include "../src/SP500emaRC11.mqh"
#include "../src/SP500emaRC12.mqh"
#include "../src/SP500emaRC13.mqh"
#include "../src/SP500emaRC14.mqh"

int passed = 0;
int failed = 0;

void Expect(const bool condition, const string label)
{
   if(condition)
      ++passed;
   else
   {
      ++failed;
      Print("FAIL ", label);
   }
}

void Prices(SignalBar &bar, const double open, const double low, const double high, const double close)
{
   bar.open = open;
   bar.low = low;
   bar.high = high;
   bar.close = close;
}

void DefaultBars(SignalBar &bars[])
{
   for(int i = 0; i < SIGNAL_BAR_COUNT; ++i)
   {
      bars[i].time = (datetime)(3600 - i * 60);
      bars[i].ema23 = 101.0;
      bars[i].ema200 = 100.0;
      bars[i].atr = 2.0;
      Prices(bars[i], 102.0, 101.8, 102.2, 102.0);
   }
}

void Reflect(SignalBar &bars[])
{
   for(int i = 0; i < SIGNAL_BAR_COUNT; ++i)
   {
      const double originalLow = bars[i].low;
      Prices(bars[i], 300.0 - bars[i].open, 300.0 - bars[i].high, 300.0 - originalLow, 300.0 - bars[i].close);
      bars[i].ema23 = 300.0 - bars[i].ema23;
      bars[i].ema200 = 300.0 - bars[i].ema200;
   }
}

void ExpectSetup(SignalBar &bars[], const uint setup, const string name, const bool mirror)
{
   SignalMatch result;
   Expect(EvaluateSignals(bars, setup, result) && result.buy == setup && result.sell == 0, name + " Buy");
   if(mirror)
   {
      Reflect(bars);
      Expect(EvaluateSignals(bars, setup, result) && result.sell == setup && result.buy == 0, name + " Sell");
      Reflect(bars);
   }
}

void TestSignals()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   SignalMatch result;

   DefaultBars(bars);
   Prices(bars[0], 102.0, 100.9, 102.4, 102.2);
   ExpectSetup(bars, SETUP_PB23, "PB23", true);
   Expect(EvaluateSignals(bars, SETUP_PB200, result) && result.buy == 0, "Setup mask filters PB23");

   Prices(bars[0], 102.0, 99.98, 102.4, 102.1);
   ExpectSetup(bars, SETUP_PB200, "PB200", true);
   const uint both = SETUP_PB23 | SETUP_PB200;
   Expect(EvaluateSignals(bars, both, result) && result.buy == both, "Both pullbacks on one candle");
   Expect(SetupNames(both) == "PB23,PB200", "Combined names");
   bars[2].atr = EMPTY_VALUE;
   Expect(!EvaluateSignals(bars, both, result) && result.buy == 0 && result.sell == 0, "Invalid indicator buffer");
   DefaultBars(bars);
   bars[0].time += 60;
   Expect(!EvaluateSignals(bars, both, result), "Gap before confirmation");

   DefaultBars(bars);
   Prices(bars[1], 100.7, 100.5, 100.8, 100.6);
   Prices(bars[0], 100.6, 100.5, 101.6, 101.5);
   ExpectSetup(bars, SETUP_E01, "E01", true);
   Prices(bars[0], 100.6, 100.5, 101.6, 100.9);
   Expect(EvaluateSignals(bars, SETUP_E01, result) && result.buy == 0, "E01 wick without close outside");

   DefaultBars(bars);
   Prices(bars[1], 99.0, 98.9, 99.1, 99.0);
   Prices(bars[0], 99.0, 98.8, 102.1, 102.0);
   ExpectSetup(bars, SETUP_E02, "E02", true);

   DefaultBars(bars);
   Prices(bars[3], 104.0, 103.8, 104.2, 104.0);
   Prices(bars[2], 100.4, 100.2, 100.5, 100.25);
   Prices(bars[1], 100.25, 100.2, 100.5, 100.45);
   Prices(bars[0], 100.4, 100.3, 101.0, 100.8);
   ExpectSetup(bars, SETUP_E03, "E03", true);
   bars[3].time -= 60;
   Expect(EvaluateSignals(bars, SETUP_E03, result) && result.buy == 0, "E03 distance before a data gap");

   DefaultBars(bars);
   Prices(bars[0], 102.0, 101.9, 104.4, 104.2);
   ExpectSetup(bars, SETUP_E04, "E04", true);
   Prices(bars[1], 104.0, 103.8, 104.2, 104.0);
   Expect(EvaluateSignals(bars, SETUP_E04, result) && result.buy == 0, "E04 was already far");

   DefaultBars(bars);
   Prices(bars[2], 104.0, 103.8, 104.2, 104.0);
   Prices(bars[1], 102.5, 100.5, 102.6, 100.6);
   Prices(bars[0], 100.8, 100.7, 101.6, 101.4);
   ExpectSetup(bars, SETUP_E05, "E05", false);
   Prices(bars[0], 100.8, 100.7, 101.6, 100.9);
   Expect(EvaluateSignals(bars, SETUP_E05, result) && result.buy == 0, "E05 no reclaim");

   DefaultBars(bars);
   Prices(bars[2], 104.0, 103.8, 104.2, 104.0);
   Prices(bars[1], 100.7, 100.6, 100.9, 100.7);
   Prices(bars[0], 100.3, 99.9, 100.9, 100.8);
   ExpectSetup(bars, SETUP_E06, "E06", false);
   Prices(bars[0], 100.3, 99.8, 100.9, 99.9);
   Expect(EvaluateSignals(bars, SETUP_E06, result) && result.buy == 0, "E06 support failed");

   DefaultBars(bars);
   bars[1].ema23 = 97.0;
   bars[0].ema23 = 97.0;
   Prices(bars[1], 96.7, 96.4, 97.05, 96.5);
   Prices(bars[0], 96.5, 96.4, 98.7, 98.5);
   ExpectSetup(bars, SETUP_E07, "E07", false);
   Prices(bars[0], 96.5, 96.4, 100.6, 100.5);
   Expect(EvaluateSignals(bars, SETUP_E07, result) && result.buy == 0, "E07 overshoots EMA200");
   Prices(bars[0], 96.5, 96.4, 98.7, 96.9);
   Expect(EvaluateSignals(bars, SETUP_E07, result) && result.buy == 0, "E07 failed breakout");
}

void TestTrailing()
{
   double stop = 0.0;
   Expect(CalculateTrailingStop(1, 103.08, 100.0, 98.0, 3.0, 2.0, 0.5, 0.1, 1, stop) &&
          MathAbs(stop - 101.0) < 1e-8, "Buy trails up, rounded down");
   Expect(CalculateTrailingStop(-1, 96.92, 100.0, 102.0, 3.0, 2.0, 0.5, 0.1, 1, stop) &&
          MathAbs(stop - 99.0) < 1e-8, "Sell trails down, rounded up");
   Expect(!CalculateTrailingStop(1, 102.9, 100.0, 98.0, 3.0, 2.0, 0.5, 0.1, 1, stop), "Before trigger");
   Expect(!CalculateTrailingStop(1, 103.4, 100.0, 101.0, 3.0, 2.0, 0.5, 0.1, 1, stop), "Step too small");
   Expect(!CalculateTrailingStop(1, 103.1, 100.0, 101.5, 3.0, 2.0, 0.5, 0.1, 1, stop), "Buy SL never loosens");
   Expect(!CalculateTrailingStop(-1, 96.9, 100.0, 98.5, 3.0, 2.0, 0.5, 0.1, 1, stop), "Sell SL never loosens");
   Expect(!CalculateTrailingStop(1, 104.0, 100.0, 0.0, 3.0, 2.0, 0.5, 0.1, 1, stop), "Missing SL");
}

void TestAdverseEntryPrice()
{
   const ulong deviationPoints = 10;
   Expect(MathAbs(AdverseEntryPrice(1, 6700.0, deviationPoints, 0.01) - 6700.10) < 1e-8,
          "Buy risk uses the higher entry price after slippage");
   Expect(MathAbs(AdverseEntryPrice(-1, 6700.0, deviationPoints, 0.01) - 6699.90) < 1e-8,
          "Sell risk uses the lower entry price after slippage");
   Expect(AdverseEntryPrice(-1, 6700.0, 0, 0.01) == 6700.0, "Zero allowed deviation preserves the quote");
}

void TestEmaExit()
{
   Expect(EmaProtectionBroken(1, 99.25, 100.0, 0.5), "Buy exits after adverse EMA23 close");
   Expect(!EmaProtectionBroken(1, 99.50, 100.0, 0.5), "Touching the Buy exit band does not exit");
   Expect(EmaProtectionBroken(-1, 100.75, 100.0, 0.5), "Sell uses the opposite exit band");
   Expect(!EmaProtectionBroken(-1, 99.0, 100.0, 0.0), "Favorable Sell does not exit");
}

void TestLongerRegime()
{
   RegimeContext context;
   context.emaDrift = 1.0;
   context.netMove = 3.0;
   context.pathLength = 12.0;
   Expect(PassesRegime(context, 1, 2.0, REGIME_BOTH), "Regime combines directional EMA drift and price path");
   Expect(!PassesRegime(context, -1, 2.0, REGIME_BOTH), "Regime rejects the side against price and EMA drift");
   context.netMove = 1.0;
   Expect(PassesRegime(context, 1, 2.0, REGIME_EMA_DRIFT), "EMA-only regime accepts despite low price efficiency");
   Expect(!PassesRegime(context, 1, 2.0, REGIME_PRICE_EFFICIENCY), "Efficiency needs at least one ATR of progress");
   context.netMove = 3.0;
   context.pathLength = 22.0;
   Expect(!PassesRegime(context, 1, 2.0, REGIME_BOTH), "Long range-bound movement fails regime efficiency");
}

void TestResearchExcursions()
{
   double favorable = 0.0;
   double adverse = 0.0;
   UpdateExcursions(1, 100.0, 101.25, favorable, adverse);
   UpdateExcursions(1, 100.0, 99.5, favorable, adverse);
   Expect(favorable == 1.25 && adverse == 0.5, "Buy tracks both executable excursions");
   UpdateExcursions(1, 100.0, 100.25, favorable, adverse);
   Expect(favorable == 1.25 && adverse == 0.5, "Later retracement cannot reset path extremes");

   favorable = 0.0;
   adverse = 0.0;
   UpdateExcursions(-1, 100.0, 100.25, favorable, adverse);
   UpdateExcursions(-1, 100.0, 99.0, favorable, adverse);
   Expect(favorable == 1.0 && adverse == 0.25, "Sell tracks excursions in the opposite direction");
}

void TestPullbackConfirmation()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   DefaultBars(bars);
   SignalBar confirm = bars[0];
   PendingPullback pending;
   pending.bar = confirm.time;
   pending.extreme = 103.0;
   const datetime anchor = pending.bar;
   Expect(ConfirmPullback(pending, confirm, 1, 3) == 0 && pending.bar == anchor,
          "PB23 cannot confirm on its own signal candle");
   confirm.time += 60;
   confirm.close = 102.9;
   Expect(ConfirmPullback(pending, confirm, 1, 3) == 0 && pending.bar == anchor,
          "PB23 waits while price remains above EMA23 and under the anchor high");
   confirm.time += 120;
   confirm.close = 103.1;
   Expect(ConfirmPullback(pending, confirm, 1, 3) == anchor && pending.bar == 0,
          "PB23 confirms once on the third allowed candle");
   Expect(ConfirmPullback(pending, confirm, 1, 3) == 0, "Confirmed PB23 is consumed");
   pending.bar = anchor;
   confirm.time += 60;
   Expect(ConfirmPullback(pending, confirm, 1, 3) == 0 && pending.bar == 0, "Late PB23 breakout expires");
   pending.bar = anchor;
   confirm.time = anchor + 60;
   confirm.close = 100.5;
   Expect(ConfirmPullback(pending, confirm, 1, 3) == 0 && pending.bar == 0, "Buy PB23 cancels below EMA23");
   pending.bar = anchor;
   pending.extreme = 99.0;
   confirm.close = 98.9;
   Expect(ConfirmPullback(pending, confirm, -1, 3) == anchor, "Sell PB23 confirms below the anchor low");

   const uint mixed = SETUP_PB23 | SETUP_E04;
   confirm.low = 100.5;
   Expect(ApplyPullbackWick(mixed, confirm, 1, 2.0, 0.25) == mixed, "PB23 wick includes penetration boundary");
   confirm.low = 100.49;
   Expect(ApplyPullbackWick(mixed, confirm, 1, 2.0, 0.25) == SETUP_E04, "PB23 wick filter preserves other setups");
   confirm.high = 101.51;
   Expect(ApplyPullbackWick(mixed, confirm, -1, 2.0, 0.25) == SETUP_E04, "Sell penetration uses the high");
}

void TestResearchEntries()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   SignalMatch result;
   DefaultBars(bars);
   Expect(PassesTrendFilter(bars, 1, FILTER_DISABLED), "Disabled trend does not constrain selection");
   Expect(!PassesTrendFilter(bars, 1, FILTER_ALIGNED), "Flat EMA200 does not count as aligned");
   bars[8].ema200 = 99.8;
   Expect(PassesTrendFilter(bars, 1, FILTER_ALIGNED), "Aligned Buy passes positive EMA200 slope");
   Expect(!PassesTrendFilter(bars, 1, FILTER_STRONG), "Weak slope does not pass strong trend");
   bars[8].ema200 = 99.5;
   Expect(PassesTrendFilter(bars, 1, FILTER_STRONG), "Strong Buy passes with EMA separation");
   Expect(!PassesTrendFilter(bars, 1, FILTER_STRONG_CANDLE), "Strong trend requires confirmation body when selected");
   Prices(bars[0], 101.5, 101.4, 102.1, 102.05);
   Expect(PassesTrendFilter(bars, 1, FILTER_STRONG_CANDLE), "Strong candle closes near favorable extreme");
   Reflect(bars);
   Expect(PassesTrendFilter(bars, -1, FILTER_STRONG_CANDLE), "Sell trend filter mirrors Buy");
   bars[8].time -= 60;
   Expect(!PassesTrendFilter(bars, -1, FILTER_ALIGNED), "Trend slope rejects history gap");

   const uint overlap = SETUP_PB23 | SETUP_E04;
   Expect(SelectSetupCandidates(SETUP_PB23, SETUP_PB23, true, true) == SETUP_PB23, "Exclusive mode accepts a single setup");
   Expect(SelectSetupCandidates(overlap, SETUP_PB23, true, true) == 0, "Exclusive mode checks disabled overlapping setups");
   Expect(SelectSetupCandidates(overlap, SETUP_PB23, false, true) == SETUP_PB23, "Default mode keeps the enabled part of a match");
   Expect(SelectSetupCandidates(SETUP_PB23, SETUP_PB23, true, false) == 0, "Side restriction blocks an otherwise valid setup");
   Expect(ApplyPullbackGap(overlap, bars[0], -1, 2.0, 0.0, 0.0) == overlap, "Disabled PB23 gap leaves candidates intact");
   bars[0].ema23 = bars[0].ema200 + 4.0;
   Expect(ApplyPullbackGap(overlap, bars[0], 1, 2.0, 2.0, 8.0) == overlap, "PB23 gap includes the lower bound");
   Expect(ApplyPullbackGap(overlap, bars[0], 1, 2.0, 0.5, 2.0) == SETUP_E04, "Upper gap bound only removes PB23");
   bars[0].ema23 = bars[0].ema200 - 4.0;
   Expect(ApplyPullbackGap(overlap, bars[0], -1, 2.0, 2.0, 0.0) == overlap, "Sell gap uses the mirrored direction");

   DefaultBars(bars);
   bars[0].ema23 = 97.0;
   bars[1].ema23 = 97.0;
   bars[2].ema23 = 97.0;
   Prices(bars[2], 96.7, 96.4, 97.05, 96.5);
   Prices(bars[1], 96.5, 96.4, 98.7, 98.5);
   Prices(bars[0], 97.10, 96.95, 98.10, 98.00);
   Expect(EvaluateSignals(bars, SETUP_E07, result, true) && result.buy == SETUP_E07, "E07 buys after a separate retest");
   Expect(EvaluateSignals(bars, SETUP_E07, result) && result.buy == 0, "Default E07 only evaluates the breakout bar");
   Prices(bars[0], 97.10, 97.00, 100.30, 100.20);
   Expect(EvaluateSignals(bars, SETUP_E07, result, true) && result.buy == 0, "E07 retest must close between both EMAs");

   bars[3].ema23 = 97.0;
   Prices(bars[3], 96.7, 96.4, 97.05, 96.5);
   Prices(bars[2], 96.5, 96.4, 98.7, 98.5);
   Prices(bars[1], 98.4, 97.8, 98.5, 98.3);
   Prices(bars[0], 97.10, 96.95, 98.10, 98.00);
   Expect(EvaluateSignals(bars, SETUP_E07, result, true, 1) && result.buy == 0, "E07 one-bar expiry does not use an older breakout");
   Expect(EvaluateSignals(bars, SETUP_E07, result, true, 2) && result.buy == SETUP_E07, "E07 window permits a later valid retest");
   Prices(bars[1], 97.10, 96.95, 98.10, 98.00);
   Expect(EvaluateSignals(bars, SETUP_E07, result, true, 2) && result.buy == 0, "Earlier retest consumes the E07 breakout");
   Prices(bars[1], 97.10, 96.70, 97.20, 96.90);
   Expect(EvaluateSignals(bars, SETUP_E07, result, true, 2) && result.buy == 0, "E07 corridor exit invalidates an older breakout");
}

void TestPullbackRetest()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   DefaultBars(bars);
   SignalBar bar = bars[0];
   PullbackRetest pending;
   PullbackTrigger ready;
   const datetime breakout = bar.time;
   pending.breakout = breakout;
   pending.trigger.anchor = breakout - 60;
   pending.trigger.level = 103.0;
   pending.trigger.adverse = 101.75;
   pending.trigger.atr = 2.0;
   bar.low = 102.9;
   bar.close = 103.4;
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && pending.breakout == breakout,
          "Breakout bar cannot also confirm its retest");
   bar.time += 60;
   bar.low = 103.25;
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && pending.breakout == breakout,
          "Retest waits for price to approach the breakout level");
   bar.time += 60;
   bar.low = 101.5;
   Expect(ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && ready.anchor == breakout - 60 &&
          ready.adverse == 101.5 && pending.breakout == 0,
          "Retest accepts a wick through the level and retains the lower structural low");
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready), "Retest confirmation is consumed");
   pending.breakout = breakout;
   ++bar.time;
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && pending.breakout == 0, "Retest expires after its window");
   pending.breakout = breakout;
   bar.time = breakout + 60;
   bar.close = 102.75;
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && pending.breakout == 0,
          "A close back below the breakout cancels a Buy retest");
   pending.breakout = breakout;
   bar.close = 103.0;
   Expect(!ConfirmBreakoutRetest(pending, bar, 1, 2, ready) && pending.breakout == breakout,
          "A close at the breakout keeps waiting");
   pending.breakout = breakout;
   pending.trigger.level = 100.0;
   pending.trigger.adverse = 101.25;
   bar.high = 100.125;
   bar.close = 99.75;
   Expect(ConfirmBreakoutRetest(pending, bar, -1, 2, ready) && ready.adverse == 101.25,
          "Sell retest preserves the higher structural high");
   Expect(PassesBreakoutQuote(ready, -1, 99.5, 99.75, 0.25, false), "Sell cap includes the Bid at the boundary");
   Expect(!PassesBreakoutQuote(ready, -1, 99.25, 99.5, 0.25, false), "Sell cap rejects Bid beyond the boundary");
   Expect(PassesBreakoutQuote(ready, 1, 100.25, 100.5, 0.25, false), "Buy cap includes the Ask at the boundary");
   Expect(!PassesBreakoutQuote(ready, 1, 100.5, 100.75, 0.25, false), "Buy cap rejects Ask beyond the boundary");
   Expect(!PassesBreakoutQuote(ready, 1, 99.5, 99.75, -1.0, true), "Retest rejects an Ask below the breakout");
   Expect(PassesBreakoutQuote(ready, 1, 99.5, 99.75, -1.0, false), "Disabled quote check preserves Follow3 entries");
}

void TestBreakEven()
{
   double stop = 0.0;
   Expect(CalculateBreakEvenStop(1, 100.75, 100.0, 98.0, 0.75, 0.25, 0.25, 2, stop) && stop == 100.0,
          "Buy moves to its entry at the activation threshold");
   Expect(CalculateBreakEvenStop(-1, 99.25, 100.0, 102.0, 0.75, 0.25, 0.25, 2, stop) && stop == 100.0,
          "Sell moves to its entry using executable Ask");
   Expect(!CalculateBreakEvenStop(1, 100.5, 100.0, 98.0, 0.75, 0.25, 0.25, 2, stop),
          "An insufficient price move leaves the initial SL alone");
   Expect(!CalculateBreakEvenStop(1, 101.0, 100.0, 98.0, 0.0, 0.25, 0.25, 2, stop),
          "A zero trigger disables the break-even stop");
   Expect(!CalculateBreakEvenStop(-1, 99.0, 100.0, 99.75, 0.75, 0.25, 0.25, 2, stop),
          "Break-even does not loosen an existing Sell stop");
   Expect(!CalculateBreakEvenStop(1, 100.5, 100.0, 98.0, 0.5, 0.75, 0.25, 2, stop),
          "Break-even respects broker stop and freeze distances");
   Expect(CalculateBreakEvenStop(1, 101.0, 100.125, 98.0, 0.75, 0.25, 0.25, 2, stop) && stop == 100.0,
          "Fractional Buy fill is rounded outward to a valid price tick");
}

void TestPb23ProtectionLevel()
{
   PullbackTrigger trigger = {};
   trigger.atr = 2.0;
   trigger.anchorAdverse = 99.5;
   trigger.adverse = 99.0;
   Expect(Pb23ProtectionLevel(trigger, 1, 0.25, true) == 99.0, "Buy anchor stop uses the original low");
   Expect(Pb23ProtectionLevel(trigger, 1, 0.25, false) == 98.5, "Buy retest stop can use the deeper retest low");
   trigger.anchorAdverse = 100.5;
   trigger.adverse = 101.0;
   Expect(Pb23ProtectionLevel(trigger, -1, 0.25, true) == 101.0, "Sell anchor stop uses the original high");
   Expect(Pb23ProtectionLevel(trigger, -1, 0.25, false) == 101.5, "Sell retest stop can use the higher retest high");
   Expect(UsesWideSpreadPullback(100.0, 100.5, 0.5), "Wide spread PB23 includes the price threshold");
   Expect(!UsesWideSpreadPullback(100.0, 100.49, 0.5), "Tight spread retains breakout confirmation");
   Expect(!UsesWideSpreadPullback(100.0, 100.5, 0.0), "A zero threshold disables direct spread routing");
   Expect(!UsesWideSpreadPullback(0.0, 100.5, 0.5), "An invalid Bid cannot enable direct entries");
}

void TestSweepAndContext()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   SignalMatch match;
   DefaultBars(bars);
   Prices(bars[0], 101.3, 101.0, 102.3, 102.1);
   ExpectSetup(bars, SETUP_SWEEP, "Range sweep", true);
   Expect(EvaluateSignals(bars, SETUP_LEGACY, match) && (match.buy & SETUP_SWEEP) == 0,
          "The legacy mask leaves the range sweep disabled");
   Prices(bars[4], 102.0, 100.9, 102.2, 102.0);
   Expect(EvaluateSignals(bars, SETUP_SWEEP, match, false, 1, 5) && match.buy == 0,
          "The longer sweep window includes its deeper low");
   bars[3].time -= 60;
   Expect(EvaluateSignals(bars, SETUP_SWEEP, match) && match.buy == 0, "A gap within the sweep window invalidates the signal");
   DefaultBars(bars);
   Prices(bars[0], 101.3, 101.0, 102.3, 102.1);
   bars[0].ema23 = 99.9;
   Expect(EvaluateSignals(bars, SETUP_SWEEP, match) && match.buy == 0, "A bullish sweep needs trend alignment");
   Expect(SetupNames(SETUP_SWEEP | SETUP_E01) == "E01,SWEEP", "Sweep name follows the legacy setups");

   Expect(EmaDirection(101.0, 100.0) == 1, "Higher timeframe EMA direction supports Buy");
   Expect(EmaDirection(99.0, 100.0) == -1, "Higher timeframe EMA direction supports Sell");
   Expect(EmaDirection(100.0, 100.0) == 0, "Equal EMAs have no direction");
   Expect(EmaDirection(EMPTY_VALUE, 100.0) == 0, "Unavailable context has no direction");
}

void TestLimitEntryPrice()
{
   Expect(LimitEntryPrice(1, 100.0, 0.40, 0.25, 0.25, 2) == 99.5,
          "Buy Limit rounds down to a valid price below the Ask");
   Expect(LimitEntryPrice(-1, 100.0, 0.40, 0.25, 0.25, 2) == 100.5,
          "Sell Limit rounds up to a valid price above the Bid");
   Expect(LimitEntryPrice(1, 100.0, 0.1, 0.5, 0.25, 2) == 99.5,
          "Buy Limit applies the broker minimum distance");
   Expect(LimitEntryPrice(-1, 100.0, 0.1, 0.5, 0.25, 2) == 100.5,
          "Sell Limit applies the broker minimum distance");
}

void TestRangeReversion()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   SignalMatch result;
   DefaultBars(bars);
   Prices(bars[0], 98.5, 98.0, 99.5, 99.25);
   ExpectSetup(bars, SETUP_RANGE, "Range reversion", true);
   Expect(EvaluateSignals(bars, SETUP_RANGE, result, false, 1, 3, 1.0) && result.buy == 0,
          "Range reversion needs remaining room to EMA23");
   bars[SIGNAL_BAR_COUNT - 1].ema200 = 99.0;
   Expect(EvaluateSignals(bars, SETUP_RANGE, result) && result.buy == 0, "A steep EMA200 excludes range reversion");
   bars[SIGNAL_BAR_COUNT - 1].ema200 = 100.0;
   bars[SIGNAL_BAR_COUNT - 1].time -= 60;
   Expect(EvaluateSignals(bars, SETUP_RANGE, result) && result.buy == 0, "A history gap excludes range reversion");
   Expect(SetupNames(SETUP_RANGE | SETUP_SWEEP) == "SWEEP,RANGE", "Research setups have distinct names");
}

void TestClosedLaneRisk()
{
   ClosedLaneRisk risk;
   risk.Reset(3);
   const int buy = LaneRiskIndex(SETUP_E01, 1);
   const int sell = LaneRiskIndex(SETUP_E01, -1);
   Expect(buy >= 0 && sell >= 0 && buy != sell, "Buy and Sell keep separate closed-position histories");
   Expect(LaneRiskIndex(SETUP_E01 | SETUP_PB23, 1) == -1, "Signals with multiple setups do not join a pure lane");
   risk.Record(buy, -6.0);
   risk.Record(buy, 2.0);
   Expect(risk.Multiplier(buy, 1.0, 0.75) == 1.0, "Incomplete history keeps full risk");
   risk.Record(buy, 1.0);
   Expect(risk.Multiplier(buy, 1.0, 0.75) == 0.75, "Recent losses reduce risk by the configured multiplier");
   Expect(risk.Multiplier(sell, 1.0, 0.75) == 1.0, "A Buy drawdown does not reduce Sell risk");
   risk.Record(buy, -3.0);
   Expect(risk.Multiplier(buy, 1.0, 0.75) == 1.0, "PF at the threshold retains full risk after rolling out an older loss");
   risk.Reset(0);
   Expect(!risk.Record(buy, -10.0) && risk.Multiplier(buy, 1.0, 0.75) == 1.0, "Zero lookback disables the rule");
}

void OnStart()
{
   Expect(!RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.25,1,99.75),"!RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.25,1,99.75)");
   Expect(RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.24,1,99.70),"RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.24,1,99.70)");
   Expect(RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.25,1,99.76),"RC7Allow(RC7_COST,SETUP_SWEEP,1,100,100.25,1,99.76)");
   Expect(RC7Allow(RC7_COST,SETUP_SWEEP,-1,100,100.25,1,99.75),"RC7Allow(RC7_COST,SETUP_SWEEP,-1,100,100.25,1,99.75)");
   Expect(RC7Allow(RC7_COST|RC7_SOFT,SETUP_SWEEP,1,100,100.25,1,99.75),"RC7Allow(RC7_COST|RC7_SOFT,SETUP_SWEEP,1,100,100.25,1,99.75)");
   Expect(!RC7Allow(RC7_DEPTH,SETUP_E02,-1,98,98.5,1,100),"!RC7Allow(RC7_DEPTH,SETUP_E02,-1,98,98.5,1,100)");
   Expect(RC7Allow(RC7_DEPTH,SETUP_E02,-1,98.01,98.5,1,100),"RC7Allow(RC7_DEPTH,SETUP_E02,-1,98.01,98.5,1,100)");
   Expect(RC7Allow(RC7_DEPTH,SETUP_E02,1,98,98.5,1,100),"RC7Allow(RC7_DEPTH,SETUP_E02,1,98,98.5,1,100)");
   Expect(RC7Allow(RC7_DEPTH,SETUP_E02|SETUP_E01,-1,98,98.5,1,100),"RC7Allow(RC7_DEPTH,SETUP_E02|SETUP_E01,-1,98,98.5,1,100)");
   Expect(RC7Allow(RC7_DEPTH|RC7_SOFT,SETUP_E02,-1,98,98.5,1,100),"RC7Allow(RC7_DEPTH|RC7_SOFT,SETUP_E02,-1,98,98.5,1,100)");
   Expect(!RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,2,5001.5),"!RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,2,5001.5)");
   Expect(RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,2,5001.49),"RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,2,5001.49)");
   Expect(RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,1.99,5001.5),"RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,1.99,5001.5)");
   Expect(RC7Allow(RC7_RANGE,SETUP_PB23|SETUP_E04,-1,5000,5001,2,5001.5),"RC7Allow(RC7_RANGE,SETUP_PB23|SETUP_E04,-1,5000,5001,2,5001.5)");
   Expect(RC7Allow(RC7_RANGE|RC7_SOFT,SETUP_PB23,-1,5000,5001,2,5001.5),"RC7Allow(RC7_RANGE|RC7_SOFT,SETUP_PB23,-1,5000,5001,2,5001.5)");
   Expect(!RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,0,5001.5),"!RC7Allow(RC7_RANGE,SETUP_PB23,-1,5000,5001,0,5001.5)");
   Expect(RC7BreakEven(RC7_LOCK,SETUP_SWEEP,-1,0)==1.25,"RC7BreakEven(RC7_LOCK,SETUP_SWEEP,-1,0)==1.25");
   Expect(RC7BreakEven(RC7_LOCK,SETUP_SWEEP,-1,0.75)==0.75,"RC7BreakEven(RC7_LOCK,SETUP_SWEEP,-1,0.75)==0.75");
   Expect(RC7BreakEven(RC7_LOCK,SETUP_SWEEP,1,0)==0,"RC7BreakEven(RC7_LOCK,SETUP_SWEEP,1,0)==0");
   Expect(RC7BreakEven(RC7_LOCK,SETUP_E02,-1,0)==0,"RC7BreakEven(RC7_LOCK,SETUP_E02,-1,0)==0");
   Expect(RC7BreakEven(0,SETUP_SWEEP,-1,0)==0,"RC7BreakEven(0,SETUP_SWEEP,-1,0)==0");
   Expect(RC7Allow(0,SETUP_E02,-1,97,98,1,100),"RC7Allow(0,SETUP_E02,-1,97,98,1,100)");
   Expect(!RC8Allow(1,512,-1,100,103,20,140,160,-4),"!RC8Allow(1,512,-1,100,103,20,140,160,-4)");
   Expect(RC8Allow(1,512,-1,100,103,20,140,160,-5),"RC8Allow(1,512,-1,100,103,20,140,160,-5)");
   Expect(RC8Allow(1,512,-1,100,102,20,140,160,-4),"RC8Allow(1,512,-1,100,102,20,140,160,-4)");
   Expect(RC8Allow(1,512,-1,100,103,20,140,159,-4),"RC8Allow(1,512,-1,100,103,20,140,159,-4)");
   Expect(RC8Allow(1,512,1,100,103,20,140,160,-4),"RC8Allow(1,512,1,100,103,20,140,160,-4)");
   Expect(RC8Allow(1,513,-1,100,103,20,140,160,-4),"RC8Allow(1,513,-1,100,103,20,140,160,-4)");
   Expect(RC8Allow(0,512,-1,100,103,20,140,160,-4),"RC8Allow(0,512,-1,100,103,20,140,160,-4)");
   Expect(RC8Allow(9,512,-1,100,103,20,140,160,-4),"RC8Allow(9,512,-1,100,103,20,140,160,-4)");
   Expect(!RC8Allow(17,512,-1,100,103,20,140,159,-4),"!RC8Allow(17,512,-1,100,103,20,140,159,-4)");
   Expect(!RC8Allow(2,512,-1,100,101,10,102,121,-1),"!RC8Allow(2,512,-1,100,101,10,102,121,-1)");
   Expect(RC8Allow(2,512,-1,100,101,10,102,122,-1),"RC8Allow(2,512,-1,100,101,10,102,122,-1)");
   Expect(RC8Allow(2,512,-1,102,103,10,102,121,-1),"RC8Allow(2,512,-1,102,103,10,102,121,-1)");
   Expect(RC8Allow(10,512,-1,100,101,10,102,121,-1),"RC8Allow(10,512,-1,100,101,10,102,121,-1)");
   Expect(!RC8Allow(1,512,-1,100,101,0,102,121,-1),"!RC8Allow(1,512,-1,100,101,0,102,121,-1)");
   Expect(!RC8Guard(4,512,-1,179,8,4),"!RC8Guard(4,512,-1,179,8,4)");
   Expect(RC8Guard(4,512,-1,180,8,4),"RC8Guard(4,512,-1,180,8,4)");
   Expect(RC8Guard(7,512,-1,239,8,4),"RC8Guard(7,512,-1,239,8,4)");
   Expect(!RC8Guard(4,512,-1,240,8,4),"!RC8Guard(4,512,-1,240,8,4)");
   Expect(!RC8Guard(3,512,-1,180,8,4),"!RC8Guard(3,512,-1,180,8,4)");
   Expect(!RC8Guard(4,512,-1,180,8,3.99),"!RC8Guard(4,512,-1,180,8,3.99)");
   Expect(!RC8Guard(4,512,1,180,8,4),"!RC8Guard(4,512,1,180,8,4)");
   Expect(!RC8Guard(4,513,-1,180,8,4),"!RC8Guard(4,513,-1,180,8,4)");
   Expect(!RC8Guard(4,512,-1,180,0,4),"!RC8Guard(4,512,-1,180,0,4)");
   Expect(!RC9Allow(1,SETUP_PB23,-1,100,102,10,110,120,-0.9),"!RC9Allow(1,SETUP_PB23,-1,100,102,10,110,120,-0.9)");
   Expect(RC9Allow(1,SETUP_PB23,-1,100,102,10,110,120,-1),"RC9Allow(1,SETUP_PB23,-1,100,102,10,110,120,-1)");
   Expect(RC9Allow(1,SETUP_PB23,-1,100,101,10,110,120,0),"RC9Allow(1,SETUP_PB23,-1,100,101,10,110,120,0)");
   Expect(RC9Allow(1,SETUP_PB23,-1,100,102,10,110,119,0),"RC9Allow(1,SETUP_PB23,-1,100,102,10,110,119,0)");
   Expect(RC9Allow(1,SETUP_PB23,1,100,102,10,110,120,0),"RC9Allow(1,SETUP_PB23,1,100,102,10,110,120,0)");
   Expect(RC9Allow(1,SETUP_PB23|SETUP_E04,-1,100,102,10,110,120,0),"RC9Allow(1,SETUP_PB23|SETUP_E04,-1,100,102,10,110,120,0)");
   Expect(RC9Allow(0,SETUP_PB23,-1,100,102,10,110,120,0),"RC9Allow(0,SETUP_PB23,-1,100,102,10,110,120,0)");
   Expect(!RC9Allow(1,SETUP_PB23,-1,100,102,0,110,120,0),"!RC9Allow(1,SETUP_PB23,-1,100,102,0,110,120,0)");
   Expect(RC9Allow(9,SETUP_PB23,-1,100,102,10,110,120,0),"RC9Allow(9,SETUP_PB23,-1,100,102,10,110,120,0)");
   Expect(!RC9Allow(17,SETUP_PB23,-1,100,102,10,110,119,0),"!RC9Allow(17,SETUP_PB23,-1,100,102,10,110,119,0)");
   Expect(!RC9Allow(2,SETUP_E07,1,100,101,10,110,140,-1.35),"!RC9Allow(2,SETUP_E07,1,100,101,10,110,140,-1.35)");
   Expect(RC9Allow(2,SETUP_E07,1,100,101,10,110,140,-1.5),"RC9Allow(2,SETUP_E07,1,100,101,10,110,140,-1.5)");
   Expect(RC9Allow(2,SETUP_E07,-1,100,101,10,110,140,0),"RC9Allow(2,SETUP_E07,-1,100,101,10,110,140,0)");
   Expect(RC9Allow(10,SETUP_E07,1,100,101,10,110,140,-1.35),"RC9Allow(10,SETUP_E07,1,100,101,10,110,140,-1.35)");
   Expect(!RC9Allow(18,SETUP_E07,1,100,101,10,110,140,-1.45),"!RC9Allow(18,SETUP_E07,1,100,101,10,110,140,-1.45)");
   Expect(!RC9Allow(4,SETUP_E01|SETUP_E04,-1,100,102,10,110,170,-1),"!RC9Allow(4,SETUP_E01|SETUP_E04,-1,100,102,10,110,170,-1)");
   Expect(RC9Allow(4,SETUP_E01|SETUP_E04,-1,100,102,10,110,169,-1),"RC9Allow(4,SETUP_E01|SETUP_E04,-1,100,102,10,110,169,-1)");
   Expect(RC9Allow(4,SETUP_E01|SETUP_E04,1,100,102,10,110,170,-1),"RC9Allow(4,SETUP_E01|SETUP_E04,1,100,102,10,110,170,-1)");
   Expect(RC9Allow(4,SETUP_E01,-1,100,102,10,110,170,-1),"RC9Allow(4,SETUP_E01,-1,100,102,10,110,170,-1)");
   Expect(!RC9Allow(7,SETUP_E01|SETUP_E04,-1,100,102,10,110,170,-1),"!RC9Allow(7,SETUP_E01|SETUP_E04,-1,100,102,10,110,170,-1)");
   Expect(!RC9Allow(7,SETUP_PB23,-1,100,102,10,110,120,0),"!RC9Allow(7,SETUP_PB23,-1,100,102,10,110,120,0)");
   Expect(!RC9Allow(7,SETUP_E07,1,100,101,10,110,140,-1),"!RC9Allow(7,SETUP_E07,1,100,101,10,110,140,-1)");
   Expect(RC9Allow(7,SETUP_SWEEP,-1,100,102,10,110,170,0),"RC9Allow(7,SETUP_SWEEP,-1,100,102,10,110,170,0)");
   Expect(!RC9Allow(7,SETUP_PB23,-1,100,99,10,110,120,-2),"!RC9Allow(7,SETUP_PB23,-1,100,99,10,110,120,-2)");
   Expect(RC10Valid(0),"RC10Valid(0)");
   Expect(RC10Valid(3),"RC10Valid(3)");
   Expect(RC10Valid(17),"RC10Valid(17)");
   Expect(!RC10Valid(6),"!RC10Valid(6)");
   Expect(!RC10Valid(12),"!RC10Valid(12)");
   Expect(!RC10Valid(16),"!RC10Valid(16)");
   Expect(!RC10Valid(32),"!RC10Valid(32)");
   Expect(!RC10Allow(1,SETUP_E04,-1,100,106,25,110,235),"!RC10Allow(1,SETUP_E04,-1,100,106,25,110,235)");
   Expect(RC10Allow(1,SETUP_E04,-1,100,105,25,110,235),"RC10Allow(1,SETUP_E04,-1,100,105,25,110,235)");
   Expect(RC10Allow(1,SETUP_E04,-1,100,106,25,110,234),"RC10Allow(1,SETUP_E04,-1,100,106,25,110,234)");
   Expect(RC10Allow(1,SETUP_E04,1,100,106,25,110,235),"RC10Allow(1,SETUP_E04,1,100,106,25,110,235)");
   Expect(RC10Allow(1,SETUP_E04|SETUP_E01,-1,100,106,25,110,235),"RC10Allow(1,SETUP_E04|SETUP_E01,-1,100,106,25,110,235)");
   Expect(RC10Allow(17,SETUP_E04,-1,100,106,25,110,235),"RC10Allow(17,SETUP_E04,-1,100,106,25,110,235)");
   Expect(!RC10Allow(17,SETUP_E04,-1,100,107,25,110,260),"!RC10Allow(17,SETUP_E04,-1,100,107,25,110,260)");
   Expect(!RC10Allow(1,SETUP_E04,-1,100,106,0,110,235),"!RC10Allow(1,SETUP_E04,-1,100,106,0,110,235)");
   Expect(RC10Allow(0,SETUP_E04,-1,100,106,25,110,235),"RC10Allow(0,SETUP_E04,-1,100,106,25,110,235)");
   Expect(RC10Stop(2,SETUP_E07,1,1.5)==1.75,"RC10Stop(2,SETUP_E07,1,1.5)==1.75");
   Expect(RC10Stop(4,SETUP_E07,1,1.5)==2,"RC10Stop(4,SETUP_E07,1,1.5)==2");
   Expect(RC10Stop(8,SETUP_E07,1,1.5)==1.25,"RC10Stop(8,SETUP_E07,1,1.5)==1.25");
   Expect(RC10Stop(0,SETUP_E07,1,1.5)==1.5,"RC10Stop(0,SETUP_E07,1,1.5)==1.5");
   Expect(RC10Stop(2,SETUP_E07,-1,1.5)==1.5,"RC10Stop(2,SETUP_E07,-1,1.5)==1.5");
   Expect(RC10Stop(5,SETUP_E07,1,0)==0,"RC10Stop(5,SETUP_E07,1,0)==0");
   Expect(RC10Stop(2,SETUP_E07|SETUP_E04,1,1.5)==1.5,"RC10Stop(2,SETUP_E07|SETUP_E04,1,1.5)==1.5");
   Expect(RC10Stop(3,SETUP_E07,1,1.5)==1.75,"RC10Stop(3,SETUP_E07,1,1.5)==1.75");
   Expect(RC10Wait(33,SETUP_E07,1,100,100),"RC10Wait(33,SETUP_E07,1,100,100)");
   Expect(RC10Wait(33,SETUP_E07,1,1899,100),"RC10Wait(33,SETUP_E07,1,1899,100)");
   Expect(!RC10Wait(33,SETUP_E07,1,1900,100),"!RC10Wait(33,SETUP_E07,1,1900,100)");
   Expect(!RC10Wait(33,SETUP_E07,1,99,100),"!RC10Wait(33,SETUP_E07,1,99,100)");
   Expect(!RC10Wait(33,SETUP_E07,1,100,0),"!RC10Wait(33,SETUP_E07,1,100,0)");
   Expect(!RC10Wait(1,SETUP_E07,1,100,100),"!RC10Wait(1,SETUP_E07,1,100,100)");
   Expect(!RC10Wait(33,SETUP_E07,-1,100,100),"!RC10Wait(33,SETUP_E07,-1,100,100)");
   Expect(!RC10Wait(33,SETUP_E04,1,100,100),"!RC10Wait(33,SETUP_E04,1,100,100)");
   Expect(RC10Loss(SETUP_E07,1,1,1,-0.01),"RC10Loss(SETUP_E07,1,1,1,-0.01)");
   Expect(!RC10Loss(SETUP_E07,1,1,0.5,-1),"!RC10Loss(SETUP_E07,1,1,0.5,-1)");
   Expect(!RC10Loss(SETUP_E07,1,1,1,0),"!RC10Loss(SETUP_E07,1,1,1,0)");
   Expect(!RC10Loss(SETUP_E07,-1,1,1,-1),"!RC10Loss(SETUP_E07,-1,1,1,-1)");
   Expect(!RC10Loss(SETUP_E07|SETUP_E04,1,1,1,-1),"!RC10Loss(SETUP_E07|SETUP_E04,1,1,1,-1)");
   Expect(!RC10Loss(SETUP_E07,1,0,0,-1),"!RC10Loss(SETUP_E07,1,0,0,-1)");
   Expect(RC14Valid(0),"RC14Valid(0)");
   Expect(RC14Valid(47),"RC14Valid(47)");
   Expect(RC14Valid(31),"RC14Valid(31)");
   Expect(!RC14Valid(16),"!RC14Valid(16)");
   Expect(!RC14Valid(32),"!RC14Valid(32)");
   Expect(!RC14Valid(49),"!RC14Valid(49)");
   Expect(!RC14Valid(64),"!RC14Valid(64)");
   Expect(RC14Allow(7,SETUP_E01,-1,90,10,100,0),"RC14Allow(7,SETUP_E01,-1,90,10,100,0)");
   Expect(RC14Allow(15,SETUP_E01,1,90,10,100,0),"RC14Allow(15,SETUP_E01,1,90,10,100,0)");
   Expect(RC14Allow(15,SETUP_E04,-1,90,10,100,0),"RC14Allow(15,SETUP_E04,-1,90,10,100,0)");
   Expect(!RC14Allow(8,SETUP_E01,-1,92.5,10,100,0),"!RC14Allow(8,SETUP_E01,-1,92.5,10,100,0)");
   Expect(RC14Allow(8,SETUP_E01,-1,92.5,10,100,-1),"RC14Allow(8,SETUP_E01,-1,92.5,10,100,-1)");
   Expect(RC14Allow(31,SETUP_E01,-1,92,10,100,0),"RC14Allow(31,SETUP_E01,-1,92,10,100,0)");
   Expect(!RC14Allow(47,SETUP_E01,-1,93,10,100,0),"!RC14Allow(47,SETUP_E01,-1,93,10,100,0)");
   Expect(!RC14Allow(15,SETUP_E01,-1,93,0,100,0),"!RC14Allow(15,SETUP_E01,-1,93,0,100,0)");
   Expect(MathAbs(RC14BreakEven(0,SETUP_E01,-1,10,0)-0)<1e-8,"MathAbs(RC14BreakEven(0,SETUP_E01,-1,10,0)-0)<1e-8");
   Expect(MathAbs(RC14BreakEven(1,SETUP_E01,-1,10,0)-6.5)<1e-8,"MathAbs(RC14BreakEven(1,SETUP_E01,-1,10,0)-6.5)<1e-8");
   Expect(MathAbs(RC14BreakEven(1,SETUP_E01,1,10,0)-0)<1e-8,"MathAbs(RC14BreakEven(1,SETUP_E01,1,10,0)-0)<1e-8");
   Expect(MathAbs(RC14BreakEven(2,SETUP_E04,1,10,9)-7.5)<1e-8,"MathAbs(RC14BreakEven(2,SETUP_E04,1,10,9)-7.5)<1e-8");
   Expect(MathAbs(RC14BreakEven(2,SETUP_E04,-1,10,0)-0)<1e-8,"MathAbs(RC14BreakEven(2,SETUP_E04,-1,10,0)-0)<1e-8");
   Expect(MathAbs(RC14BreakEven(4,SETUP_SWEEP,-1,10,0)-10.5)<1e-8,"MathAbs(RC14BreakEven(4,SETUP_SWEEP,-1,10,0)-10.5)<1e-8");
   Expect(MathAbs(RC14BreakEven(4,SETUP_SWEEP,1,10,0)-0)<1e-8,"MathAbs(RC14BreakEven(4,SETUP_SWEEP,1,10,0)-0)<1e-8");
   Expect(MathAbs(RC14BreakEven(11,SETUP_SWEEP,-1,10,0)-0)<1e-8,"MathAbs(RC14BreakEven(11,SETUP_SWEEP,-1,10,0)-0)<1e-8");
   Expect(MathAbs(RC14BreakEven(15,SETUP_E01,-1,10,4)-4)<1e-8,"MathAbs(RC14BreakEven(15,SETUP_E01,-1,10,4)-4)<1e-8");
   Expect(MathAbs(RC14BreakEven(15,SETUP_E04,1,0,4)-4)<1e-8,"MathAbs(RC14BreakEven(15,SETUP_E04,1,0,4)-4)<1e-8");
   Expect(MathAbs(RC14BreakEven(31,SETUP_E01,-1,10,0)-7.5)<1e-8,"MathAbs(RC14BreakEven(31,SETUP_E01,-1,10,0)-7.5)<1e-8");
   Expect(MathAbs(RC14BreakEven(47,SETUP_SWEEP,-1,10,0)-9.5)<1e-8,"MathAbs(RC14BreakEven(47,SETUP_SWEEP,-1,10,0)-9.5)<1e-8");
   Expect(RC13Valid(0),"RC13Valid(0)");
   Expect(RC13Valid(15),"RC13Valid(15)");
   Expect(RC13Valid(31),"RC13Valid(31)");
   Expect(RC13Valid(47),"RC13Valid(47)");
   Expect(!RC13Valid(49),"!RC13Valid(49)");
   Expect(!RC13Valid(32),"!RC13Valid(32)");
   Expect(!RC13Valid(64),"!RC13Valid(64)");
   Expect(!RC13Allow(2,SETUP_E03,1,100,102,16,101,0),"!RC13Allow(2,SETUP_E03,1,100,102,16,101,0)");
   Expect(RC13Allow(2,SETUP_E03,1,100,101,16,100,0),"RC13Allow(2,SETUP_E03,1,100,101,16,100,0)");
   Expect(RC13Allow(2,SETUP_E03,1,100,102,16,102,0),"RC13Allow(2,SETUP_E03,1,100,102,16,102,0)");
   Expect(!RC13Allow(2,SETUP_E03,-1,100,102,16,101,0),"!RC13Allow(2,SETUP_E03,-1,100,102,16,101,0)");
   Expect(RC13Allow(2,SETUP_E03|SETUP_E01,1,100,102,16,101,0),"RC13Allow(2,SETUP_E03|SETUP_E01,1,100,102,16,101,0)");
   Expect(RC13Allow(31,SETUP_E03,1,100,102,16,101,0),"RC13Allow(31,SETUP_E03,1,100,102,16,101,0)");
   Expect(!RC13Allow(47,SETUP_E03,1,100,102,16,101,0),"!RC13Allow(47,SETUP_E03,1,100,102,16,101,0)");
   Expect(!RC13Allow(8,SETUP_PB23,-1,100,101,4,103,-0.3),"!RC13Allow(8,SETUP_PB23,-1,100,101,4,103,-0.3)");
   Expect(RC13Allow(8,SETUP_PB23,-1,100,101,4,103,-0.4),"RC13Allow(8,SETUP_PB23,-1,100,101,4,103,-0.4)");
   Expect(RC13Allow(8,SETUP_PB23,-1,100,101,4,102.9,-0.3),"RC13Allow(8,SETUP_PB23,-1,100,101,4,102.9,-0.3)");
   Expect(RC13Allow(8,SETUP_PB23,1,100,101,4,103,-0.3),"RC13Allow(8,SETUP_PB23,1,100,101,4,103,-0.3)");
   Expect(RC13Allow(8,SETUP_PB23|SETUP_E04,-1,100,101,4,103,-0.3),"RC13Allow(8,SETUP_PB23|SETUP_E04,-1,100,101,4,103,-0.3)");
   Expect(RC13Allow(31,SETUP_PB23,-1,100,101,4,103,-0.3),"RC13Allow(31,SETUP_PB23,-1,100,101,4,103,-0.3)");
   Expect(!RC13Allow(47,SETUP_PB23,-1,100,101,4,103,-0.4),"!RC13Allow(47,SETUP_PB23,-1,100,101,4,103,-0.4)");
   Expect(!RC13Allow(4,SETUP_SWEEP,-1,5000,5001,4,5002,0),"!RC13Allow(4,SETUP_SWEEP,-1,5000,5001,4,5002,0)");
   Expect(RC13Allow(4,SETUP_SWEEP,-1,5000,5001,3.99,5002,0),"RC13Allow(4,SETUP_SWEEP,-1,5000,5001,3.99,5002,0)");
   Expect(RC13Allow(4,SETUP_SWEEP,-1,5000,5001,4,5000,0),"RC13Allow(4,SETUP_SWEEP,-1,5000,5001,4,5000,0)");
   Expect(RC13Allow(4,SETUP_SWEEP,1,5000,5001,4,5002,0),"RC13Allow(4,SETUP_SWEEP,1,5000,5001,4,5002,0)");
   Expect(RC13Allow(31,SETUP_SWEEP,-1,5000,5001,4,5002,0),"RC13Allow(31,SETUP_SWEEP,-1,5000,5001,4,5002,0)");
   Expect(!RC13Allow(47,SETUP_SWEEP,-1,5000,5001,3.9,5002,0),"!RC13Allow(47,SETUP_SWEEP,-1,5000,5001,3.9,5002,0)");
   Expect(!RC13Allow(2,SETUP_E03,1,100,101,0,101,0),"!RC13Allow(2,SETUP_E03,1,100,101,0,101,0)");
   Expect(!RC13Allow(4,SETUP_SWEEP,-1,100,99,4,100,0),"!RC13Allow(4,SETUP_SWEEP,-1,100,99,4,100,0)");
   Expect(RC13Allow(0,SETUP_E03,1,100,102,16,101,0),"RC13Allow(0,SETUP_E03,1,100,102,16,101,0)");
   Expect(RC13Snap(1,SETUP_E04,1,60,4,10,5,0),"RC13Snap(1,SETUP_E04,1,60,4,10,5,0)");
   Expect(RC13Snap(1,SETUP_E04,1,119,4,10,5,3),"RC13Snap(1,SETUP_E04,1,119,4,10,5,3)");
   Expect(!RC13Snap(1,SETUP_E04,1,59,4,10,5,0),"!RC13Snap(1,SETUP_E04,1,59,4,10,5,0)");
   Expect(!RC13Snap(1,SETUP_E04,1,120,4,10,5,0),"!RC13Snap(1,SETUP_E04,1,120,4,10,5,0)");
   Expect(!RC13Snap(1,SETUP_E04,1,60,4,10,5,4),"!RC13Snap(1,SETUP_E04,1,60,4,10,5,4)");
   Expect(!RC13Snap(1,SETUP_E04,1,60,4,9,5,0),"!RC13Snap(1,SETUP_E04,1,60,4,9,5,0)");
   Expect(!RC13Snap(1,SETUP_E04,1,60,4,10,4,0),"!RC13Snap(1,SETUP_E04,1,60,4,10,4,0)");
   Expect(!RC13Snap(1,SETUP_E04,-1,60,4,10,5,0),"!RC13Snap(1,SETUP_E04,-1,60,4,10,5,0)");
   Expect(!RC13Snap(1,SETUP_E04|SETUP_PB23,1,60,4,10,5,0),"!RC13Snap(1,SETUP_E04|SETUP_PB23,1,60,4,10,5,0)");
   Expect(!RC13Snap(0,SETUP_E04,1,60,4,10,5,0),"!RC13Snap(0,SETUP_E04,1,60,4,10,5,0)");
   Expect(!RC13Snap(1,SETUP_E04,1,60,0,10,5,0),"!RC13Snap(1,SETUP_E04,1,60,0,10,5,0)");
   Expect(!RC13Snap(31,SETUP_E04,1,60,4,10,5,0),"!RC13Snap(31,SETUP_E04,1,60,4,10,5,0)");
   Expect(RC13Snap(47,SETUP_E04,1,60,4,9,4,0),"RC13Snap(47,SETUP_E04,1,60,4,9,4,0)");
   Expect(RC12Valid(0),"RC12Valid(0)");
   Expect(RC12Valid(7),"RC12Valid(7)");
   Expect(RC12Valid(15),"RC12Valid(15)");
   Expect(RC12Valid(23),"RC12Valid(23)");
   Expect(!RC12Valid(8),"!RC12Valid(8)");
   Expect(!RC12Valid(25),"!RC12Valid(25)");
   Expect(!RC12Valid(32),"!RC12Valid(32)");
   Expect(!RC12Allow(4,SETUP_E04,1,100,135,100,12),"!RC12Allow(4,SETUP_E04,1,100,135,100,12)");
   Expect(RC12Allow(4,SETUP_E04,1,100,133,100,12),"RC12Allow(4,SETUP_E04,1,100,133,100,12)");
   Expect(RC12Allow(4,SETUP_E04,1,100,135,100,12.5),"RC12Allow(4,SETUP_E04,1,100,135,100,12.5)");
   Expect(RC12Allow(4,SETUP_E04,-1,100,135,100,-12),"RC12Allow(4,SETUP_E04,-1,100,135,100,-12)");
   Expect(RC12Allow(4,SETUP_PB23|SETUP_E04,1,100,135,100,12),"RC12Allow(4,SETUP_PB23|SETUP_E04,1,100,135,100,12)");
   Expect(RC12Allow(2,SETUP_E04,1,100,135,100,12),"RC12Allow(2,SETUP_E04,1,100,135,100,12)");
   Expect(!RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,120,100,-12),"!RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,120,100,-12)");
   Expect(RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,120,100,-12.5),"RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,120,100,-12.5)");
   Expect(RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,119,100,-12),"RC12Allow(2,SETUP_PB23|SETUP_E04,-1,100,119,100,-12)");
   Expect(RC12Allow(2,SETUP_PB23|SETUP_E04,1,100,120,100,-12),"RC12Allow(2,SETUP_PB23|SETUP_E04,1,100,120,100,-12)");
   Expect(RC12Allow(2,SETUP_E04,-1,100,120,100,-12),"RC12Allow(2,SETUP_E04,-1,100,120,100,-12)");
   Expect(!RC12Allow(4,SETUP_E04,1,101,100,100,50),"!RC12Allow(4,SETUP_E04,1,101,100,100,50)");
   Expect(!RC12Allow(4,SETUP_E04,1,100,110,0,50),"!RC12Allow(4,SETUP_E04,1,100,110,0,50)");
   Expect(!RC12Allow(4,SETUP_E04,1,0,10,100,50),"!RC12Allow(4,SETUP_E04,1,0,10,100,50)");
   Expect(RC12Allow(15,SETUP_E04,1,100,134,100,0),"RC12Allow(15,SETUP_E04,1,100,134,100,0)");
   Expect(!RC12Allow(23,SETUP_E04,1,100,133,100,0),"!RC12Allow(23,SETUP_E04,1,100,133,100,0)");
   Expect(RC12Allow(15,SETUP_PB23|SETUP_E04,-1,100,121,100,0),"RC12Allow(15,SETUP_PB23|SETUP_E04,-1,100,121,100,0)");
   Expect(!RC12Allow(23,SETUP_PB23|SETUP_E04,-1,100,119,100,0),"!RC12Allow(23,SETUP_PB23|SETUP_E04,-1,100,119,100,0)");
   Expect(RC12Allow(0,SETUP_E04,1,100,140,100,0),"RC12Allow(0,SETUP_E04,1,100,140,100,0)");
   Expect(RC12Brake(1,SETUP_E04,1,180,2,6,2),"RC12Brake(1,SETUP_E04,1,180,2,6,2)");
   Expect(RC12Brake(1,SETUP_E04,1,239,2,6,0),"RC12Brake(1,SETUP_E04,1,239,2,6,0)");
   Expect(!RC12Brake(1,SETUP_E04,1,240,2,6,0),"!RC12Brake(1,SETUP_E04,1,240,2,6,0)");
   Expect(!RC12Brake(1,SETUP_E04,1,179,2,6,0),"!RC12Brake(1,SETUP_E04,1,179,2,6,0)");
   Expect(!RC12Brake(1,SETUP_E04,1,180,2,6,2.5),"!RC12Brake(1,SETUP_E04,1,180,2,6,2.5)");
   Expect(!RC12Brake(1,SETUP_E04,1,180,2,5.99,1),"!RC12Brake(1,SETUP_E04,1,180,2,5.99,1)");
   Expect(!RC12Brake(1,SETUP_E04,1,180,0,6,0),"!RC12Brake(1,SETUP_E04,1,180,0,6,0)");
   Expect(!RC12Brake(1,SETUP_E04,-1,180,2,6,1),"!RC12Brake(1,SETUP_E04,-1,180,2,6,1)");
   Expect(!RC12Brake(1,SETUP_E04|SETUP_PB23,1,180,2,6,1),"!RC12Brake(1,SETUP_E04|SETUP_PB23,1,180,2,6,1)");
   Expect(!RC12Brake(6,SETUP_E04,1,180,2,6,1),"!RC12Brake(6,SETUP_E04,1,180,2,6,1)");
   Expect(!RC12Brake(15,SETUP_E04,1,180,2,6,1),"!RC12Brake(15,SETUP_E04,1,180,2,6,1)");
   Expect(RC12Brake(23,SETUP_E04,1,180,2,5,1),"RC12Brake(23,SETUP_E04,1,180,2,5,1)");
   Expect(RC11Valid(7),"RC11Valid(7)");
   Expect(RC11Valid(15),"RC11Valid(15)");
   Expect(RC11Valid(23),"RC11Valid(23)");
   Expect(!RC11Valid(24),"!RC11Valid(24)");
   Expect(!RC11Valid(32),"!RC11Valid(32)");
   Expect(!RC11Allow(1,SETUP_E01,1,108,10,100,0),"!RC11Allow(1,SETUP_E01,1,108,10,100,0)");
   Expect(RC11Allow(1,SETUP_E01,1,107.99,10,100,0),"RC11Allow(1,SETUP_E01,1,107.99,10,100,0)");
   Expect(RC11Allow(1,SETUP_E01,-1,108,10,100,0),"RC11Allow(1,SETUP_E01,-1,108,10,100,0)");
   Expect(RC11Allow(1,SETUP_E01|SETUP_E04,1,108,10,100,0),"RC11Allow(1,SETUP_E01|SETUP_E04,1,108,10,100,0)");
   Expect(RC11Allow(15,SETUP_E01,1,108,10,100,0),"RC11Allow(15,SETUP_E01,1,108,10,100,0)");
   Expect(!RC11Allow(23,SETUP_E01,1,107.5,10,100,0),"!RC11Allow(23,SETUP_E01,1,107.5,10,100,0)");
   Expect(RC11Allow(0,SETUP_E01,1,108,10,100,0),"RC11Allow(0,SETUP_E01,1,108,10,100,0)");
   Expect(!RC11Allow(1,SETUP_E01,1,108,0,100,0),"!RC11Allow(1,SETUP_E01,1,108,0,100,0)");
   Expect(!RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,3,4999,0.5),"!RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,3,4999,0.5)");
   Expect(RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,3,4999,0.61),"RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,3,4999,0.61)");
   Expect(RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,2.99,4999,0),"RC11Allow(2,SETUP_PB23|SETUP_E04,1,5000,2.99,4999,0)");
   Expect(RC11Allow(2,SETUP_E04,1,5000,3,4999,0),"RC11Allow(2,SETUP_E04,1,5000,3,4999,0)");
   Expect(RC11Allow(2,SETUP_PB23|SETUP_E04,-1,5000,3,4999,0),"RC11Allow(2,SETUP_PB23|SETUP_E04,-1,5000,3,4999,0)");
   Expect(RC11Allow(15,SETUP_PB23|SETUP_E04,1,5000,3,4999,0),"RC11Allow(15,SETUP_PB23|SETUP_E04,1,5000,3,4999,0)");
   Expect(!RC11Allow(23,SETUP_PB23|SETUP_E04,1,5000,2.9,4999,0),"!RC11Allow(23,SETUP_PB23|SETUP_E04,1,5000,2.9,4999,0)");
   Expect(RC11Stop(4,SETUP_E02,-1,14)==8,"RC11Stop(4,SETUP_E02,-1,14)==8");
   Expect(RC11Stop(7,SETUP_E02,-1,6)==6,"RC11Stop(7,SETUP_E02,-1,6)==6");
   Expect(RC11Stop(15,SETUP_E02,-1,14)==9,"RC11Stop(15,SETUP_E02,-1,14)==9");
   Expect(RC11Stop(23,SETUP_E02,-1,14)==7,"RC11Stop(23,SETUP_E02,-1,14)==7");
   Expect(RC11Stop(7,SETUP_E02,1,14)==14,"RC11Stop(7,SETUP_E02,1,14)==14");
   Expect(RC11Stop(7,SETUP_E02|SETUP_E01,-1,14)==14,"RC11Stop(7,SETUP_E02|SETUP_E01,-1,14)==14");
   Expect(RC11Stop(0,SETUP_E02,-1,14)==14,"RC11Stop(0,SETUP_E02,-1,14)==14");
   Expect(RC11Stop(4,SETUP_E02,-1,0)==0,"RC11Stop(4,SETUP_E02,-1,0)==0");
   Expect(!RC6Allow(RC6_CHASE,3,1,1,101,100,0),"!RC6Allow(RC6_CHASE,3,1,1,101,100,0)");
   Expect(RC6Allow(RC6_CHASE,3,1,1,100.99,100,0),"RC6Allow(RC6_CHASE,3,1,1,100.99,100,0)");
   Expect(RC6Allow(RC6_CHASE,3,-1,1,102,100,0),"RC6Allow(RC6_CHASE,3,-1,1,102,100,0)");
   Expect(RC6Allow(RC6_CHASE,3|SETUP_E06,1,1,102,100,0),"RC6Allow(RC6_CHASE,3|SETUP_E06,1,1,102,100,0)");
   Expect(!RC6Allow(RC6_CHASE,3,1,0,100,100,0),"!RC6Allow(RC6_CHASE,3,1,0,100,100,0)");
   Expect(RC6Allow(RC6_SLOPE,SETUP_PB23|SETUP_E04,1,2,101,100,0.06),"RC6Allow(RC6_SLOPE,SETUP_PB23|SETUP_E04,1,2,101,100,0.06)");
   Expect(!RC6Allow(RC6_SLOPE,SETUP_PB23|SETUP_E04,1,2,101,100,0.05),"!RC6Allow(RC6_SLOPE,SETUP_PB23|SETUP_E04,1,2,101,100,0.05)");
   Expect(RC6Allow(RC6_SLOPE,SETUP_E04,1,2,101,100,0),"RC6Allow(RC6_SLOPE,SETUP_E04,1,2,101,100,0)");
   Expect(RC6Stalled(RC6_STALL,3,1,300,2,2,1.4),"RC6Stalled(RC6_STALL,3,1,300,2,2,1.4)");
   Expect(!RC6Stalled(RC6_STALL,3,1,299,2,2,1.4),"!RC6Stalled(RC6_STALL,3,1,299,2,2,1.4)");
   Expect(!RC6Stalled(RC6_STALL,3,1,360,2,2,1.4),"!RC6Stalled(RC6_STALL,3,1,360,2,2,1.4)");
   Expect(!RC6Stalled(RC6_STALL,3,1,335,2,2,1.5),"!RC6Stalled(RC6_STALL,3,1,335,2,2,1.5)");
   Expect(!RC6Stalled(RC6_STALL,3,1,330,2,1.9,0),"!RC6Stalled(RC6_STALL,3,1,330,2,1.9,0)");
   Expect(!RC6Stalled(RC6_STALL,3,-1,300,2,2,1),"!RC6Stalled(RC6_STALL,3,-1,300,2,2,1)");
   Expect(RC6BreakEven(RC6_LOCK,3,1,0)==0.75,"RC6BreakEven(RC6_LOCK,3,1,0)==0.75");
   Expect(RC6BreakEven(RC6_LOCK,3,1,0.5)==0.5,"RC6BreakEven(RC6_LOCK,3,1,0.5)==0.5");
   Expect(RC6BreakEven(RC6_LOCK,3,-1,0)==0,"RC6BreakEven(RC6_LOCK,3,-1,0)==0");
   Expect(RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,1,14)==12,"RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,1,14)==12");
   Expect(RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,1,10)==10,"RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,1,10)==10");
   Expect(RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,-1,14)==14,"RC6Stop(RC6_GUARD,SETUP_PB23|SETUP_E04,-1,14)==14");
   Expect(RC6Stop(RC6_GUARD,SETUP_PB23,1,14)==14,"RC6Stop(RC6_GUARD,SETUP_PB23,1,14)==14");
   Expect(RC6Allow(5938179,3,1,1,102,100,0),"RC6Allow(5938179,3,1,1,102,100,0)");
   Expect(RC6BreakEven(5938179,3,1,0)==0,"RC6BreakEven(5938179,3,1,0)==0");
   Expect(!RC6Stalled(5938179,3,1,310,1,1,0),"!RC6Stalled(5938179,3,1,310,1,1,0)");
   Expect(!RC5Allow(RC5_ROOM,3,1,100,100.4,1,100,0),"!RC5Allow(RC5_ROOM,3,1,100,100.4,1,100,0)");
   Expect(RC5Allow(RC5_ROOM,3,1,100,100.5,1,100,0),"RC5Allow(RC5_ROOM,3,1,100,100.5,1,100,0)");
   Expect(RC5Allow(RC5_ROOM,3,1,100,100.4,1,100,-0.01),"RC5Allow(RC5_ROOM,3,1,100,100.4,1,100,-0.01)");
   Expect(RC5Allow(RC5_ROOM,3,-1,100,100.4,1,100,0),"RC5Allow(RC5_ROOM,3,-1,100,100.4,1,100,0)");
   Expect(RC5Allow(RC5_ROOM,3|SETUP_E06,1,100,100.4,1,100,0),"RC5Allow(RC5_ROOM,3|SETUP_E06,1,100,100.4,1,100,0)");
   Expect(RC5Allow(RC5_HEAT,1,-1,6000,6001,3,6000,0),"RC5Allow(RC5_HEAT,1,-1,6000,6001,3,6000,0)");
   Expect(!RC5Allow(RC5_HEAT,1,-1,6000,6001,3.01,6000,0),"!RC5Allow(RC5_HEAT,1,-1,6000,6001,3.01,6000,0)");
   Expect(RC5Allow(RC5_HEAT,1,1,6000,6001,3.01,6000,0),"RC5Allow(RC5_HEAT,1,1,6000,6001,3.01,6000,0)");
   Expect(RC5Allow(RC5_HEAT,1|SETUP_E04,-1,6000,6001,4,6000,0),"RC5Allow(RC5_HEAT,1|SETUP_E04,-1,6000,6001,4,6000,0)");
   Expect(RC5Allow(171011,1,-1,6000,6001,4,6000,0),"RC5Allow(171011,1,-1,6000,6001,4,6000,0)");
   Expect(MathAbs(RC5Distance(RC5_WIDE,512,-1,0.25,1.25)-1.45)<1e-8,"MathAbs(RC5Distance(RC5_WIDE,512,-1,0.25,1.25)-1.45)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_WIDE,512,-1,0.24,1.25)-1.25)<1e-8,"MathAbs(RC5Distance(RC5_WIDE,512,-1,0.24,1.25)-1.25)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_FLEX,512,-1,0.15,1.25)-1.25)<1e-8,"MathAbs(RC5Distance(RC5_FLEX,512,-1,0.15,1.25)-1.25)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_FLEX,512,-1,0.25,1.25)-1.35)<1e-8,"MathAbs(RC5Distance(RC5_FLEX,512,-1,0.25,1.25)-1.35)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_FLEX,512,-1,0.6,1.25)-1.45)<1e-8,"MathAbs(RC5Distance(RC5_FLEX,512,-1,0.6,1.25)-1.45)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_FLEX,512,1,0.30,1.25)-1.25)<1e-8,"MathAbs(RC5Distance(RC5_FLEX,512,1,0.30,1.25)-1.25)<1e-8");
   Expect(MathAbs(RC5Distance(RC5_FLEX,1,-1,0.3,1.25)-1.25)<1e-8,"MathAbs(RC5Distance(RC5_FLEX,1,-1,0.3,1.25)-1.25)<1e-8");
   Expect(MathAbs(RC5Distance(171011,512,-1,0.3,1.25)-1.25)<1e-8,"MathAbs(RC5Distance(171011,512,-1,0.3,1.25)-1.25)<1e-8");
   Expect(RC4Protect(RC4_LOCK,SETUP_SWEEP,-1,0)==0.5,"SWEEP lock");
   Expect(RC4Protect(RC4_LATELOCK,SETUP_SWEEP,-1,0)==0.9,"SWEEP late lock");
   Expect(RC4Protect(RC4_LOCK,SETUP_SWEEP,1,0)==0,"SWEEP buy preserved");
   Expect(RC4Protect(RC4_LOCK,SETUP_E03,-1,0.7)==0.7,"Other lock preserved");
   Expect(RC4Entry(RC4_SHALLOW,SETUP_E02,-1,1,99.75,100),"Minimum depth");
   Expect(!RC4Entry(RC4_SHALLOW,SETUP_E02,-1,1,99.8,100),"Weak E02");
   Expect(RC4Entry(RC4_SHALLOW,SETUP_E02|SETUP_E01,-1,1,99.8,100),"Skip mixed E02 filter");
   Expect(RC4Exit(RC4_REJECT,SETUP_SWEEP,-1,60,2,1.5,0),"Early rejection");
   Expect(!RC4Exit(RC4_REJECT,SETUP_SWEEP,-1,180,2,1.5,0),"Reject time limit");
   Expect(!RC4Exit(RC4_REJECT,SETUP_SWEEP,-1,60,2,1.5,0.2),"Reject MFE limit");
   Expect(RC4Exit(RC4_FAIL,SETUP_E01|SETUP_E04,1,60,1,1.5,0),"Failed buy");
   Expect(!RC4Exit(RC4_FAIL,SETUP_E01|SETUP_E04,-1,60,1,1.5,0),"Mixed sell preserved");
   Expect(!RC4Exit(RC4_FAIL,SETUP_E01|SETUP_E04,1,120,1,1.5,0),"No late closure");
   Expect(RC4Exit(RC4_FADE,SETUP_E01,-1,180,1,1.5,0.4),"Fade at minute three");
   Expect(!RC4Exit(RC4_FADE,SETUP_E01,-1,180,1,1.5,0.5),"Keep recovering E01");
   Expect(!RC4Exit(7171,SETUP_E01,-1,180,1,1.5,0),"Trace unchanged");
   Expect(RC3Pass(RC3_DEPTH,SETUP_E02,-1,99.5,99.6,1,100,0,99,100),"Depth accepts boundary");
   Expect(!RC3Pass(RC3_DEPTH,SETUP_E02,-1,99.6,99.7,1,100,0,99,100),"Reject shallow");
   Expect(RC3Pass(RC3_DEPTH,SETUP_E02|SETUP_E01,-1,99.6,99.7,1,100,0,99,100),"Ignore combined");
   Expect(RC3Pass(RC3_DEPTH,SETUP_E02,1,99.6,99.7,1,100,0,99,100),"Ignore buy");
   Expect(!RC3Pass(RC3_COUNTER,SETUP_E02,-1,99.6,99.7,1,100,0.03,99,100),"Reject countertrend");
   Expect(RC3Pass(RC3_COUNTER,SETUP_E02,-1,99.6,99.7,1,100,-0.03,99,100),"Keep downtrend");
   Expect(!RC3Pass(RC3_BREAK,SETUP_E01,-1,99.8,99.9,1,100,-0.06,100,100),"Break needed");
   Expect(RC3Pass(RC3_BREAK,SETUP_E01,-1,99.8,99.9,1,100,-0.06,99,100),"Break validated");
   Expect(!RC3Pass(RC3_COST,SETUP_E01,-1,99,99.3,1,100,-0.06,99,100),"High cost");
   Expect(RC3Pass(RC3_COST,SETUP_E01,-1,99,99.3,1,100,-0.01,99,100),"Gentle slope exempt");
   Expect(RC3FailedRecovery(RC3_GIVEBACK,SETUP_PB23,-1,1,0.8,99,101,101,100,100),"Adverse reversal");
   Expect(!RC3FailedRecovery(RC3_GIVEBACK,SETUP_PB23,-1,1,0.79,99,101,101,100,100),"MFE insufficient");
   Expect(!RC3FailedRecovery(RC3_GIVEBACK,SETUP_PB23,-1,1,0.8,99,101,101,100,102),"EMA200 holds");
   Expect(!RC3FailedRecovery(RC3_GIVEBACK,SETUP_PB23,1,1,0.8,99,101,101,100,100),"Buy exempt");
   Expect(RC3Size(RC3_TAPER,SETUP_E02,-1,1,99.9,100,100,0)==0.5,"Taper shallow");
   Expect(RC3Size(RC3_TAPER,SETUP_E01,-1,1,99,99.3,100,-0.1)==0.5,"Taper costly");
   Expect(RC3Size(RC3_TAPER,SETUP_SWEEP,-1,1,99,99.3,100,-0.1)==1,"SWEEP unchanged");
   SignalBar recent={},prior={};
   recent.time=600; prior.time=540;
   recent.ema23=100; prior.ema23=100;
   recent.close=99; prior.close=101;
   Expect(RC2EntryOK(RC_A1,SETUP_E01,-1,99,100),"A1 break");
   Expect(!RC2EntryOK(RC_A1,SETUP_E01,-1,100,100),"A1 strict");
   Expect(RC2EntryOK(RC_A1,SETUP_E01|SETUP_E04,-1,101,100),"A1 overlap exempt");
   Expect(RC2EntryOK(RC_A1,SETUP_E01,1,101,100),"A1 buy exempt");
   Expect(RC2Confirm(600,660,recent,0,0),"B1 one closed candle");
   Expect(!RC2Confirm(600,720,recent,0,0),"B1 no stale");
   Expect(!RC2Confirm(600,660,recent,0,SETUP_E04),"B1 avoids overlap");
   recent.close=101;
   Expect(!RC2Confirm(600,660,recent,0,0),"B1 invalidation");
   Expect(RC2Exit(RC_B2,SETUP_E02,-1,480,99,101,recent,prior),"B2 third minute");
   Expect(!RC2Exit(RC_B2,SETUP_E02,-1,479,99,101,recent,prior),"B2 expired");
   Expect(!RC2Exit(RC_B2,SETUP_E02,-1,480,102,101,recent,prior),"B2 profit exempt");
   Expect(RC2Exit(RC_C2,SETUP_PB23,-1,540,99,101,recent,prior),"C2 two closes");
   Expect(!RC2Exit(RC_C2,SETUP_PB23,-1,600,99,101,recent,prior),"C2 no prior pre-entry close");
   Expect(!RC2Exit(RC_C2,SETUP_PB23|SETUP_E02,-1,540,99,101,recent,prior),"C2 overlap exempt");
   Expect(!RC2Exit(RC_C2,SETUP_PB23,1,540,99,101,recent,prior),"C2 buy exempt");
   Expect(!RC2Protect(RC_BE_PB,SETUP_E02,-1),"BE isolation");
   Expect(RC2Protect(RC_BE_E02,SETUP_E02,-1),"BE E02");
   Expect(!RC2Protect(RC_BE_E01,SETUP_E01,1),"BE buy exempt");
   const long demo=ACCOUNT_TRADE_MODE_DEMO, hedge=ACCOUNT_MARGIN_MODE_RETAIL_HEDGING;
   const string server="Exness-MT5Trial7";
   Expect(DemoIdentity(true,42,42,server,demo,hedge,"US500m",PERIOD_M1),"Accept bound demo");
   Expect(!DemoIdentity(false,42,42,server,demo,hedge,"US500m",PERIOD_M1),"Observation default");
   Expect(!DemoIdentity(true,0,0,server,demo,hedge,"US500m",PERIOD_M1),"No empty login");
   Expect(!DemoIdentity(true,42,43,server,demo,hedge,"US500m",PERIOD_M1),"No other account");
   Expect(!DemoIdentity(true,42,42,"Other",demo,hedge,"US500m",PERIOD_M1),"No other server");
   Expect(!DemoIdentity(true,42,42,server,ACCOUNT_TRADE_MODE_REAL,hedge,"US500m",PERIOD_M1),"No real account");
   Expect(!DemoIdentity(true,42,42,server,ACCOUNT_TRADE_MODE_CONTEST,hedge,"US500m",PERIOD_M1),"No contest account");
   Expect(!DemoIdentity(true,42,42,server,demo,ACCOUNT_MARGIN_MODE_RETAIL_NETTING,"US500m",PERIOD_M1),"No netting");
   Expect(!DemoIdentity(true,42,42,server,demo,hedge,"US500",PERIOD_M1),"No symbol substitution");
   Expect(!DemoIdentity(true,42,42,server,demo,hedge,"US500m",PERIOD_M5),"M1 only");
   Expect(DemoLimits(9,10,990,1000,false,true),"Tenth position");
   Expect(!DemoLimits(10,10,990,1000,false,true),"Block eleventh");
   Expect(!DemoLimits(0,10,970,1000,false,true),"Equity cutoff");
   Expect(!DemoLimits(0,10,990,1000,true,true),"Pause entries");
   Expect(!DemoLimits(0,10,990,1000,false,false),"Wait for history");
   Expect(!DemoNote("OtherEA 1.081 p 4"),"Foreign comment");
   Expect(!DemoNote("SP500ema 1.081 p 4"),"Reject legacy demo tag");
   Expect(DemoNote("SP500ema 1.096 SWF p 512"),"Own SWEEP comment");
   TestSignals();
   TestTrailing();
   TestAdverseEntryPrice();
   TestResearchEntries();
   TestEmaExit();
   TestLongerRegime();
   TestResearchExcursions();
   TestPullbackConfirmation();
   TestPullbackRetest();
   TestPullbackTimingAndSwingRoom();
   TestBreakEven();
   TestPb23ProtectionLevel();
   TestSweepAndContext();
   TestLimitEntryPrice();
   TestRangeReversion();
   TestClosedLaneRisk();
   SignalBar confirmation = {};
   confirmation.close = 100.0;
   confirmation.open = 100.5;
   confirmation.ema23 = 100.25;
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, -1, 0.25, 0.125, 0.70) == 1.0,
          "E01 Sell meeting both boundaries retains full risk");
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, -1, 0.0, 0.25, 0.70) == 0.70,
          "E01 Sell shallow close below EMA23 reduces risk on its own");
   confirmation.open = 99.75;
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, -1, 0.25, 0.0, 0.70) == 0.70,
          "E01 Sell with a bullish candle reduces risk on its own");
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, -1, 0.0, 0.0, 0.70) == 1.0,
          "Disabled E01 Sell thresholds retain full risk");
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, 1, 0.125, 0.0, 0.75) == 1.0,
          "E01 Buy reaching the minimum bullish body retains full risk");
   Expect(E01ConfirmationRiskScale(confirmation, 2.0, 1, 0.25, 0.0, 0.75) == 0.75,
          "E01 Buy with a small bullish body uses reduced risk");
   Expect(RiskLimitedVolume(0.037, 0.01, 1.0, 0.01, 0.75) == 0.02,
          "Preferred sizing rounds the smaller volume down");
   Expect(RiskLimitedVolume(0.011, 0.01, 1.0, 0.01, 0.75) == 0.01,
          "Preferred sizing keeps the minimum lot when the entry budget covers it");
   Expect(RiskLimitedVolume(0.009, 0.01, 1.0, 0.01, 0.75) == 0.0,
          "The minimum lot cannot exceed the entry budget");
   Expect(ConservativeSizingStop(-1, 100.0, 108.0, 10.125, 0.25, 2) == 110.25,
          "Sell volume uses the wider distance rounded away from entry");
   Expect(ConservativeSizingStop(-1, 100.0, 112.0, 10.0, 0.25, 2) == 112.0,
          "The sizing reference cannot understate the actual stop distance");
   Expect(ConservativeSizingStop(-1, 100.0, 108.0, 0.0, 0.25, 2) == 108.0,
          "A disabled sizing reference retains the actual stop");
   Expect(TrailingReferenceATR(4.0, 2.0, 0.5, false) == 3.0, "Independent trailing can blend entry and live ATR");
   Expect(TrailingReferenceATR(1.0, 3.0, 1.0, true) == 1.0, "Cap mode still tightens trailing as ATR falls");
   Expect(TrailingReferenceATR(4.0, 2.0, 1.0, true) == 2.0, "Cap mode limits trail widening after entry");
   Expect(TrailingReferenceATR(4.0, 0.0, 1.0, false) == 4.0, "Unavailable entry ATR preserves trailing");
   SignalBar sellQuality = {};
   SignalBar earlier = {};
   sellQuality.ema23 = 100.0;
   sellQuality.close = 99.5;
   earlier.ema23 = 100.5;
   Expect(SellConfirmationVolumeScale(sellQuality, earlier, 2.0, 0.5, 0.25, 0.25, 0.25, 0.6) == 1.0,
          "Sell confirmation accepts all three boundaries");
   Expect(SellConfirmationVolumeScale(sellQuality, earlier, 2.0, 0.5, 0.30, 0.0, 0.0, 0.6) == 0.6,
          "A shallow EMA23 drift reduces the preferred Sell volume");
   Expect(SellConfirmationVolumeScale(sellQuality, earlier, 2.0, 0.5, 0.0, 0.30, 0.0, 0.6) == 0.6,
          "A shallow close below EMA23 reduces the preferred Sell volume");
   Expect(SellConfirmationVolumeScale(sellQuality, earlier, 2.0, 0.60, 0.0, 0.0, 0.25, 0.6) == 0.6,
          "Wide spread alone reduces preferred Sell volume");
   Expect(DailyEntryRiskMultiplier(10000.0, -19.99, 1.0, 0.20, 0.65) == 1.0, "Daily budget stays full before the soft threshold");
   Expect(DailyEntryRiskMultiplier(10000.0, -20.0, 1.0, 0.20, 0.65) == 0.65, "Daily budget is reduced at the soft threshold");
   Expect(DailyEntryRiskMultiplier(10000.0, -99.99, 1.0, 0.20, 0.65) == 0.65, "Soft budget stays reduced below the hard loss limit");
   Expect(DailyEntryRiskMultiplier(10000.0, -100.0, 1.0, 0.20, 0.65) == 0.0, "Hard daily loss limit blocks entry even with soft sizing");
   Expect(DailyEntryRiskMultiplier(10000.0, -80.0, 1.0, 0.0, 0.65) == 1.0, "Disabled soft threshold preserves the original budget");
   PullbackTrigger breakout = {};
   const datetime entry = D'2026.01.12 14:30:00';
   breakout.anchor = entry - 120;
   breakout.level = 100.0;
   breakout.atr = 2.0;
   Expect(!FailedBreakoutExitDue(breakout, 1, entry, entry, 99.0, 3, 0.25), "No failed breakout exit before an entry bar closes");
   Expect(FailedBreakoutExitDue(breakout, 1, entry, entry + 60, 99.25, 3, 0.25), "Buy closes below the locked breakout band");
   Expect(!FailedBreakoutExitDue(breakout, 1, entry, entry + 60, 99.5, 3, 0.25), "A close at the band boundary holds the Buy");
   Expect(FailedBreakoutExitDue(breakout, -1, entry, entry + 180, 100.75, 3, 0.25), "Sell closes on the last eligible bar above the band");
   Expect(!FailedBreakoutExitDue(breakout, -1, entry, entry + 240, 100.75, 3, 0.25), "Failed breakout exit expires after the window");
   Expect(!FailedBreakoutExitDue(breakout, -1, entry, entry + 60, 99.25, 3, 0.25), "A favorable close preserves the Sell");
   Expect(!FailedBreakoutExitDue(breakout, 1, entry, entry + 60, 99.0, 0, 0.25), "Zero bars disables the failed breakout exit");
   breakout.anchor = 0;
   Expect(!FailedBreakoutExitDue(breakout, 1, entry, entry + 60, 99.0, 3, 0.25), "Exit needs a confirmed PB23 breakout attached to the position");
   PrintFormat("SP500ema TESTS passed=%d failed=%d", passed, failed);
}

void TestPullbackTimingAndSwingRoom()
{
   SignalBar bars[SIGNAL_BAR_COUNT];
   DefaultBars(bars);
   SignalBar confirm = bars[0];
   const datetime anchor = confirm.time;
   PendingPullback pending = {};
   pending.bar = anchor;
   pending.extreme = 103.0;
   confirm.time = anchor + 60;
   confirm.close = 103.25;
   Expect(ConfirmPullback(pending, confirm, 1, 3, 2) == 0 && pending.bar == 0,
          "First-bar breakout is consumed when the minimum is two bars");
   pending.bar = anchor;
   confirm.close = 102.75;
   Expect(ConfirmPullback(pending, confirm, 1, 3, 2) == 0 && pending.bar == anchor,
          "No early breakout preserves the pending PB23");
   confirm.time = anchor + 120;
   confirm.close = 103.25;
   Expect(ConfirmPullback(pending, confirm, 1, 2, 2) == anchor,
          "First breakout on the second candle qualifies at both window limits");

   MqlRates rates[5];
   for(int i = 0; i < 5; ++i)
   {
      rates[i].time = anchor - (5 - i) * 60;
      rates[i].high = 100.0;
      rates[i].low = 98.0;
   }
   rates[0].high = 103.0;
   rates[2].high = 102.0;
   rates[2].low = 96.0;
   Expect(CheckSwingRoom(rates, 1, 101.75, 0.5) == SWING_ROOM_BLOCKED, "Buy detects resistance within the buffer");
   Expect(CheckSwingRoom(rates, 1, 101.5, 0.5) == SWING_ROOM_CLEAR, "Buy accepts resistance at the minimum distance");
   Expect(CheckSwingRoom(rates, 1, 102.75, 0.5) == SWING_ROOM_CLEAR, "Passed highs and unconfirmed edge highs do not block Buy");
   Expect(CheckSwingRoom(rates, -1, 96.25, 0.5) == SWING_ROOM_BLOCKED, "Sell detects nearby support below Bid");
   Expect(CheckSwingRoom(rates, -1, 95.75, 0.5) == SWING_ROOM_CLEAR, "A broken support does not block Sell");
   rates[4].time += 60;
   Expect(CheckSwingRoom(rates, 1, 103.0, 0.5) == SWING_HISTORY_INVALID, "Swing room rejects incomplete history");
}
