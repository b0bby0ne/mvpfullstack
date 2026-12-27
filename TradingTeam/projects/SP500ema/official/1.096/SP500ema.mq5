#property strict
#property version "1.096"
#property description "US500m M1 | Official Demo | RC14 Late | Demo hedge or Tester"

#include "SP500emaSignals.mqh"
#include "SP500emaExecution.mqh"
#include "SP500emaRC9.mqh"
#include "SP500emaRC10.mqh"
#include "SP500emaRC10Pause.mqh"
#include "SP500emaRC11.mqh"
#include "SP500emaMetrics.mqh"
#include "SP500emaResearch.mqh"

input string InpSymbol = "US500";
input uint   InpSetupMask = SETUP_LEGACY;
input bool   InpLogNoSignal = false;
input bool   InpTradeInTester = false;
input bool   InpTesterAllowE07 = false;
input bool   InpTesterLogPositions = false;
input bool   InpTesterLogResearch = false;
input bool   InpTesterVerbose = true;
input TrendFilterMode InpTesterTrendFilter = FILTER_DISABLED;
input bool   InpTesterRequireE07Retest = false;
input int    InpTesterE07RetestWindow = 1;
input double InpTesterE07MinRoomATR = 0.0;
input bool   InpTesterE07TargetEma200 = false;
input double InpTesterE07NetRewardRisk = 0.0;
input double InpTesterEstimatedRoundTripCostPerLot = 0.0;
input TesterEntrySide InpTesterEntrySide = ENTRY_BOTH;
input bool   InpTesterExclusiveSetup = false;
input double InpTesterEmaExitBandATR = -1.0;
input double InpTesterPb23MinGapATR = 0.0;
input double InpTesterPb23MaxGapATR = 0.0;
input int    InpTesterPb23ConfirmBars = 0;
input int    InpTesterPb23MinConfirmBars = 1;
input double InpTesterPb23SwingRoomATR = 0.0;
input double InpTesterPb23MaxPenetrationATR = -1.0;
input double InpTesterPb23QuoteCapATR = -1.0;
input int    InpTesterPb23RetestBars = 0;
input bool   InpTesterPb23StructureStop = false;
input double InpTesterPb23AnchorStopATR = -1.0;
input double InpTesterPb23DirectMinSpread = 0.0;
input double InpTesterPb23DirectWickATR = 0.25;
input int    InpTesterPb23FailExitBars = 0;
input double InpTesterPb23FailExitBandATR = 0.10;
input int    InpTesterTimeStopBars = 0;
input TesterRegimeMode InpTesterRegime = REGIME_DISABLED;
input ENUM_TIMEFRAMES InpTesterEntryContext = PERIOD_CURRENT;
input int    InpTesterSweepLookback = 3;
input int    InpTesterCooldownBars = 3;
input double InpTesterLimitEntryATR = 0.0;
input int    InpTesterLimitExpiryMinutes = 2;
input double InpTesterRangeMinDistanceATR = 0.75;
input double InpTesterSweepSpreadSwitch = 0.0;
input double InpTesterSweepWideFallbackMaxATR = 0.0;
input double InpTesterSweepStopATR = 3.0;
input double InpTesterSweepBuyStopATR = 0.0;
input uint   InpTesterSweepBuyStopHoursMask = 0;
input double InpTesterSweepBuySecondStopATR = 0.0;
input uint   InpTesterSweepBuySecondStopHoursMask = 0;
input int    InpTesterSweepBuyCooldownMinutes = 0;
input double InpTesterSweepBuyMaxBelowEma23ATR = 0.0;
input uint   InpTesterSweepBuyMaxBelowEma23HoursMask = 0;
input double InpTesterSweepSellMaxAboveEma23ATR = -1.0;
input double InpTesterSweepSellStopATR = 0.0;
input double InpTesterSweepSellWickStopBufferATR = -1.0;
input double InpTesterSweepSellWickStopMinATR = 0.75;
input double InpTesterSweepSellMinRejectionFraction = 0.0;
input double InpTesterSweepTargetATR = 6.0;
input double InpTesterSweepBuyTargetATR = 0.0;
input double InpTesterSweepSellTargetATR = 0.0;
input double InpTesterSweepMaxSpreadATR = 0.30;
input uint   InpTesterLowSpreadFallbackMask = 0;
input bool   InpTesterLowSpreadE01SellOnly = false;
input bool   InpTesterLowSpreadE02SellOnly = false;
input bool   InpTesterLowSpreadFallbackOnSweepHours = false;
input int    InpTesterMaxPositions = 1;
input bool   InpTesterIndependentPositions = false;
input double InpTesterIndependentRiskShare = 0.50;
input int    InpTesterIndependentMaxPerSetup = 0;
input int    InpTesterSecondaryMaxPerSetup = 0;
input uint   InpTesterSecondaryPositionMask = 0;
input double InpTesterPriorityRiskReserve = 0.0;
input uint   InpTesterPriorityRiskMask = SETUP_SWEEP | SETUP_E02 | SETUP_E07;
input bool   InpTesterIndependentLogPaths = false;
input int    InpTesterIndependentExitMinutes = 0;
input uint   InpTesterIndependentExitSetup = SETUP_PB23;
input TesterEntrySide InpTesterIndependentExitSide = ENTRY_SELL_ONLY;
input double InpTesterIndependentExitMaxMfeR = 0.07;
input double InpTesterIndependentExitMinAdverseR = 0.10;
input double InpTesterIndependentExitEmaBandATR = 0.0;
input uint   InpTesterIndependentExitHoursMask = 0;
input int    InpTesterSweepBuyStallMinutes = 0;
input double InpTesterSweepBuyStallMaxMfeR = 0.24;
input double InpTesterSweepBuyStallMinAdverseR = 0.18;
input double InpTesterSweepBuyStallEmaBandATR = -1.0;
input uint   InpTesterSweepBuyStallHoursMask = 0;
input int    InpTesterE01SellStallMinutes = 0;
input double InpTesterE01SellStallMaxMfeR = 0.06;
input double InpTesterE01SellStallMinAdverseR = 0.08;
input uint   InpTesterE01SellStallHoursMask = 0;
input uint   InpTesterIndependentEmaFailureMask = 0;
input TesterEntrySide InpTesterIndependentEmaFailureSide = ENTRY_SELL_ONLY;
input double InpTesterIndependentEmaFailureBandATR = 0.25;
input double InpTesterIndependentEmaFailureAdverseATR = 0.75;
input bool   InpTesterIndependentEmaFailureUseEma200 = false;
input bool   InpTesterIndependentEmaFailureContains = false;
input int    InpTesterIndependentEmaFailureCloses = 2;
input int    InpTesterLaneRiskLookback = 0;
input uint   InpTesterLaneRiskMask = 0;
input TesterEntrySide InpTesterLaneRiskSide = ENTRY_BOTH;
input double InpTesterLaneRiskMinimumPF = 1.0;
input double InpTesterLaneRiskMultiplier = 0.75;
input double InpTesterE01BuyRiskScale = 1.0;
input double InpTesterE01SellRiskScale = 1.0;
input uint   InpTesterE01BuyRiskHoursMask = 0;
input uint   InpTesterE01SellRiskHoursMask = 0;
input double InpTesterE01RiskHoursScale = 1.0;
input double InpTesterE01BuyHoursPreferredScale = 1.0;
input double InpTesterE01SellHoursPreferredScale = 1.0;
input double InpTesterE01BuyMinBodyATR = 0.0;
input double InpTesterE01BuyWeakRiskScale = 1.0;
input double InpTesterE01SellMinBodyATR = 0.0;
input double InpTesterE01SellMinBreakATR = 0.0;
input double InpTesterE01SellWeakRiskScale = 1.0;
input double InpTesterAddOnMinProfitATR = 0.0;
input double InpTesterPrimaryRiskShare = 0.50;
input uint   InpTesterAddOnSetupMask = SETUP_ALL;
input TesterEntrySide InpTesterAddOnSide = ENTRY_BOTH;
input TrendFilterMode InpTesterAddOnTrend = FILTER_DISABLED;
input bool   InpTesterAddOnRequireProtected = false;
input double InpTesterAddOnMaxSpreadATR = 0.0;
input double InpTesterAddOnTargetATR = 0.0;
input int    InpTesterAgedExitMinutes = 0;
input double InpTesterAgedExitMinAdverseATR = -1.0;
input bool   InpTesterAgedExitRequireEma200 = false;
input double InpTesterStandardPrimaryRiskScale = 1.0;
input double InpTesterSweepSellPrimaryRiskScale = 1.0;
input double InpTesterSweepBuyPrimaryRiskScale = 1.0;
input double InpTesterSweepTrailingStartATR = 0.0;
input double InpTesterSweepTrailingDistanceATR = 0.0;
input double InpTesterSweepBuyTrailingStartATR = 0.0;
input double InpTesterSweepBuyTrailingDistanceATR = 0.0;
input double InpTesterSweepBuySecondTrailingStartATR = 0.0;
input double InpTesterSweepBuySecondTrailingDistanceATR = 0.0;
input uint   InpTesterSweepBuySecondTrailingHoursMask = 0;
input double InpTesterSweepBuySoftTrailingStartATR = 0.0;
input double InpTesterSweepBuySoftTrailingDistanceATR = 0.0;
input double InpTesterSweepSellTrailingStartATR = 0.0;
input double InpTesterSweepSellTrailingDistanceATR = 0.0;
input int    InpTesterTrailingATRPeriod = 14;
input int    InpTesterEntryWaitSeconds = 0;
input int    InpTesterSpreadWaitSeconds = 0;
input uint   InpTesterPrimaryReducedSizeMask = 0;
input TesterEntrySide InpTesterPrimaryReducedSizeSide = ENTRY_BOTH;
input double InpTesterPrimaryReducedSizeMultiplier = 1.0;
input uint   InpTesterPrimarySecondReducedSizeMask = 0;
input TesterEntrySide InpTesterPrimarySecondReducedSizeSide = ENTRY_BOTH;
input double InpTesterPrimarySecondReducedSizeMultiplier = 1.0;
input bool   InpTesterPrimarySecondReducedSizeExactMask = false;
input uint   InpTesterPrimaryRiskHoursMask = 0;
input TesterEntrySide InpTesterPrimaryRiskHoursSide = ENTRY_BOTH;
input double InpTesterPrimaryRiskHoursMultiplier = 1.0;
input double InpTesterPb23BuyStopATR = 0.0;
input double InpTesterPb23BuyTargetATR = 0.0;
input double InpTesterPb23SellStopATR = 0.0;
input uint   InpTesterPb23SellStopHoursMask = 0;
input double InpTesterPb23SellTargetATR = 0.0;
input double InpTesterPb23SellSizingStopATR = 0.0;
input uint   InpTesterPb23SellRiskHoursMask = 0;
input double InpTesterPb23SellHoursRiskScale = 1.0;
input double InpTesterPb200BuyStopATR = 0.0;
input double InpTesterPb200SellStopATR = 0.0;
input double InpTesterE04StopATR = 0.0;
input double InpTesterE04BuyTargetATR = 0.0;
input double InpTesterE02BuyTargetATR = 0.0;
input double InpTesterE02SellTargetATR = 0.0;
input double InpTesterE02SellCorridorBodyATR = 0.0;
input double InpTesterE01SellTargetATR = 0.0;
input double InpTesterE01SellStopATR = 0.0;
input double InpTesterE01SellSizingStopATR = 0.0;
input double InpTesterE03StopATR = 0.0;
input double InpTesterE03SellStopATR = 0.0;
input double InpTesterE06StopATR = 0.0;
input double InpTesterE03MinBreakATR = 0.0;
input double InpTesterE06MinCloseATR = 0.0;
input double InpTesterE06MinEmaGapATR = 0.0;
input uint   InpTesterE03HoursMask = 0;
input uint   InpTesterE06HoursMask = 0;
input double InpTesterE03E06BreakEvenStartATR = 0.0;
input double InpTesterE03MinEmaGapATR = 0.0;
input double InpTesterE03MinEma200SlopeATR = 0.0;
input double InpTesterE03MaxCloseATR = 0.0;
input double InpTesterE03ConfirmationATR = 0.0;
input double InpTesterE06MinEma200SlopeATR = 0.0;
input double InpTesterE06BreakEvenStartATR = -1.0;
input bool   InpTesterPairDiagnostics = false;
input double InpTesterCombinedSellPreferredScale = 1.0;
input double InpTesterE05StopATR = 0.0;
input double InpTesterE07StopATR = 0.0;
input uint   InpTesterPb23BuyHoursMask = 0;
input uint   InpTesterPb23SellHoursMask = 0;
input bool   InpTesterPb23HoursIncludeOverlaps = false;
input string InpTesterExcludedSetupHours = "-";
input string InpTesterExcludedSetupHours2 = "-";
input string InpTesterExcludedSetupHours3 = "-";
input string InpTesterExcludedSetupHours4 = "-";
input string InpTesterExcludedSetupHours5 = "-";
input double InpTesterSetupHourPreferredScale = 0.0;
input uint   InpTesterPb200BuyHoursMask = 0;
input uint   InpTesterPb200SellHoursMask = 0;
input uint   InpTesterE01BuyHoursMask = 0;
input uint   InpTesterE01SellHoursMask = 0;
input uint   InpTesterE02BuyHoursMask = 0;
input uint   InpTesterE02SellHoursMask = 0;
input uint   InpTesterE04HoursMask = 0;
input uint   InpTesterE04BuyHoursMask = 0;
input uint   InpTesterE05HoursMask = 0;
input uint   InpTesterCombinedSellHoursMask = 0;
input uint   InpTesterCombinedPb200SellHoursMask = 0;
input bool   InpTesterAvoidE04E05Overlap = false;
input uint   InpTesterSweepBuyHoursMask = 0;
input uint   InpTesterSweepSellHoursMask = 0;
input double InpTesterSweepMinBodyATR = 0.0;
input double InpTesterPb23SellOverlapRiskScale = 1.0;
input double InpTesterPb23SellRejectionATR = 0.0;
input uint   InpTesterWeakSellSizingMask = 0;
input double InpTesterWeakSellMinDriftATR = 0.0;
input double InpTesterWeakSellMinRejectionATR = 0.0;
input double InpTesterWeakSellMaxSpreadATR = 0.0;
input double InpTesterWeakSellPreferredScale = 1.0;
input uint   InpTesterWeakTrendSizingMask = 0;
input TrendFilterMode InpTesterWeakTrendMode = FILTER_ALIGNED;
input TesterEntrySide InpTesterWeakTrendSide = ENTRY_SELL_ONLY;
input double InpTesterWeakTrendPreferredScale = 1.0;
input int    InpTesterSessionRiskLookback = 0;
input uint   InpTesterSessionRiskMask = 0;
input TesterEntrySide InpTesterSessionRiskSide = ENTRY_BOTH;
input double InpTesterSessionRiskMinimumPF = 1.0;
input double InpTesterSessionRiskPreferredScale = 0.55;
input uint   InpTesterSecondaryLanePreferredMask = 0;
input double InpTesterSecondaryLanePreferredScale = 1.0;
input uint   InpTesterBuyContextMask = 0;
input uint   InpTesterSellContextMask = 0;
input ulong  InpMagic = 5023200;
input ulong  InpDeviationPoints = 10;
input double InpRiskPercent = 0.25;
input double InpDailyLossPercent = 1.0;
input double InpTesterDailySoftLossPercent = 0.0;
input double InpTesterDailySoftRiskMultiplier = 0.65;
input uint   InpTesterDailySoftRiskMask = SETUP_SWEEP;
input double InpStopATR = 1.5;
input double InpTargetATR = 3.0;
input double InpMaxSpreadATR = 0.2;
input double InpTrailingStartATR = 1.5;
input double InpTrailingDistanceATR = 1.0;
input double InpTrailingStepATR = 0.25;
input bool   InpTesterTrailUseEntryATR = false;
input double InpTesterIndependentEntryATRWeight = 0.0;
input uint   InpTesterIndependentEntryATRMask = SETUP_ALL;
input bool   InpTesterIndependentATRCapOnly = false;
input double InpTesterBreakEvenStartATR = 0.0;

const string StrategyVersion = "1.096";
datetime confirmE02Bar=0;
const uint AllServerHoursMask = 0xFFFFFF;
const int SignalATRPeriod = 14;
const int SignalLifetimeSeconds = 30;
const int SwingRoomBars = 20;
int ema23Handle = INVALID_HANDLE;
int ema200Handle = INVALID_HANDLE;
int atrHandle = INVALID_HANDLE;
int trailingAtrHandle = INVALID_HANDLE;
int contextFastHandle = INVALID_HANDLE;
int contextSlowHandle = INVALID_HANDLE;
datetime processedBar = 0;
datetime lastSweepBuyFill = 0;
datetime atrBar = 0;
double trailingATR = 0.0;
bool strategyEnabled = false;
TesterExecution execution;
TesterResearch research;
bool trackTesterPaths = false;
PendingPullback pendingBuy;
PendingPullback pendingSell;
PullbackRetest retestBuy;
PullbackRetest retestSell;
datetime lastFollowBar = 0;
datetime lastTimeStopCheck = 0;
datetime timeStopExitBar = 0;
int validDays = 0;
long lastValidDay = -1;

struct SetupHourExclusion
{
   uint setup;
   int side;
   uint hours;
};

SetupHourExclusion setupHourExclusions[];

bool AppendSetupHourExclusions(const string specification)
{
   if(specification == "-")
      return true;

   string rules[];
   const int count = StringSplit(specification, '/', rules);
   const int offset = ArraySize(setupHourExclusions);
   if(count < 1 || offset + count > 128 || ArrayResize(setupHourExclusions, offset + count) != offset + count)
      return false;

   for(int i = 0; i < count; ++i)
   {
      string fields[];
      if(StringSplit(rules[i], ':', fields) != 3)
         return false;

      const long setup = StringToInteger(fields[0]);
      const long side = StringToInteger(fields[1]);
      const long hours = StringToInteger(fields[2]);
      if(setup < 1 || setup > (long)SETUP_ALL || (side != 1 && side != -1) || hours < 1 || hours > (long)AllServerHoursMask ||
         fields[0] != IntegerToString(setup) || fields[1] != IntegerToString(side) || fields[2] != IntegerToString(hours))
         return false;

      setupHourExclusions[offset + i].setup = (uint)setup;
      setupHourExclusions[offset + i].side = (int)side;
      setupHourExclusions[offset + i].hours = (uint)hours;
   }
   return true;
}

bool ConfigureSetupHourExclusions()
{
   ArrayResize(setupHourExclusions, 0);
   return MathIsValidNumber(InpTesterSetupHourPreferredScale) &&
          InpTesterSetupHourPreferredScale >= 0.0 && InpTesterSetupHourPreferredScale <= 1.0 &&
          AppendSetupHourExclusions(InpTesterExcludedSetupHours) &&
          AppendSetupHourExclusions(InpTesterExcludedSetupHours2) &&
          AppendSetupHourExclusions(InpTesterExcludedSetupHours3) &&
          AppendSetupHourExclusions(InpTesterExcludedSetupHours4) &&
          AppendSetupHourExclusions(InpTesterExcludedSetupHours5);
}

bool ValidSweepTrailing(const double start, const double distance)
{
   return (start == 0.0 && distance == 0.0) ||
          (InpTesterSweepSpreadSwitch > 0.0 && ValidIndicator(start) && ValidIndicator(distance));
}

bool ConfigureExecution()
{
   if(InpMagic == 0 || !ValidIndicator(InpRiskPercent) || InpRiskPercent > 100.0 ||
      !ValidIndicator(InpDailyLossPercent) || InpDailyLossPercent > 100.0 ||
      !MathIsValidNumber(InpTesterDailySoftLossPercent) || InpTesterDailySoftLossPercent < 0.0 ||
      InpTesterDailySoftLossPercent >= InpDailyLossPercent ||
      !ValidIndicator(InpTesterDailySoftRiskMultiplier) || InpTesterDailySoftRiskMultiplier > 1.0 ||
      (InpTesterDailySoftRiskMask & SETUP_ALL) != InpTesterDailySoftRiskMask ||
      (InpTesterDailySoftLossPercent > 0.0 && InpTesterDailySoftRiskMask == 0) ||
      !ValidIndicator(InpStopATR) || !ValidIndicator(InpTargetATR) ||
      !ValidIndicator(InpMaxSpreadATR) || !ValidIndicator(InpTrailingStartATR) ||
      !ValidIndicator(InpTrailingDistanceATR) || !ValidIndicator(InpTrailingStepATR) ||
      !MathIsValidNumber(InpTesterBreakEvenStartATR) || InpTesterBreakEvenStartATR == EMPTY_VALUE ||
      InpTesterBreakEvenStartATR < 0.0 ||
      !MathIsValidNumber(InpTesterEmaExitBandATR) || InpTesterEmaExitBandATR == EMPTY_VALUE ||
      !MathIsValidNumber(InpTesterPb23MinGapATR) || InpTesterPb23MinGapATR == EMPTY_VALUE ||
      !MathIsValidNumber(InpTesterPb23MaxGapATR) || InpTesterPb23MaxGapATR == EMPTY_VALUE ||
      InpTesterPb23MinGapATR < 0.0 || InpTesterPb23MaxGapATR < 0.0 ||
      InpTesterE07RetestWindow < 1 || InpTesterE07RetestWindow > SIGNAL_BAR_COUNT - 2 ||
      !MathIsValidNumber(InpTesterE07MinRoomATR) || InpTesterE07MinRoomATR == EMPTY_VALUE || InpTesterE07MinRoomATR < 0.0 ||
      !MathIsValidNumber(InpTesterE07NetRewardRisk) || InpTesterE07NetRewardRisk == EMPTY_VALUE || InpTesterE07NetRewardRisk < 0.0 ||
      !MathIsValidNumber(InpTesterEstimatedRoundTripCostPerLot) || InpTesterEstimatedRoundTripCostPerLot == EMPTY_VALUE ||
      InpTesterEstimatedRoundTripCostPerLot < 0.0 || InpTesterPb23ConfirmBars < 0 || InpTesterPb23ConfirmBars > 3 ||
      InpTesterPb23MinConfirmBars < 1 || InpTesterPb23MinConfirmBars > MathMax(1, InpTesterPb23ConfirmBars) ||
      !MathIsValidNumber(InpTesterPb23SwingRoomATR) || InpTesterPb23SwingRoomATR == EMPTY_VALUE ||
      InpTesterPb23SwingRoomATR < 0.0 || (InpTesterPb23SwingRoomATR > 0.0 && InpTesterPb23ConfirmBars == 0) ||
      !MathIsValidNumber(InpTesterPb23MaxPenetrationATR) || InpTesterPb23MaxPenetrationATR == EMPTY_VALUE ||
      !MathIsValidNumber(InpTesterPb23QuoteCapATR) || InpTesterPb23QuoteCapATR == EMPTY_VALUE ||
      InpTesterPb23RetestBars < 0 || InpTesterPb23RetestBars > 5 ||
      (InpTesterPb23ConfirmBars == 0 && (InpTesterPb23QuoteCapATR >= 0.0 || InpTesterPb23RetestBars > 0)) ||
      (InpTesterPb23StructureStop && InpTesterPb23RetestBars == 0) ||
      !MathIsValidNumber(InpTesterPb23AnchorStopATR) || InpTesterPb23AnchorStopATR == EMPTY_VALUE ||
      (InpTesterPb23AnchorStopATR >= 0.0 && (InpTesterPb23ConfirmBars == 0 || InpTesterPb23StructureStop)) ||
      !MathIsValidNumber(InpTesterPb23DirectMinSpread) || InpTesterPb23DirectMinSpread == EMPTY_VALUE ||
      InpTesterPb23DirectMinSpread < 0.0 || (InpTesterPb23DirectMinSpread > 0.0 && InpTesterPb23ConfirmBars == 0) ||
      !MathIsValidNumber(InpTesterPb23DirectWickATR) || InpTesterPb23DirectWickATR == EMPTY_VALUE ||
      InpTesterPb23FailExitBars < 0 || InpTesterPb23FailExitBars > 10 ||
      (InpTesterPb23FailExitBars > 0 && InpTesterPb23ConfirmBars == 0) ||
      !MathIsValidNumber(InpTesterPb23FailExitBandATR) || InpTesterPb23FailExitBandATR == EMPTY_VALUE ||
      InpTesterPb23FailExitBandATR < 0.0 ||
      InpTesterTimeStopBars < 0 ||
      InpTesterCooldownBars < 0 || InpTesterSweepLookback < 2 || InpTesterSweepLookback >= SIGNAL_BAR_COUNT ||
      !MathIsValidNumber(InpTesterLimitEntryATR) || InpTesterLimitEntryATR == EMPTY_VALUE || InpTesterLimitEntryATR < 0.0 ||
      (InpTesterLimitEntryATR > 0.0 && InpTesterLimitExpiryMinutes < 1) ||
      !ValidIndicator(InpTesterRangeMinDistanceATR) ||
      !MathIsValidNumber(InpTesterSweepSpreadSwitch) || InpTesterSweepSpreadSwitch == EMPTY_VALUE ||
      InpTesterSweepSpreadSwitch < 0.0 || !ValidIndicator(InpTesterSweepStopATR) ||
      (InpTesterSweepWideFallbackMaxATR != 0.0 && (!ValidIndicator(InpTesterSweepWideFallbackMaxATR) ||
       InpTesterSweepWideFallbackMaxATR > InpTesterSweepMaxSpreadATR || InpTesterSweepSpreadSwitch <= 0.0 ||
       (InpSetupMask & SETUP_SWEEP) == 0)) ||
      (InpTesterSweepBuyStopATR != 0.0 && !ValidIndicator(InpTesterSweepBuyStopATR)) ||
      (InpTesterSweepBuySecondStopATR != 0.0 && !ValidIndicator(InpTesterSweepBuySecondStopATR)) ||
      InpTesterSweepBuyCooldownMinutes < 0 ||
      (InpTesterSweepBuyMaxBelowEma23ATR != 0.0 && !ValidIndicator(InpTesterSweepBuyMaxBelowEma23ATR)) ||
      (InpTesterSweepSellMaxAboveEma23ATR != -1.0 && InpTesterSweepSellMaxAboveEma23ATR != 0.0 &&
       !ValidIndicator(InpTesterSweepSellMaxAboveEma23ATR)) ||
      (InpTesterSweepSellStopATR != 0.0 && !ValidIndicator(InpTesterSweepSellStopATR)) ||
      (InpTesterSweepSellWickStopBufferATR != -1.0 && InpTesterSweepSellWickStopBufferATR != 0.0 &&
       !ValidIndicator(InpTesterSweepSellWickStopBufferATR)) || !ValidIndicator(InpTesterSweepSellWickStopMinATR) ||
      !MathIsValidNumber(InpTesterSweepSellMinRejectionFraction) || InpTesterSweepSellMinRejectionFraction < 0.0 ||
      InpTesterSweepSellMinRejectionFraction > 1.0 ||
      !ValidIndicator(InpTesterSweepTargetATR) || !ValidIndicator(InpTesterSweepMaxSpreadATR) ||
      (InpTesterSweepBuyTargetATR != 0.0 && !ValidIndicator(InpTesterSweepBuyTargetATR)) ||
      (InpTesterSweepSellTargetATR != 0.0 && !ValidIndicator(InpTesterSweepSellTargetATR)) ||
      (InpTesterLowSpreadFallbackMask & SETUP_LEGACY) != InpTesterLowSpreadFallbackMask ||
      (InpTesterLowSpreadFallbackMask != 0 && (InpTesterSweepSpreadSwitch == 0.0 ||
       (InpSetupMask & SETUP_SWEEP) == 0 || (InpSetupMask & InpTesterLowSpreadFallbackMask) != InpTesterLowSpreadFallbackMask)) ||
      InpTesterMaxPositions < 1 || InpTesterMaxPositions > (InpTesterIndependentPositions ? TesterIndependentPositionLimit : 2) ||
      !ValidIndicator(InpTesterIndependentRiskShare) || InpTesterIndependentRiskShare > 1.0 ||
      InpTesterIndependentMaxPerSetup < 0 || InpTesterIndependentMaxPerSetup > InpTesterMaxPositions ||
      InpTesterSecondaryMaxPerSetup < 0 || InpTesterSecondaryMaxPerSetup > InpTesterMaxPositions ||
      (InpTesterSecondaryPositionMask & SETUP_ALL) != InpTesterSecondaryPositionMask ||
      (InpTesterSecondaryMaxPerSetup > 0 && (!InpTesterIndependentPositions || InpTesterSecondaryPositionMask == 0)) ||
      !MathIsValidNumber(InpTesterPriorityRiskReserve) || InpTesterPriorityRiskReserve < 0.0 || InpTesterPriorityRiskReserve >= 1.0 ||
      (InpTesterPriorityRiskMask & SETUP_ALL) != InpTesterPriorityRiskMask ||
      (InpTesterPriorityRiskReserve > 0.0 && (!InpTesterIndependentPositions || InpTesterPriorityRiskMask == 0)) ||
      InpTesterIndependentExitMinutes < 0 || InpTesterIndependentExitSetup == 0 ||
      (InpTesterIndependentExitSetup & SETUP_ALL) != InpTesterIndependentExitSetup ||
      InpTesterSweepBuyStallMinutes < 0 || InpTesterE01SellStallMinutes < 0 ||
      (!InpTesterIndependentPositions && (InpTesterIndependentLogPaths || InpTesterIndependentExitMinutes > 0 ||
       InpTesterSweepBuyStallMinutes > 0 || InpTesterE01SellStallMinutes > 0 || InpTesterIndependentEmaFailureMask != 0)) ||
      (InpTesterIndependentEmaFailureMask & SETUP_ALL) != InpTesterIndependentEmaFailureMask ||
      InpTesterIndependentEmaFailureCloses < 1 || InpTesterIndependentEmaFailureCloses > 2 ||
      !ValidIndicator(InpTesterIndependentEmaFailureBandATR) || !ValidIndicator(InpTesterIndependentEmaFailureAdverseATR) ||
      !ValidIndicator(InpTesterIndependentExitMaxMfeR) || !ValidIndicator(InpTesterIndependentExitMinAdverseR) ||
      !MathIsValidNumber(InpTesterIndependentExitEmaBandATR) || InpTesterIndependentExitEmaBandATR == EMPTY_VALUE ||
      InpTesterIndependentExitEmaBandATR < -1.0 ||
      ((InpTesterIndependentExitHoursMask | InpTesterSweepBuyStallHoursMask | InpTesterE01SellStallHoursMask) &
       ~AllServerHoursMask) != 0 ||
      !ValidIndicator(InpTesterE01SellStallMaxMfeR) || !ValidIndicator(InpTesterE01SellStallMinAdverseR) ||
      !ValidIndicator(InpTesterSweepBuyStallMaxMfeR) || !ValidIndicator(InpTesterSweepBuyStallMinAdverseR) ||
      !MathIsValidNumber(InpTesterSweepBuyStallEmaBandATR) || InpTesterSweepBuyStallEmaBandATR == EMPTY_VALUE ||
      InpTesterSweepBuyStallEmaBandATR < -1.0 ||
      InpTesterLaneRiskLookback < 0 || InpTesterLaneRiskLookback > LaneRiskMaxLookback ||
      (InpTesterLaneRiskMask & SETUP_ALL) != InpTesterLaneRiskMask ||
      (InpTesterLaneRiskLookback > 0 && (!InpTesterIndependentPositions || InpTesterLaneRiskLookback < 5 || InpTesterLaneRiskMask == 0)) ||
      !ValidIndicator(InpTesterLaneRiskMinimumPF) || !ValidIndicator(InpTesterLaneRiskMultiplier) || InpTesterLaneRiskMultiplier > 1.0 ||
      !ValidIndicator(InpTesterE01BuyRiskScale) || InpTesterE01BuyRiskScale > 1.0 ||
      !ValidIndicator(InpTesterE01SellRiskScale) || InpTesterE01SellRiskScale > 1.0 ||
      ((InpTesterE01BuyRiskHoursMask | InpTesterE01SellRiskHoursMask) & ~AllServerHoursMask) != 0 ||
      !ValidIndicator(InpTesterE01RiskHoursScale) || InpTesterE01RiskHoursScale > 1.0 ||
      !ValidIndicator(InpTesterE01BuyHoursPreferredScale) || InpTesterE01BuyHoursPreferredScale > 1.0 ||
      !ValidIndicator(InpTesterE01SellHoursPreferredScale) || InpTesterE01SellHoursPreferredScale > 1.0 ||
      (InpTesterE01BuyMinBodyATR != 0.0 && !ValidIndicator(InpTesterE01BuyMinBodyATR)) ||
      !ValidIndicator(InpTesterE01BuyWeakRiskScale) || InpTesterE01BuyWeakRiskScale > 1.0 ||
      (InpTesterE01SellMinBodyATR != 0.0 && !ValidIndicator(InpTesterE01SellMinBodyATR)) ||
      (InpTesterE01SellMinBreakATR != 0.0 && !ValidIndicator(InpTesterE01SellMinBreakATR)) ||
      !ValidIndicator(InpTesterE01SellWeakRiskScale) || InpTesterE01SellWeakRiskScale > 1.0 ||
      !MathIsValidNumber(InpTesterAddOnMinProfitATR) || InpTesterAddOnMinProfitATR == EMPTY_VALUE ||
      InpTesterAddOnMinProfitATR < 0.0 ||
      !MathIsValidNumber(InpTesterPrimaryRiskShare) || InpTesterPrimaryRiskShare < 0.50 || InpTesterPrimaryRiskShare >= 1.0 ||
      (InpTesterAddOnSetupMask & SETUP_ALL) != InpTesterAddOnSetupMask ||
      (InpTesterAddOnMaxSpreadATR != 0.0 && !ValidIndicator(InpTesterAddOnMaxSpreadATR)) ||
      (InpTesterAddOnTargetATR != 0.0 && !ValidIndicator(InpTesterAddOnTargetATR)) ||
      InpTesterAgedExitMinutes < 0 || !MathIsValidNumber(InpTesterAgedExitMinAdverseATR) ||
      InpTesterAgedExitMinAdverseATR == EMPTY_VALUE || InpTesterAgedExitMinAdverseATR < -1.0 ||
      !ValidIndicator(InpTesterStandardPrimaryRiskScale) || InpTesterStandardPrimaryRiskScale > 1.0 ||
      !ValidIndicator(InpTesterSweepSellPrimaryRiskScale) || InpTesterSweepSellPrimaryRiskScale > 1.0 ||
      !ValidIndicator(InpTesterSweepBuyPrimaryRiskScale) || InpTesterSweepBuyPrimaryRiskScale > 1.0 ||
      !ValidIndicator(InpTesterPb23SellOverlapRiskScale) || InpTesterPb23SellOverlapRiskScale > 1.0 ||
      (InpTesterSweepMinBodyATR != 0.0 && !ValidIndicator(InpTesterSweepMinBodyATR)) ||
      (InpTesterPb23SellRejectionATR != 0.0 && !ValidIndicator(InpTesterPb23SellRejectionATR)) ||
      (InpTesterWeakSellSizingMask & ~SETUP_ALL) != 0 ||
      (InpTesterWeakSellMinDriftATR != 0.0 && !ValidIndicator(InpTesterWeakSellMinDriftATR)) ||
      (InpTesterWeakSellMinRejectionATR != 0.0 && !ValidIndicator(InpTesterWeakSellMinRejectionATR)) ||
      (InpTesterWeakSellMaxSpreadATR != 0.0 && !ValidIndicator(InpTesterWeakSellMaxSpreadATR)) ||
      !ValidIndicator(InpTesterWeakSellPreferredScale) || InpTesterWeakSellPreferredScale > 1.0 ||
      (InpTesterWeakTrendSizingMask & SETUP_ALL) != InpTesterWeakTrendSizingMask ||
      !ValidIndicator(InpTesterWeakTrendPreferredScale) || InpTesterWeakTrendPreferredScale > 1.0 ||
      InpTesterSessionRiskLookback < 0 || InpTesterSessionRiskLookback > LaneRiskMaxLookback ||
      (InpTesterSessionRiskMask & SETUP_ALL) != InpTesterSessionRiskMask ||
      (InpTesterSessionRiskLookback > 0 && (!InpTesterIndependentPositions || InpTesterSessionRiskLookback < 5 ||
       InpTesterSessionRiskMask == 0)) || !ValidIndicator(InpTesterSessionRiskMinimumPF) ||
      !ValidIndicator(InpTesterSessionRiskPreferredScale) || InpTesterSessionRiskPreferredScale > 1.0 ||
      (InpTesterSecondaryLanePreferredMask & SETUP_ALL) != InpTesterSecondaryLanePreferredMask ||
      !ValidIndicator(InpTesterSecondaryLanePreferredScale) || InpTesterSecondaryLanePreferredScale > 1.0 ||
      !ValidSweepTrailing(InpTesterSweepTrailingStartATR, InpTesterSweepTrailingDistanceATR) ||
      !ValidSweepTrailing(InpTesterSweepBuyTrailingStartATR, InpTesterSweepBuyTrailingDistanceATR) ||
      !ValidSweepTrailing(InpTesterSweepBuySecondTrailingStartATR, InpTesterSweepBuySecondTrailingDistanceATR) ||
      !ValidSweepTrailing(InpTesterSweepBuySoftTrailingStartATR, InpTesterSweepBuySoftTrailingDistanceATR) ||
      !ValidSweepTrailing(InpTesterSweepSellTrailingStartATR, InpTesterSweepSellTrailingDistanceATR) ||
      InpTesterTrailingATRPeriod < 2 ||
      (InpTesterTrailUseEntryATR && InpTesterTrailingATRPeriod != SignalATRPeriod) ||
      !MathIsValidNumber(InpTesterIndependentEntryATRWeight) || InpTesterIndependentEntryATRWeight < 0.0 ||
      InpTesterIndependentEntryATRWeight > 1.0 || (InpTesterIndependentEntryATRMask & ~SETUP_ALL) != 0 ||
      (InpTesterIndependentEntryATRWeight > 0.0 && (!InpTesterIndependentPositions || InpTesterIndependentEntryATRMask == 0)) ||
      InpTesterEntryWaitSeconds < 0 || InpTesterEntryWaitSeconds >= SignalLifetimeSeconds ||
      InpTesterSpreadWaitSeconds < 0 || InpTesterSpreadWaitSeconds >= SignalLifetimeSeconds ||
      (InpTesterSpreadWaitSeconds != 0 && InpTesterSpreadWaitSeconds <= InpTesterEntryWaitSeconds) ||
      (InpTesterPrimaryReducedSizeMask & SETUP_ALL) != InpTesterPrimaryReducedSizeMask ||
      !ValidIndicator(InpTesterPrimaryReducedSizeMultiplier) || InpTesterPrimaryReducedSizeMultiplier > 1.0 ||
      (InpTesterPrimarySecondReducedSizeMask & SETUP_ALL) != InpTesterPrimarySecondReducedSizeMask ||
      !ValidIndicator(InpTesterPrimarySecondReducedSizeMultiplier) || InpTesterPrimarySecondReducedSizeMultiplier > 1.0 ||
      (InpTesterPrimaryRiskHoursMask & AllServerHoursMask) != InpTesterPrimaryRiskHoursMask ||
      !ValidIndicator(InpTesterPrimaryRiskHoursMultiplier) || InpTesterPrimaryRiskHoursMultiplier > 1.0 ||
      (InpTesterPb23BuyStopATR != 0.0 && !ValidIndicator(InpTesterPb23BuyStopATR)) ||
      (InpTesterPb23BuyTargetATR != 0.0 && !ValidIndicator(InpTesterPb23BuyTargetATR)) ||
      (InpTesterPb23SellStopATR != 0.0 && !ValidIndicator(InpTesterPb23SellStopATR)) ||
      (InpTesterPb23SellTargetATR != 0.0 && !ValidIndicator(InpTesterPb23SellTargetATR)) ||
      (InpTesterPb23SellSizingStopATR != 0.0 && !ValidIndicator(InpTesterPb23SellSizingStopATR)) ||
      ((InpTesterPb23SellRiskHoursMask | InpTesterPb23SellStopHoursMask) & ~AllServerHoursMask) != 0 ||
      !ValidIndicator(InpTesterPb23SellHoursRiskScale) || InpTesterPb23SellHoursRiskScale > 1.0 ||
      (InpTesterPb200BuyStopATR != 0.0 && !ValidIndicator(InpTesterPb200BuyStopATR)) ||
      (InpTesterPb200SellStopATR != 0.0 && !ValidIndicator(InpTesterPb200SellStopATR)) ||
      (InpTesterE04StopATR != 0.0 && !ValidIndicator(InpTesterE04StopATR)) ||
      (InpTesterE04BuyTargetATR != 0.0 && !ValidIndicator(InpTesterE04BuyTargetATR)) ||
      (InpTesterE02BuyTargetATR != 0.0 && !ValidIndicator(InpTesterE02BuyTargetATR)) ||
      (InpTesterE02SellTargetATR != 0.0 && !ValidIndicator(InpTesterE02SellTargetATR)) ||
      (InpTesterE02SellCorridorBodyATR != 0.0 && !ValidIndicator(InpTesterE02SellCorridorBodyATR)) ||
      (InpTesterE01SellTargetATR != 0.0 && !ValidIndicator(InpTesterE01SellTargetATR)) ||
      (InpTesterE01SellStopATR != 0.0 && !ValidIndicator(InpTesterE01SellStopATR)) ||
      (InpTesterE01SellSizingStopATR != 0.0 && !ValidIndicator(InpTesterE01SellSizingStopATR)) ||
      (InpTesterE03StopATR != 0.0 && !ValidIndicator(InpTesterE03StopATR)) ||
      (InpTesterE03SellStopATR != 0.0 && !ValidIndicator(InpTesterE03SellStopATR)) ||
      (InpTesterE06StopATR != 0.0 && !ValidIndicator(InpTesterE06StopATR)) ||
      (InpTesterE03MinBreakATR != 0.0 && !ValidIndicator(InpTesterE03MinBreakATR)) ||
      (InpTesterE06MinCloseATR != 0.0 && !ValidIndicator(InpTesterE06MinCloseATR)) ||
      (InpTesterE06MinEmaGapATR != 0.0 && !ValidIndicator(InpTesterE06MinEmaGapATR)) ||
      ((InpTesterE03HoursMask | InpTesterE06HoursMask) & ~AllServerHoursMask) != 0 ||
      (InpTesterE03E06BreakEvenStartATR != 0.0 && !ValidIndicator(InpTesterE03E06BreakEvenStartATR)) ||
      (InpTesterE03MinEmaGapATR != 0.0 && !ValidIndicator(InpTesterE03MinEmaGapATR)) ||
      (InpTesterE03MinEma200SlopeATR != 0.0 && !ValidIndicator(InpTesterE03MinEma200SlopeATR)) ||
      (InpTesterE03MaxCloseATR != 0.0 && !ValidIndicator(InpTesterE03MaxCloseATR)) ||
      (InpTesterE03ConfirmationATR != 0.0 && !ValidIndicator(InpTesterE03ConfirmationATR)) ||
      (InpTesterE06MinEma200SlopeATR != 0.0 && !ValidIndicator(InpTesterE06MinEma200SlopeATR)) ||
      (InpTesterE06BreakEvenStartATR != -1.0 && InpTesterE06BreakEvenStartATR != 0.0 &&
       !ValidIndicator(InpTesterE06BreakEvenStartATR)) ||
      !ValidIndicator(InpTesterCombinedSellPreferredScale) || InpTesterCombinedSellPreferredScale > 1.0 ||
      (InpTesterE05StopATR != 0.0 && !ValidIndicator(InpTesterE05StopATR)) ||
      (InpTesterE07StopATR != 0.0 && !ValidIndicator(InpTesterE07StopATR)) ||
      ((InpTesterPb23BuyHoursMask | InpTesterPb23SellHoursMask | InpTesterPb200BuyHoursMask | InpTesterPb200SellHoursMask |
        InpTesterE01BuyHoursMask | InpTesterE01SellHoursMask | InpTesterE02BuyHoursMask | InpTesterE02SellHoursMask | InpTesterE04HoursMask |
        InpTesterE04BuyHoursMask | InpTesterE05HoursMask | InpTesterCombinedSellHoursMask | InpTesterCombinedPb200SellHoursMask |
        InpTesterSweepBuyHoursMask | InpTesterSweepBuyStopHoursMask | InpTesterSweepBuyMaxBelowEma23HoursMask |
        InpTesterSweepBuySecondStopHoursMask | InpTesterSweepBuySecondTrailingHoursMask | InpTesterSweepSellHoursMask) &
       ~AllServerHoursMask) != 0 ||
      ((InpTesterBuyContextMask | InpTesterSellContextMask) & ~SETUP_ALL) != 0 ||
      (InpTesterEntryContext == PERIOD_CURRENT && (InpTesterBuyContextMask | InpTesterSellContextMask) != 0) ||
      (InpTesterMaxPositions > 1 && (trackTesterPaths || InpTesterLimitEntryATR > 0.0 || InpTesterEmaExitBandATR >= 0.0)) ||
      (InpTesterEntryContext != PERIOD_CURRENT && PeriodSeconds(InpTesterEntryContext) <= 60) ||
      (InpTesterPb23MaxGapATR > 0.0 && InpTesterPb23MaxGapATR <= InpTesterPb23MinGapATR))
      return false;

   ExecutionSettings config;
   config.magic = InpMagic;
   config.deviationPoints = InpDeviationPoints;
   config.cooldownBars = InpTesterCooldownBars;
   config.limitEntryATR = InpTesterLimitEntryATR;
   config.limitExpiryMinutes = InpTesterLimitExpiryMinutes;
   config.riskPercent = InpRiskPercent;
   config.maxPositions = InpTesterMaxPositions;
   config.independentPositions = InpTesterIndependentPositions;
   config.independentRiskShare = InpTesterIndependentRiskShare;
   config.independentMaxPerSetup = InpTesterIndependentMaxPerSetup;
   config.secondaryMaxPerSetup = InpTesterSecondaryMaxPerSetup;
   config.secondaryPositionMask = InpTesterSecondaryPositionMask;
   config.priorityRiskReserve = InpTesterPriorityRiskReserve;
   config.priorityRiskMask = InpTesterPriorityRiskMask;
   config.independentLogPaths = InpTesterIndependentLogPaths;
   config.independentExit.minutes = InpTesterIndependentExitMinutes;
   config.independentExit.setup = InpTesterIndependentExitSetup;
   config.independentExit.side = InpTesterIndependentExitSide == ENTRY_BUY_ONLY ? 1 :
                                (InpTesterIndependentExitSide == ENTRY_SELL_ONLY ? -1 : 0);
   config.independentExit.maxMfeR = InpTesterIndependentExitMaxMfeR;
   config.independentExit.minAdverseR = InpTesterIndependentExitMinAdverseR;
   config.independentExit.emaBandATR = InpTesterIndependentExitEmaBandATR;
   config.independentExit.hoursMask = InpTesterIndependentExitHoursMask;
   config.sweepBuyExit.minutes = InpTesterSweepBuyStallMinutes;
   config.sweepBuyExit.setup = SETUP_SWEEP;
   config.sweepBuyExit.side = 1;
   config.sweepBuyExit.maxMfeR = InpTesterSweepBuyStallMaxMfeR;
   config.sweepBuyExit.minAdverseR = InpTesterSweepBuyStallMinAdverseR;
   config.sweepBuyExit.emaBandATR = InpTesterSweepBuyStallEmaBandATR;
   config.sweepBuyExit.hoursMask = InpTesterSweepBuyStallHoursMask;
   config.e01SellExit.minutes = InpTesterE01SellStallMinutes;
   config.e01SellExit.setup = SETUP_E01;
   config.e01SellExit.side = -1;
   config.e01SellExit.maxMfeR = InpTesterE01SellStallMaxMfeR;
   config.e01SellExit.minAdverseR = InpTesterE01SellStallMinAdverseR;
   config.e01SellExit.emaBandATR = -1.0;
   config.e01SellExit.hoursMask = InpTesterE01SellStallHoursMask;
   config.emaFailureMask = InpTesterIndependentEmaFailureMask;
   config.emaFailureSide = InpTesterIndependentEmaFailureSide == ENTRY_BUY_ONLY ? 1 :
                           (InpTesterIndependentEmaFailureSide == ENTRY_SELL_ONLY ? -1 : 0);
   config.emaFailureBandATR = InpTesterIndependentEmaFailureBandATR;
   config.emaFailureAdverseATR = InpTesterIndependentEmaFailureAdverseATR;
   config.emaFailureUseEma200 = InpTesterIndependentEmaFailureUseEma200;
   config.emaFailureContains = InpTesterIndependentEmaFailureContains;
   config.emaFailureCloses = InpTesterIndependentEmaFailureCloses;
   config.laneRiskLookback = InpTesterLaneRiskLookback;
   config.laneRiskMask = InpTesterLaneRiskMask;
   config.laneRiskSide = InpTesterLaneRiskSide == ENTRY_BUY_ONLY ? 1 : (InpTesterLaneRiskSide == ENTRY_SELL_ONLY ? -1 : 0);
   config.laneRiskMinimumPF = InpTesterLaneRiskMinimumPF;
   config.laneRiskMultiplier = InpTesterLaneRiskMultiplier;
   config.sessionRiskLookback = InpTesterSessionRiskLookback;
   config.sessionRiskMask = InpTesterSessionRiskMask;
   config.sessionRiskSide = InpTesterSessionRiskSide == ENTRY_BUY_ONLY ? 1 : (InpTesterSessionRiskSide == ENTRY_SELL_ONLY ? -1 : 0);
   config.sessionRiskMinimumPF = InpTesterSessionRiskMinimumPF;
   config.sessionRiskPreferredScale = InpTesterSessionRiskPreferredScale;
   config.addOnMinProfitATR = InpTesterAddOnMinProfitATR;
   config.primaryRiskShare = InpTesterPrimaryRiskShare;
   config.addOnRequireProtected = InpTesterAddOnRequireProtected;
   config.addOnMaxSpreadATR = InpTesterAddOnMaxSpreadATR;
   config.addOnTargetATR = InpTesterAddOnTargetATR;
   config.agedExitMinutes = InpTesterAgedExitMinutes;
   config.agedExitMinAdverseATR = InpTesterAgedExitMinAdverseATR;
   config.agedExitRequireEma200 = InpTesterAgedExitRequireEma200;
   config.dailyLossPercent = InpDailyLossPercent;
   config.dailySoftLossPercent = InpTesterDailySoftLossPercent;
   config.dailySoftRiskMultiplier = InpTesterDailySoftRiskMultiplier;
   config.dailySoftRiskMask = InpTesterDailySoftRiskMask;
   config.trailingStartATR = InpTrailingStartATR;
   config.trailingDistanceATR = InpTrailingDistanceATR;
   config.sweepTrailingStartATR = InpTesterSweepTrailingStartATR;
   config.sweepTrailingDistanceATR = InpTesterSweepTrailingDistanceATR;
   config.sweepBuyTrailingStartATR = InpTesterSweepBuyTrailingStartATR;
   config.sweepBuyTrailingDistanceATR = InpTesterSweepBuyTrailingDistanceATR;
   config.sweepBuySecondTrailingStartATR = InpTesterSweepBuySecondTrailingStartATR;
   config.sweepBuySecondTrailingDistanceATR = InpTesterSweepBuySecondTrailingDistanceATR;
   config.sweepBuySecondTrailingHoursMask = InpTesterSweepBuySecondTrailingHoursMask;
   config.sweepBuySoftTrailingStartATR = InpTesterSweepBuySoftTrailingStartATR;
   config.sweepBuySoftTrailingDistanceATR = InpTesterSweepBuySoftTrailingDistanceATR;
   config.independentEntryATRWeight = InpTesterIndependentEntryATRWeight;
   config.independentEntryATRMask = InpTesterIndependentEntryATRMask;
   config.independentATRCapOnly = InpTesterIndependentATRCapOnly;
   config.sweepSellTrailingStartATR = InpTesterSweepSellTrailingStartATR;
   config.sweepSellTrailingDistanceATR = InpTesterSweepSellTrailingDistanceATR;
   config.trailingStepATR = InpTrailingStepATR;
   config.breakEvenStartATR = InpTesterBreakEvenStartATR;
   config.e03E06BreakEvenStartATR = InpTesterE03E06BreakEvenStartATR;
   config.e06BreakEvenStartATR = InpTesterE06BreakEvenStartATR;
   config.verbose = InpTesterVerbose || demoReady;
   config.roundTripCostPerLot = InpTesterEstimatedRoundTripCostPerLot;
   return execution.Configure(_Symbol, config, StrategyVersion);
}

bool OfficialLatePreset()
{
   if(InpSymbol != "US500m") { Print("Official Late preset mismatch InpSymbol"); return false; }
   if(InpSetupMask != 1023) { Print("Official Late preset mismatch InpSetupMask"); return false; }
   if(InpLogNoSignal != false) { Print("Official Late preset mismatch InpLogNoSignal"); return false; }
   if(InpTesterAllowE07 != true) { Print("Official Late preset mismatch InpTesterAllowE07"); return false; }
   if(InpMagic != 5023200) { Print("Official Late preset mismatch InpMagic"); return false; }
   if(InpDeviationPoints != 10) { Print("Official Late preset mismatch InpDeviationPoints"); return false; }
   if(InpRiskPercent != 0.25) { Print("Official Late preset mismatch InpRiskPercent"); return false; }
   if(InpDailyLossPercent != 1.0) { Print("Official Late preset mismatch InpDailyLossPercent"); return false; }
   if(InpStopATR != 14) { Print("Official Late preset mismatch InpStopATR"); return false; }
   if(InpTargetATR != 5.5) { Print("Official Late preset mismatch InpTargetATR"); return false; }
   if(InpMaxSpreadATR != 0.358) { Print("Official Late preset mismatch InpMaxSpreadATR"); return false; }
   if(InpTrailingStartATR != 1.25) { Print("Official Late preset mismatch InpTrailingStartATR"); return false; }
   if(InpTrailingDistanceATR != 0.90) { Print("Official Late preset mismatch InpTrailingDistanceATR"); return false; }
   if(InpTrailingStepATR != 0.30) { Print("Official Late preset mismatch InpTrailingStepATR"); return false; }
   if(InpTesterLogPositions != true) { Print("Official Late preset mismatch InpTesterLogPositions"); return false; }
   if(InpTesterTrendFilter != 0) { Print("Official Late preset mismatch InpTesterTrendFilter"); return false; }
   if(InpTesterRequireE07Retest != true) { Print("Official Late preset mismatch InpTesterRequireE07Retest"); return false; }
   if(InpTesterEntrySide != 0) { Print("Official Late preset mismatch InpTesterEntrySide"); return false; }
   if(InpTesterExclusiveSetup != false) { Print("Official Late preset mismatch InpTesterExclusiveSetup"); return false; }
   if(InpTesterEmaExitBandATR != -1.0) { Print("Official Late preset mismatch InpTesterEmaExitBandATR"); return false; }
   if(InpTesterPb23MinGapATR != 0) { Print("Official Late preset mismatch InpTesterPb23MinGapATR"); return false; }
   if(InpTesterPb23MaxGapATR != 0) { Print("Official Late preset mismatch InpTesterPb23MaxGapATR"); return false; }
   if(InpTesterRegime != 0) { Print("Official Late preset mismatch InpTesterRegime"); return false; }
   if(InpTesterE07RetestWindow != 5) { Print("Official Late preset mismatch InpTesterE07RetestWindow"); return false; }
   if(InpTesterE07MinRoomATR != 1.50) { Print("Official Late preset mismatch InpTesterE07MinRoomATR"); return false; }
   if(InpTesterE07TargetEma200 != true) { Print("Official Late preset mismatch InpTesterE07TargetEma200"); return false; }
   if(InpTesterLogResearch != false) { Print("Official Late preset mismatch InpTesterLogResearch"); return false; }
   if(InpTesterVerbose != false) { Print("Official Late preset mismatch InpTesterVerbose"); return false; }
   if(InpTesterPb23ConfirmBars != 0) { Print("Official Late preset mismatch InpTesterPb23ConfirmBars"); return false; }
   if(InpTesterPb23MaxPenetrationATR != -1) { Print("Official Late preset mismatch InpTesterPb23MaxPenetrationATR"); return false; }
   if(InpTesterTimeStopBars != 0) { Print("Official Late preset mismatch InpTesterTimeStopBars"); return false; }
   if(InpTesterE07NetRewardRisk != 1.50) { Print("Official Late preset mismatch InpTesterE07NetRewardRisk"); return false; }
   if(InpTesterEstimatedRoundTripCostPerLot != 0.0) { Print("Official Late preset mismatch InpTesterEstimatedRoundTripCostPerLot"); return false; }
   if(InpTesterPb23QuoteCapATR != -1) { Print("Official Late preset mismatch InpTesterPb23QuoteCapATR"); return false; }
   if(InpTesterPb23RetestBars != 0) { Print("Official Late preset mismatch InpTesterPb23RetestBars"); return false; }
   if(InpTesterPb23StructureStop != false) { Print("Official Late preset mismatch InpTesterPb23StructureStop"); return false; }
   if(InpTesterPb23FailExitBars != 0) { Print("Official Late preset mismatch InpTesterPb23FailExitBars"); return false; }
   if(InpTesterPb23FailExitBandATR != 0.10) { Print("Official Late preset mismatch InpTesterPb23FailExitBandATR"); return false; }
   if(InpTesterPb23MinConfirmBars != 1) { Print("Official Late preset mismatch InpTesterPb23MinConfirmBars"); return false; }
   if(InpTesterPb23SwingRoomATR != 0) { Print("Official Late preset mismatch InpTesterPb23SwingRoomATR"); return false; }
   if(InpTesterTrailUseEntryATR != false) { Print("Official Late preset mismatch InpTesterTrailUseEntryATR"); return false; }
   if(InpTesterBreakEvenStartATR != 0) { Print("Official Late preset mismatch InpTesterBreakEvenStartATR"); return false; }
   if(InpTesterPb23AnchorStopATR != -1) { Print("Official Late preset mismatch InpTesterPb23AnchorStopATR"); return false; }
   if(InpTesterPb23DirectMinSpread != 0) { Print("Official Late preset mismatch InpTesterPb23DirectMinSpread"); return false; }
   if(InpTesterPb23DirectWickATR != 0.25) { Print("Official Late preset mismatch InpTesterPb23DirectWickATR"); return false; }
   if(InpTesterEntryContext != 5) { Print("Official Late preset mismatch InpTesterEntryContext"); return false; }
   if(InpTesterSweepLookback != 5) { Print("Official Late preset mismatch InpTesterSweepLookback"); return false; }
   if(InpTesterCooldownBars != 0) { Print("Official Late preset mismatch InpTesterCooldownBars"); return false; }
   if(InpTesterLimitEntryATR != 0) { Print("Official Late preset mismatch InpTesterLimitEntryATR"); return false; }
   if(InpTesterLimitExpiryMinutes != 2) { Print("Official Late preset mismatch InpTesterLimitExpiryMinutes"); return false; }
   if(InpTesterRangeMinDistanceATR != 0.75) { Print("Official Late preset mismatch InpTesterRangeMinDistanceATR"); return false; }
   if(InpTesterSweepSpreadSwitch != 0.50) { Print("Official Late preset mismatch InpTesterSweepSpreadSwitch"); return false; }
   if(InpTesterSweepStopATR != 3.30) { Print("Official Late preset mismatch InpTesterSweepStopATR"); return false; }
   if(InpTesterSweepTargetATR != 6) { Print("Official Late preset mismatch InpTesterSweepTargetATR"); return false; }
   if(InpTesterSweepMaxSpreadATR != 0.31) { Print("Official Late preset mismatch InpTesterSweepMaxSpreadATR"); return false; }
   if(InpTesterLowSpreadFallbackMask != 29) { Print("Official Late preset mismatch InpTesterLowSpreadFallbackMask"); return false; }
   if(InpTesterMaxPositions != 10) { Print("Official Late preset mismatch InpTesterMaxPositions"); return false; }
   if(InpTesterAddOnMinProfitATR != 0) { Print("Official Late preset mismatch InpTesterAddOnMinProfitATR"); return false; }
   if(InpTesterPrimaryRiskShare != 0.80) { Print("Official Late preset mismatch InpTesterPrimaryRiskShare"); return false; }
   if(InpTesterAddOnSetupMask != 2047) { Print("Official Late preset mismatch InpTesterAddOnSetupMask"); return false; }
   if(InpTesterAddOnSide != 0) { Print("Official Late preset mismatch InpTesterAddOnSide"); return false; }
   if(InpTesterAddOnTrend != 0) { Print("Official Late preset mismatch InpTesterAddOnTrend"); return false; }
   if(InpTesterAddOnRequireProtected != true) { Print("Official Late preset mismatch InpTesterAddOnRequireProtected"); return false; }
   if(InpTesterAddOnMaxSpreadATR != 0) { Print("Official Late preset mismatch InpTesterAddOnMaxSpreadATR"); return false; }
   if(InpTesterAddOnTargetATR != 0) { Print("Official Late preset mismatch InpTesterAddOnTargetATR"); return false; }
   if(InpTesterAgedExitMinutes != 0) { Print("Official Late preset mismatch InpTesterAgedExitMinutes"); return false; }
   if(InpTesterAgedExitMinAdverseATR != -1) { Print("Official Late preset mismatch InpTesterAgedExitMinAdverseATR"); return false; }
   if(InpTesterAgedExitRequireEma200 != false) { Print("Official Late preset mismatch InpTesterAgedExitRequireEma200"); return false; }
   if(InpTesterStandardPrimaryRiskScale != 0.75) { Print("Official Late preset mismatch InpTesterStandardPrimaryRiskScale"); return false; }
   if(InpTesterSweepSellPrimaryRiskScale != 1) { Print("Official Late preset mismatch InpTesterSweepSellPrimaryRiskScale"); return false; }
   if(InpTesterSweepTrailingStartATR != 1.60) { Print("Official Late preset mismatch InpTesterSweepTrailingStartATR"); return false; }
   if(InpTesterSweepTrailingDistanceATR != 1.25) { Print("Official Late preset mismatch InpTesterSweepTrailingDistanceATR"); return false; }
   if(InpTesterTrailingATRPeriod != 12) { Print("Official Late preset mismatch InpTesterTrailingATRPeriod"); return false; }
   if(InpTesterEntryWaitSeconds != 0) { Print("Official Late preset mismatch InpTesterEntryWaitSeconds"); return false; }
   if(InpTesterSpreadWaitSeconds != 0) { Print("Official Late preset mismatch InpTesterSpreadWaitSeconds"); return false; }
   if(InpTesterPrimaryReducedSizeMask != 34) { Print("Official Late preset mismatch InpTesterPrimaryReducedSizeMask"); return false; }
   if(InpTesterPrimaryReducedSizeSide != 2) { Print("Official Late preset mismatch InpTesterPrimaryReducedSizeSide"); return false; }
   if(InpTesterPrimaryReducedSizeMultiplier != 0.55) { Print("Official Late preset mismatch InpTesterPrimaryReducedSizeMultiplier"); return false; }
   if(InpTesterPrimarySecondReducedSizeMask != 1) { Print("Official Late preset mismatch InpTesterPrimarySecondReducedSizeMask"); return false; }
   if(InpTesterPrimarySecondReducedSizeSide != 1) { Print("Official Late preset mismatch InpTesterPrimarySecondReducedSizeSide"); return false; }
   if(InpTesterPrimarySecondReducedSizeMultiplier != 0.78) { Print("Official Late preset mismatch InpTesterPrimarySecondReducedSizeMultiplier"); return false; }
   if(InpTesterPrimarySecondReducedSizeExactMask != true) { Print("Official Late preset mismatch InpTesterPrimarySecondReducedSizeExactMask"); return false; }
   if(InpTesterPrimaryRiskHoursMask != 3855) { Print("Official Late preset mismatch InpTesterPrimaryRiskHoursMask"); return false; }
   if(InpTesterPrimaryRiskHoursSide != 2) { Print("Official Late preset mismatch InpTesterPrimaryRiskHoursSide"); return false; }
   if(InpTesterPrimaryRiskHoursMultiplier != 0.85) { Print("Official Late preset mismatch InpTesterPrimaryRiskHoursMultiplier"); return false; }
   if(InpTesterIndependentPositions != true) { Print("Official Late preset mismatch InpTesterIndependentPositions"); return false; }
   if(InpTesterIndependentRiskShare != 0.80) { Print("Official Late preset mismatch InpTesterIndependentRiskShare"); return false; }
   if(InpTesterPb23BuyStopATR != 0) { Print("Official Late preset mismatch InpTesterPb23BuyStopATR"); return false; }
   if(InpTesterPb23BuyTargetATR != 0) { Print("Official Late preset mismatch InpTesterPb23BuyTargetATR"); return false; }
   if(InpTesterPb200SellStopATR != 0) { Print("Official Late preset mismatch InpTesterPb200SellStopATR"); return false; }
   if(InpTesterE04StopATR != 0) { Print("Official Late preset mismatch InpTesterE04StopATR"); return false; }
   if(InpTesterE05StopATR != 0) { Print("Official Late preset mismatch InpTesterE05StopATR"); return false; }
   if(InpTesterIndependentMaxPerSetup != 0) { Print("Official Late preset mismatch InpTesterIndependentMaxPerSetup"); return false; }
   if(InpTesterPb200BuyStopATR != 0) { Print("Official Late preset mismatch InpTesterPb200BuyStopATR"); return false; }
   if(InpTesterPb23BuyHoursMask != 1792) { Print("Official Late preset mismatch InpTesterPb23BuyHoursMask"); return false; }
   if(InpTesterPb200SellHoursMask != 12) { Print("Official Late preset mismatch InpTesterPb200SellHoursMask"); return false; }
   if(InpTesterE05HoursMask != 255) { Print("Official Late preset mismatch InpTesterE05HoursMask"); return false; }
   if(InpTesterBuyContextMask != 0) { Print("Official Late preset mismatch InpTesterBuyContextMask"); return false; }
   if(InpTesterSellContextMask != 0) { Print("Official Late preset mismatch InpTesterSellContextMask"); return false; }
   if(InpTesterE07StopATR != 1.50) { Print("Official Late preset mismatch InpTesterE07StopATR"); return false; }
   if(InpTesterPb200BuyHoursMask != 14684144) { Print("Official Late preset mismatch InpTesterPb200BuyHoursMask"); return false; }
   if(InpTesterE04HoursMask != 14627582) { Print("Official Late preset mismatch InpTesterE04HoursMask"); return false; }
   if(InpTesterAvoidE04E05Overlap != true) { Print("Official Late preset mismatch InpTesterAvoidE04E05Overlap"); return false; }
   if(InpTesterSweepBuyHoursMask != 3504) { Print("Official Late preset mismatch InpTesterSweepBuyHoursMask"); return false; }
   if(InpTesterSweepSellHoursMask != 6332640) { Print("Official Late preset mismatch InpTesterSweepSellHoursMask"); return false; }
   if(InpTesterIndependentLogPaths != false) { Print("Official Late preset mismatch InpTesterIndependentLogPaths"); return false; }
   if(InpTesterIndependentExitMinutes != 2) { Print("Official Late preset mismatch InpTesterIndependentExitMinutes"); return false; }
   if(InpTesterIndependentExitSetup != 1) { Print("Official Late preset mismatch InpTesterIndependentExitSetup"); return false; }
   if(InpTesterIndependentExitSide != 2) { Print("Official Late preset mismatch InpTesterIndependentExitSide"); return false; }
   if(InpTesterIndependentExitMaxMfeR != 0.085) { Print("Official Late preset mismatch InpTesterIndependentExitMaxMfeR"); return false; }
   if(InpTesterIndependentExitMinAdverseR != 0.07) { Print("Official Late preset mismatch InpTesterIndependentExitMinAdverseR"); return false; }
   if(InpTesterIndependentExitEmaBandATR != -1) { Print("Official Late preset mismatch InpTesterIndependentExitEmaBandATR"); return false; }
   if(InpTesterSweepBuyPrimaryRiskScale != 0.85) { Print("Official Late preset mismatch InpTesterSweepBuyPrimaryRiskScale"); return false; }
   if(InpTesterSweepMinBodyATR != 0) { Print("Official Late preset mismatch InpTesterSweepMinBodyATR"); return false; }
   if(InpTesterPb23SellOverlapRiskScale != 0.75) { Print("Official Late preset mismatch InpTesterPb23SellOverlapRiskScale"); return false; }
   if(InpTesterPb23SellRejectionATR != 0) { Print("Official Late preset mismatch InpTesterPb23SellRejectionATR"); return false; }
   if(InpTesterLowSpreadE01SellOnly != true) { Print("Official Late preset mismatch InpTesterLowSpreadE01SellOnly"); return false; }
   if(InpTesterLaneRiskLookback != 20) { Print("Official Late preset mismatch InpTesterLaneRiskLookback"); return false; }
   if(InpTesterLaneRiskMask != 4) { Print("Official Late preset mismatch InpTesterLaneRiskMask"); return false; }
   if(InpTesterLaneRiskMinimumPF != 1.00) { Print("Official Late preset mismatch InpTesterLaneRiskMinimumPF"); return false; }
   if(InpTesterLaneRiskMultiplier != 0.75) { Print("Official Late preset mismatch InpTesterLaneRiskMultiplier"); return false; }
   if(InpTesterE01BuyRiskScale != 0.70) { Print("Official Late preset mismatch InpTesterE01BuyRiskScale"); return false; }
   if(InpTesterE01SellRiskScale != 0.90) { Print("Official Late preset mismatch InpTesterE01SellRiskScale"); return false; }
   if(InpTesterSweepBuyTargetATR != 0) { Print("Official Late preset mismatch InpTesterSweepBuyTargetATR"); return false; }
   if(InpTesterSweepSellTargetATR != 5.00) { Print("Official Late preset mismatch InpTesterSweepSellTargetATR"); return false; }
   if(InpTesterLaneRiskSide != 2) { Print("Official Late preset mismatch InpTesterLaneRiskSide"); return false; }
   if(InpTesterSweepBuyTrailingStartATR != 1.35) { Print("Official Late preset mismatch InpTesterSweepBuyTrailingStartATR"); return false; }
   if(InpTesterSweepBuyTrailingDistanceATR != 0.70) { Print("Official Late preset mismatch InpTesterSweepBuyTrailingDistanceATR"); return false; }
   if(InpTesterSweepSellTrailingStartATR != 1.90) { Print("Official Late preset mismatch InpTesterSweepSellTrailingStartATR"); return false; }
   if(InpTesterSweepSellTrailingDistanceATR != 1.25) { Print("Official Late preset mismatch InpTesterSweepSellTrailingDistanceATR"); return false; }
   if(InpTesterE01BuyRiskHoursMask != 16711695) { Print("Official Late preset mismatch InpTesterE01BuyRiskHoursMask"); return false; }
   if(InpTesterE01SellRiskHoursMask != 16097615) { Print("Official Late preset mismatch InpTesterE01SellRiskHoursMask"); return false; }
   if(InpTesterE01RiskHoursScale != 0.80) { Print("Official Late preset mismatch InpTesterE01RiskHoursScale"); return false; }
   if(InpTesterDailySoftLossPercent != 0.15) { Print("Official Late preset mismatch InpTesterDailySoftLossPercent"); return false; }
   if(InpTesterDailySoftRiskMultiplier != 0.65) { Print("Official Late preset mismatch InpTesterDailySoftRiskMultiplier"); return false; }
   if(InpTesterDailySoftRiskMask != 512) { Print("Official Late preset mismatch InpTesterDailySoftRiskMask"); return false; }
   if(InpTesterE01SellMinBreakATR != 0) { Print("Official Late preset mismatch InpTesterE01SellMinBreakATR"); return false; }
   if(InpTesterE01SellWeakRiskScale != 0.70) { Print("Official Late preset mismatch InpTesterE01SellWeakRiskScale"); return false; }
   if(InpTesterE01SellMinBodyATR != 0.15) { Print("Official Late preset mismatch InpTesterE01SellMinBodyATR"); return false; }
   if(InpTesterE01BuyWeakRiskScale != 0.75) { Print("Official Late preset mismatch InpTesterE01BuyWeakRiskScale"); return false; }
   if(InpTesterE01BuyMinBodyATR != 0.20) { Print("Official Late preset mismatch InpTesterE01BuyMinBodyATR"); return false; }
   if(InpTesterPb23SellStopATR != 0) { Print("Official Late preset mismatch InpTesterPb23SellStopATR"); return false; }
   if(InpTesterPb23SellHoursRiskScale != 0.10) { Print("Official Late preset mismatch InpTesterPb23SellHoursRiskScale"); return false; }
   if(InpTesterPb23SellSizingStopATR != 0) { Print("Official Late preset mismatch InpTesterPb23SellSizingStopATR"); return false; }
   if(InpTesterPb23SellTargetATR != 0) { Print("Official Late preset mismatch InpTesterPb23SellTargetATR"); return false; }
   if(InpTesterPb23SellRiskHoursMask != 16371537) { Print("Official Late preset mismatch InpTesterPb23SellRiskHoursMask"); return false; }
   if(InpTesterSweepBuySoftTrailingDistanceATR != 0.70) { Print("Official Late preset mismatch InpTesterSweepBuySoftTrailingDistanceATR"); return false; }
   if(InpTesterSweepBuySoftTrailingStartATR != 1.35) { Print("Official Late preset mismatch InpTesterSweepBuySoftTrailingStartATR"); return false; }
   if(InpTesterE01BuyHoursPreferredScale != 0.45) { Print("Official Late preset mismatch InpTesterE01BuyHoursPreferredScale"); return false; }
   if(InpTesterE01SellHoursPreferredScale != 0.10) { Print("Official Late preset mismatch InpTesterE01SellHoursPreferredScale"); return false; }
   if(InpTesterIndependentEntryATRMask != 512) { Print("Official Late preset mismatch InpTesterIndependentEntryATRMask"); return false; }
   if(InpTesterIndependentATRCapOnly != true) { Print("Official Late preset mismatch InpTesterIndependentATRCapOnly"); return false; }
   if(InpTesterIndependentEntryATRWeight != 0) { Print("Official Late preset mismatch InpTesterIndependentEntryATRWeight"); return false; }
   if(InpTesterWeakSellMaxSpreadATR != 0) { Print("Official Late preset mismatch InpTesterWeakSellMaxSpreadATR"); return false; }
   if(InpTesterE01SellStopATR != 12) { Print("Official Late preset mismatch InpTesterE01SellStopATR"); return false; }
   if(InpTesterWeakSellMinRejectionATR != 0) { Print("Official Late preset mismatch InpTesterWeakSellMinRejectionATR"); return false; }
   if(InpTesterE04BuyTargetATR != 8) { Print("Official Late preset mismatch InpTesterE04BuyTargetATR"); return false; }
   if(InpTesterWeakSellPreferredScale != 1) { Print("Official Late preset mismatch InpTesterWeakSellPreferredScale"); return false; }
   if(InpTesterWeakSellSizingMask != 0) { Print("Official Late preset mismatch InpTesterWeakSellSizingMask"); return false; }
   if(InpTesterCombinedSellPreferredScale != 0.70) { Print("Official Late preset mismatch InpTesterCombinedSellPreferredScale"); return false; }
   if(InpTesterE02BuyTargetATR != 0) { Print("Official Late preset mismatch InpTesterE02BuyTargetATR"); return false; }
   if(InpTesterE01SellTargetATR != 0) { Print("Official Late preset mismatch InpTesterE01SellTargetATR"); return false; }
   if(InpTesterWeakSellMinDriftATR != 0) { Print("Official Late preset mismatch InpTesterWeakSellMinDriftATR"); return false; }
   if(InpTesterE01SellSizingStopATR != 14) { Print("Official Late preset mismatch InpTesterE01SellSizingStopATR"); return false; }
   if(InpTesterE02BuyHoursMask != 65535) { Print("Official Late preset mismatch InpTesterE02BuyHoursMask"); return false; }
   if(InpTesterE04BuyHoursMask != 15794160) { Print("Official Late preset mismatch InpTesterE04BuyHoursMask"); return false; }
   if(InpTesterCombinedSellHoursMask != 16776960) { Print("Official Late preset mismatch InpTesterCombinedSellHoursMask"); return false; }
   if(InpTesterE01BuyHoursMask != 5831672) { Print("Official Late preset mismatch InpTesterE01BuyHoursMask"); return false; }
   if(InpTesterE01SellHoursMask != 16775280) { Print("Official Late preset mismatch InpTesterE01SellHoursMask"); return false; }
   if(InpTesterCombinedPb200SellHoursMask != 15794175) { Print("Official Late preset mismatch InpTesterCombinedPb200SellHoursMask"); return false; }
   if(InpTesterSweepBuyStopATR != 0.80) { Print("Official Late preset mismatch InpTesterSweepBuyStopATR"); return false; }
   if(InpTesterSweepBuyStallEmaBandATR != -1) { Print("Official Late preset mismatch InpTesterSweepBuyStallEmaBandATR"); return false; }
   if(InpTesterSweepBuyStallMaxMfeR != 0.27) { Print("Official Late preset mismatch InpTesterSweepBuyStallMaxMfeR"); return false; }
   if(InpTesterSweepBuyStopHoursMask != 3) { Print("Official Late preset mismatch InpTesterSweepBuyStopHoursMask"); return false; }
   if(InpTesterSweepBuyStallMinutes != 0) { Print("Official Late preset mismatch InpTesterSweepBuyStallMinutes"); return false; }
   if(InpTesterSweepBuyStallMinAdverseR != 0.12) { Print("Official Late preset mismatch InpTesterSweepBuyStallMinAdverseR"); return false; }
   if(InpTesterSweepBuyCooldownMinutes != 5) { Print("Official Late preset mismatch InpTesterSweepBuyCooldownMinutes"); return false; }
   if(InpTesterSweepBuyMaxBelowEma23ATR != 1.70) { Print("Official Late preset mismatch InpTesterSweepBuyMaxBelowEma23ATR"); return false; }
   if(InpTesterSweepBuyMaxBelowEma23HoursMask != 1) { Print("Official Late preset mismatch InpTesterSweepBuyMaxBelowEma23HoursMask"); return false; }
   if(InpTesterPb23SellStopHoursMask != 0) { Print("Official Late preset mismatch InpTesterPb23SellStopHoursMask"); return false; }
   if(InpTesterIndependentExitHoursMask != 2115169) { Print("Official Late preset mismatch InpTesterIndependentExitHoursMask"); return false; }
   if(InpTesterE01SellStallMinAdverseR != 0.05) { Print("Official Late preset mismatch InpTesterE01SellStallMinAdverseR"); return false; }
   if(InpTesterSweepBuySecondStopATR != 0) { Print("Official Late preset mismatch InpTesterSweepBuySecondStopATR"); return false; }
   if(InpTesterE01SellStallMaxMfeR != 0.055) { Print("Official Late preset mismatch InpTesterE01SellStallMaxMfeR"); return false; }
   if(InpTesterE01SellStallHoursMask != 10485856) { Print("Official Late preset mismatch InpTesterE01SellStallHoursMask"); return false; }
   if(InpTesterSweepBuyStallHoursMask != 0) { Print("Official Late preset mismatch InpTesterSweepBuyStallHoursMask"); return false; }
   if(InpTesterSweepBuySecondStopHoursMask != 0) { Print("Official Late preset mismatch InpTesterSweepBuySecondStopHoursMask"); return false; }
   if(InpTesterE01SellStallMinutes != 3) { Print("Official Late preset mismatch InpTesterE01SellStallMinutes"); return false; }
   if(InpTesterSweepBuySecondTrailingDistanceATR != 1.25) { Print("Official Late preset mismatch InpTesterSweepBuySecondTrailingDistanceATR"); return false; }
   if(InpTesterSweepBuySecondTrailingHoursMask != 4094) { Print("Official Late preset mismatch InpTesterSweepBuySecondTrailingHoursMask"); return false; }
   if(InpTesterSweepBuySecondTrailingStartATR != 1.70) { Print("Official Late preset mismatch InpTesterSweepBuySecondTrailingStartATR"); return false; }
   if(InpTesterIndependentEmaFailureBandATR != 0.25) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureBandATR"); return false; }
   if(InpTesterIndependentEmaFailureAdverseATR != 0.65) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureAdverseATR"); return false; }
   if(InpTesterIndependentEmaFailureSide != 0) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureSide"); return false; }
   if(InpTesterIndependentEmaFailureMask != 16) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureMask"); return false; }
   if(InpTesterSweepSellMaxAboveEma23ATR != -1.0) { Print("Official Late preset mismatch InpTesterSweepSellMaxAboveEma23ATR"); return false; }
   if(InpTesterSweepSellStopATR != 0.0) { Print("Official Late preset mismatch InpTesterSweepSellStopATR"); return false; }
   if(InpTesterSweepWideFallbackMaxATR != 0.00) { Print("Official Late preset mismatch InpTesterSweepWideFallbackMaxATR"); return false; }
   if(InpTesterWeakTrendPreferredScale != 1.00) { Print("Official Late preset mismatch InpTesterWeakTrendPreferredScale"); return false; }
   if(InpTesterWeakTrendSizingMask != 0) { Print("Official Late preset mismatch InpTesterWeakTrendSizingMask"); return false; }
   if(InpTesterWeakTrendMode != 1) { Print("Official Late preset mismatch InpTesterWeakTrendMode"); return false; }
   if(InpTesterWeakTrendSide != 2) { Print("Official Late preset mismatch InpTesterWeakTrendSide"); return false; }
   if(InpTesterSessionRiskMask != 5) { Print("Official Late preset mismatch InpTesterSessionRiskMask"); return false; }
   if(InpTesterSessionRiskSide != 2) { Print("Official Late preset mismatch InpTesterSessionRiskSide"); return false; }
   if(InpTesterSessionRiskMinimumPF != 1.05) { Print("Official Late preset mismatch InpTesterSessionRiskMinimumPF"); return false; }
   if(InpTesterSessionRiskPreferredScale != 0.55) { Print("Official Late preset mismatch InpTesterSessionRiskPreferredScale"); return false; }
   if(InpTesterSessionRiskLookback != 8) { Print("Official Late preset mismatch InpTesterSessionRiskLookback"); return false; }
   if(InpTesterLowSpreadE02SellOnly != true) { Print("Official Late preset mismatch InpTesterLowSpreadE02SellOnly"); return false; }
   if(InpTesterSecondaryLanePreferredMask != 0) { Print("Official Late preset mismatch InpTesterSecondaryLanePreferredMask"); return false; }
   if(InpTesterSweepSellWickStopBufferATR != -1.0) { Print("Official Late preset mismatch InpTesterSweepSellWickStopBufferATR"); return false; }
   if(InpTesterSweepSellMinRejectionFraction != 0.00) { Print("Official Late preset mismatch InpTesterSweepSellMinRejectionFraction"); return false; }
   if(InpTesterSecondaryLanePreferredScale != 1.00) { Print("Official Late preset mismatch InpTesterSecondaryLanePreferredScale"); return false; }
   if(InpTesterSweepSellWickStopMinATR != 0.75) { Print("Official Late preset mismatch InpTesterSweepSellWickStopMinATR"); return false; }
   if(InpTesterLowSpreadFallbackOnSweepHours != true) { Print("Official Late preset mismatch InpTesterLowSpreadFallbackOnSweepHours"); return false; }
   if(InpTesterE02SellCorridorBodyATR != 0.00) { Print("Official Late preset mismatch InpTesterE02SellCorridorBodyATR"); return false; }
   if(InpTesterSecondaryMaxPerSetup != 0) { Print("Official Late preset mismatch InpTesterSecondaryMaxPerSetup"); return false; }
   if(InpTesterIndependentEmaFailureUseEma200 != true) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureUseEma200"); return false; }
   if(InpTesterPriorityRiskReserve != 0.00) { Print("Official Late preset mismatch InpTesterPriorityRiskReserve"); return false; }
   if(InpTesterSecondaryPositionMask != 0) { Print("Official Late preset mismatch InpTesterSecondaryPositionMask"); return false; }
   if(InpTesterPriorityRiskMask != 776) { Print("Official Late preset mismatch InpTesterPriorityRiskMask"); return false; }
   if(InpTesterE02SellTargetATR != 0.00) { Print("Official Late preset mismatch InpTesterE02SellTargetATR"); return false; }
   if(InpTesterPb23SellHoursMask != 405644) { Print("Official Late preset mismatch InpTesterPb23SellHoursMask"); return false; }
   if(InpTesterE02SellHoursMask != 16772927) { Print("Official Late preset mismatch InpTesterE02SellHoursMask"); return false; }
   if(InpTesterSetupHourPreferredScale != 0.00) { Print("Official Late preset mismatch InpTesterSetupHourPreferredScale"); return false; }
   if(InpTesterE06StopATR != 0) { Print("Official Late preset mismatch InpTesterE06StopATR"); return false; }
   if(InpTesterE03MinBreakATR != 0.50) { Print("Official Late preset mismatch InpTesterE03MinBreakATR"); return false; }
   if(InpTesterE03StopATR != 2.00) { Print("Official Late preset mismatch InpTesterE03StopATR"); return false; }
   if(InpTesterE06MinCloseATR != 0) { Print("Official Late preset mismatch InpTesterE06MinCloseATR"); return false; }
   if(InpTesterIndependentEmaFailureCloses != 1) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureCloses"); return false; }
   if(InpTesterE06MinEmaGapATR != 0) { Print("Official Late preset mismatch InpTesterE06MinEmaGapATR"); return false; }
   if(InpTesterIndependentEmaFailureContains != true) { Print("Official Late preset mismatch InpTesterIndependentEmaFailureContains"); return false; }
   if(InpTesterE03E06BreakEvenStartATR != 0.70) { Print("Official Late preset mismatch InpTesterE03E06BreakEvenStartATR"); return false; }
   if(InpTesterE03HoursMask != 16316423) { Print("Official Late preset mismatch InpTesterE03HoursMask"); return false; }
   if(InpTesterE06HoursMask != 1636352) { Print("Official Late preset mismatch InpTesterE06HoursMask"); return false; }
   if(InpTesterE03SellStopATR != 1.35) { Print("Official Late preset mismatch InpTesterE03SellStopATR"); return false; }
   if(InpTesterExcludedSetupHours != "4:-1:2080768/256:1:1507332/32:-1:1843328/4:1:578304/33:1:2069760/130:1:32768/36:1:747270/32:1:1052672/2:1:3840/8:-1:336144/512:-1:2105408/512:1:2464/36:-1:8192/33:-1:794624/38:1:16777215/6:1:540674") { Print("Official Late preset mismatch InpTesterExcludedSetupHours"); return false; }
   if(InpTesterExcludedSetupHours2 != "3:1:264192/1:-1:401408/8:1:63616/68:1:165/134:1:4096/1:1:768/3:-1:1056768/16:1:1048576/38:-1:1048576") { Print("Official Late preset mismatch InpTesterExcludedSetupHours2"); return false; }
   if(InpTesterExcludedSetupHours3 != "-") { Print("Official Late preset mismatch InpTesterExcludedSetupHours3"); return false; }
   if(InpTesterExcludedSetupHours4 != "-") { Print("Official Late preset mismatch InpTesterExcludedSetupHours4"); return false; }
   if(InpTesterExcludedSetupHours5 != "-") { Print("Official Late preset mismatch InpTesterExcludedSetupHours5"); return false; }
   if(InpRC2Rules != 89824259) { Print("Official Late preset mismatch InpRC2Rules"); return false; }
   if(InpRC7Rules != 7) { Print("Official Late preset mismatch InpRC7Rules"); return false; }
   if(InpRC8Rules != 3) { Print("Official Late preset mismatch InpRC8Rules"); return false; }
   if(InpRC9Rules != 7) { Print("Official Late preset mismatch InpRC9Rules"); return false; }
   if(InpRC10Rules != 33) { Print("Official Late preset mismatch InpRC10Rules"); return false; }
   if(InpRC11Rules != 3) { Print("Official Late preset mismatch InpRC11Rules"); return false; }
   if(InpRC12Rules != 15) { Print("Official Late preset mismatch InpRC12Rules"); return false; }
   if(InpRC13Rules != 15) { Print("Official Late preset mismatch InpRC13Rules"); return false; }
   if(InpRC14Rules != 8) { Print("Official Late preset mismatch InpRC14Rules"); return false; }
   return true;
}

int OnInit()
{
   if(MQLInfoInteger(MQL_TESTER) ? InpEnableDemo : (InpTradeInTester || AccountInfoInteger(ACCOUNT_TRADE_MODE)!=ACCOUNT_TRADE_MODE_DEMO))
      return INIT_FAILED;
   if((InpEnableDemo || InpTradeInTester) && !OfficialLatePreset()) return INIT_PARAMETERS_INCORRECT;
   if(InpRC2Rules>268435455 || InpRC7Rules>31 ||
      InpRC8Rules>31 || ((InpRC8Rules & RC8_BROAD)!=0 && (InpRC8Rules & RC8_SOFT)!=0) ||
      InpRC9Rules>31 || ((InpRC9Rules & RC9_WIDE)!=0 && (InpRC9Rules & RC9_SOFT)!=0) ||
      (InpRC10Rules!=33 && !RC10Valid(InpRC10Rules)) ||
      !RC11Valid(InpRC11Rules) || !RC12Valid(InpRC12Rules) || !RC13Valid(InpRC13Rules) ||
      !RC14Valid(InpRC14Rules) ||
      ((InpRC2Rules & RC5_WIDE)!=0 && (InpRC2Rules & RC5_FLEX)!=0) ||
      ((InpRC2Rules & RC4_LOCK)!=0 && (InpRC2Rules & RC4_LATELOCK)!=0))
      return INIT_FAILED;
   if(InpSymbol == "" || _Symbol != InpSymbol || _Period != PERIOD_M1 ||
      InpSetupMask == 0 || (InpSetupMask & SETUP_ALL) != InpSetupMask)
   {
      Print("SP500ema INIT_INVALID Attach to M1 on the exact InpSymbol and choose a nonzero setup mask (1â€“2047).");
      return INIT_PARAMETERS_INCORRECT;
   }

   const bool tester = (bool)MQLInfoInteger(MQL_TESTER);
   if(!tester && InpEnableDemo)
   {
      if(InpMagic != 5023200 || InpSetupMask != 1023 || !InpTesterIndependentPositions ||
         InpTesterMaxPositions != 10 || InpTesterLimitEntryATR != 0 ||
         InpRiskPercent > 0.25 || InpDailyLossPercent > 1.0 || !StartDemo())
      {
         Print("SP500ema DEMO rejected: check account, permissions, duplicate instance, protection or preset.");
         StopDemo();
         return INIT_FAILED;
      }
   }
   strategyEnabled = (tester && InpTradeInTester) || demoReady;
   if(strategyEnabled && !ConfigureSetupHourExclusions())
   {
      Print("SP500ema INIT_INVALID Excluded setup hours must use setup:side:hour-mask ranges separated by /.");
      return INIT_PARAMETERS_INCORRECT;
   }
   trackTesterPaths = strategyEnabled && (InpTesterLogResearch || InpTesterTimeStopBars > 0 ||
                                         InpTesterPb23FailExitBars > 0 || InpTesterTrailUseEntryATR);
   research.Configure(strategyEnabled && InpTesterLogResearch);
   if(strategyEnabled && !ConfigureExecution())
   {
      Print("SP500ema INIT_INVALID Tester execution settings or symbol properties.");
      return INIT_PARAMETERS_INCORRECT;
   }

   ema23Handle = iMA(_Symbol, PERIOD_M1, 23, 0, MODE_EMA, PRICE_CLOSE);
   ema200Handle = iMA(_Symbol, PERIOD_M1, 200, 0, MODE_EMA, PRICE_CLOSE);
   atrHandle = iATR(_Symbol, PERIOD_M1, SignalATRPeriod);
   trailingAtrHandle = strategyEnabled && InpTesterTrailingATRPeriod != SignalATRPeriod ?
                       iATR(_Symbol, PERIOD_M1, InpTesterTrailingATRPeriod) : atrHandle;
   if(ema23Handle == INVALID_HANDLE || ema200Handle == INVALID_HANDLE ||
      atrHandle == INVALID_HANDLE || trailingAtrHandle == INVALID_HANDLE)
   {
      PrintFormat("SP500ema INIT_INDICATOR_ERROR code=%d", GetLastError());
      return INIT_FAILED;
   }
   if(strategyEnabled && InpTesterEntryContext != PERIOD_CURRENT)
   {
      contextFastHandle = iMA(_Symbol, InpTesterEntryContext, 23, 0, MODE_EMA, PRICE_CLOSE);
      contextSlowHandle = iMA(_Symbol, InpTesterEntryContext, 200, 0, MODE_EMA, PRICE_CLOSE);
      if(contextFastHandle == INVALID_HANDLE || contextSlowHandle == INVALID_HANDLE)
      {
         PrintFormat("SP500ema INIT_CONTEXT_ERROR code=%d", GetLastError());
         return INIT_FAILED;
      }
   }
   PrintFormat("SP500ema INIT version=%s symbol=%s timeframe=M1 mode=%s setups=%s",
               StrategyVersion, _Symbol, demoReady ? "DEMO" : (strategyEnabled ? "TESTER" : "OBSERVE"), SetupNames(InpSetupMask));
   if(demoReady)
   {
      PrintFormat("SP500ema OFFICIAL RC14 Late verified rules=%u max=%d magic=%I64u risk=%.2f daily=%.2f server=%s DEMO_HEDGE",InpRC14Rules,InpTesterMaxPositions,InpMagic,InpRiskPercent,InpDailyLossPercent,InpDemoServer);
      processedBar=iTime(_Symbol,PERIOD_M1,0);
      OnTimer();
   }
   return INIT_SUCCEEDED;
}

void OnTimer()
{
   if(!demoReady) return;
   if(ExecutionAllowed() && demoReconcile)
   {
      demoHistoryReady=execution.ReconcileDemo(lastSweepBuyFill);
      demoReconcile=!demoHistoryReady;
   }
   DemoHealth();
}

void OnDeinit(const int reason)
{
   if(demoReady) PrintFormat("SP500ema DEMO stopping reason=%d",reason);
   StopDemo();
   if(ema23Handle != INVALID_HANDLE)
      IndicatorRelease(ema23Handle);
   if(ema200Handle != INVALID_HANDLE)
      IndicatorRelease(ema200Handle);
   if(atrHandle != INVALID_HANDLE)
      IndicatorRelease(atrHandle);
   if(trailingAtrHandle != INVALID_HANDLE && trailingAtrHandle != atrHandle)
      IndicatorRelease(trailingAtrHandle);
   if(contextFastHandle != INVALID_HANDLE)
      IndicatorRelease(contextFastHandle);
   if(contextSlowHandle != INVALID_HANDLE)
      IndicatorRelease(contextSlowHandle);
}

int ReadContextDirection(const datetime currentBar)
{
   const int currentShift = iBarShift(_Symbol, InpTesterEntryContext, currentBar, false);
   if(currentShift < 0)
      return 0;
   const int closedShift = currentShift + 1;
   const datetime contextBar = iTime(_Symbol, InpTesterEntryContext, closedShift);
   if(contextBar == 0 || contextBar + PeriodSeconds(InpTesterEntryContext) > currentBar)
      return 0;
   double fast[1], slow[1];
   if(CopyBuffer(contextFastHandle, 0, closedShift, 1, fast) != 1 || CopyBuffer(contextSlowHandle, 0, closedShift, 1, slow) != 1)
      return 0;
   return EmaDirection(fast[0], slow[0]);
}

bool LoadSignalBars(const datetime currentBar, SignalBar &bars[])
{
   if(BarsCalculated(ema23Handle) < 200 + SIGNAL_BAR_COUNT ||
      BarsCalculated(ema200Handle) < 200 + SIGNAL_BAR_COUNT ||
      BarsCalculated(atrHandle) < 200 + SIGNAL_BAR_COUNT)
      return false;

   MqlRates rates[SIGNAL_BAR_COUNT];
   double fast[SIGNAL_BAR_COUNT], slow[SIGNAL_BAR_COUNT], atr[SIGNAL_BAR_COUNT];
   if(CopyRates(_Symbol, PERIOD_M1, 1, SIGNAL_BAR_COUNT, rates) != SIGNAL_BAR_COUNT ||
      CopyBuffer(ema23Handle, 0, 1, SIGNAL_BAR_COUNT, fast) != SIGNAL_BAR_COUNT ||
      CopyBuffer(ema200Handle, 0, 1, SIGNAL_BAR_COUNT, slow) != SIGNAL_BAR_COUNT ||
      CopyBuffer(atrHandle, 0, 1, SIGNAL_BAR_COUNT, atr) != SIGNAL_BAR_COUNT ||
      currentBar != iTime(_Symbol, PERIOD_M1, 0))
      return false;

   // MT5 copies oldest first into physical storage, while the strategy uses B0 first.
   for(int i = 0; i < SIGNAL_BAR_COUNT; ++i)
   {
      const int index = SIGNAL_BAR_COUNT - 1 - i;
      bars[i].time = rates[index].time;
      bars[i].open = rates[index].open;
      bars[i].high = rates[index].high;
      bars[i].low = rates[index].low;
      bars[i].close = rates[index].close;
      bars[i].ema23 = fast[index];
      bars[i].ema200 = slow[index];
      bars[i].atr = atr[index];
   }
   return true;
}

bool ReadTesterRegime(const SignalBar &previous, RegimeContext &context)
{
   const int length = 30;
   MqlRates history[];
   double oldestEma[1];
   if(CopyRates(_Symbol, PERIOD_M1, 2, length + 1, history) != length + 1 ||
      CopyBuffer(ema200Handle, 0, length + 2, 1, oldestEma) != 1 ||
      history[length].time != previous.time || previous.time - history[0].time != length * 60 ||
      !ValidIndicator(oldestEma[0]))
      return false;

   context.emaDrift = previous.ema200 - oldestEma[0];
   context.netMove = previous.close - history[0].close;
   context.pathLength = 0.0;
   for(int i = 1; i <= length; ++i)
      context.pathLength += MathAbs(history[i].close - history[i - 1].close);
   return context.pathLength > 0.0;
}

string LogSignal(const uint matches, const string action, const SignalBar &confirm,
                 const datetime currentBar, const double referenceATR)
{
   const string id = StringFormat("SP500ema:%s:M1:%s:%I64d", _Symbol, action, (long)confirm.time);
   if(!strategyEnabled || InpTesterVerbose)
      PrintFormat("SP500ema SIGNAL schema=0.1 source=SP500ema id=%s symbol=%s timeframe=M1 action=%s setups=%s created_at=%I64d expires_at=%I64d close=%.*f ema23=%.*f ema200=%.*f atr=%.8f",
                  id, _Symbol, action, SetupNames(matches), (long)currentBar,
                  (long)(currentBar + SignalLifetimeSeconds), _Digits, confirm.close, _Digits, confirm.ema23,
                  _Digits, confirm.ema200, referenceATR);
   return id;
}

void SkipTesterEntries(const string buyId, const string sellId, const datetime currentBar, const string reason)
{
   research.Decision(buyId, 0, reason);
   research.Decision(sellId, 0, reason);
   if(InpTesterVerbose)
      PrintFormat("SP500ema ENTRY bar=%I64d reason=%s", (long)currentBar, reason);
}

void ArmPullback(PendingPullback &pending, const SignalBar &bar, const int side, const double atr, const string signalId)
{
   pending.bar = bar.time;
   pending.extreme = side > 0 ? bar.high : bar.low;
   pending.adverse = side > 0 ? bar.low : bar.high;
   pending.atr = atr;
   if(InpTesterLogResearch)
      PrintFormat("SP500ema PF_ARM id=%s anchor=%I64d", signalId, (long)bar.time);
}

datetime AdvancePullback(PendingPullback &pending, PullbackRetest &retest, const SignalBar &bar, const int side,
                         PullbackTrigger &ready)
{
   if(retest.breakout != 0)
      return ConfirmBreakoutRetest(retest, bar, side, InpTesterPb23RetestBars, ready) ? ready.anchor : 0;

   const datetime anchor = ConfirmPullback(pending, bar, side, InpTesterPb23ConfirmBars, InpTesterPb23MinConfirmBars);
   if(anchor == 0)
      return 0;
   ready.anchor = anchor;
   ready.level = pending.extreme;
   ready.adverse = pending.adverse;
   ready.atr = pending.atr;
   ready.anchorAdverse = pending.adverse;
   if(InpTesterPb23RetestBars == 0)
      return anchor;

   retest.breakout = bar.time;
   retest.trigger = ready;
   if(InpTesterLogResearch)
      PrintFormat("SP500ema PF_RETEST_ARM side=%d anchor=%I64d breakout=%I64d", side, (long)anchor, (long)bar.time);
   return 0;
}

SwingRoomStatus Pb23SwingRoom(const PullbackTrigger &trigger, const int side, const double price)
{
   if(InpTesterPb23SwingRoomATR == 0.0)
      return SWING_ROOM_CLEAR;
   const int anchorShift = iBarShift(_Symbol, PERIOD_M1, trigger.anchor, true);
   MqlRates rates[];
   if(anchorShift <= 0 || CopyRates(_Symbol, PERIOD_M1, anchorShift + 1, SwingRoomBars + 2, rates) != SwingRoomBars + 2 ||
      rates[SwingRoomBars + 1].time != trigger.anchor - 60)
      return SWING_HISTORY_INVALID;
   return CheckSwingRoom(rates, side, price, InpTesterPb23SwingRoomATR * trigger.atr);
}

bool MatchesEntrySide(const bool buy, const TesterEntrySide side)
{
   return buy ? side != ENTRY_SELL_ONLY : side != ENTRY_BUY_ONLY;
}

bool MatchesServerHours(const uint hoursMask, const datetime time)
{
   const int hour = (int)((long)time / 3600 % 24);
   return hoursMask == 0 || (hoursMask & ((uint)1 << hour)) != 0;
}

bool IsExcludedSetupHour(const uint setup, const int side, const datetime time)
{
   if(setup == 0)
      return false;
   for(int i = 0; i < ArraySize(setupHourExclusions); ++i)
   {
      const SetupHourExclusion rule = setupHourExclusions[i];
      if(rule.setup == setup && rule.side == side && MatchesServerHours(rule.hours, time))
         return true;
   }
   return false;
}

double SetupRiskMultiplier(const uint setups, const bool buy, const uint mask, const TesterEntrySide side,
                           const double multiplier, const bool exactMask = false)
{
   const bool setupMatches = exactMask ? setups == mask : (setups & mask) != 0;
   return mask != 0 && MatchesEntrySide(buy, side) && setupMatches ? multiplier : 1.0;
}

bool E02SellAfterCorridor(const SignalBar &bars[], const double minBodyATR)
{
   const SignalBar current = bars[0];
   const SignalBar corridor = bars[1];
   const SignalBar initial = bars[2];
   return current.time - corridor.time == 60 && corridor.time - initial.time == 60 &&
          initial.close > initial.ema23 && initial.close > initial.ema200 &&
          corridor.close < corridor.ema23 && corridor.close > corridor.ema200 && corridor.close < corridor.open &&
          current.close < current.ema200 && current.close < current.ema23 &&
          current.open - current.close >= minBodyATR * corridor.atr;
}

bool PassesE03Quality(const SignalBar &bars[], const int side)
{
   const double atr = bars[1].atr;
   const double extreme = side > 0 ? bars[1].high : bars[1].low;
   const double breakout = side * (bars[0].close - extreme);
   const double gap = side * (bars[0].ema23 - bars[0].ema200);
   const double slope = side * (bars[0].ema200 - bars[4].ema200);
   const double closeDistance = side * (bars[0].close - bars[0].ema200);
   return (InpTesterE03MinBreakATR == 0.0 || breakout >= InpTesterE03MinBreakATR * atr) &&
          (InpTesterE03MinEmaGapATR == 0.0 || gap >= InpTesterE03MinEmaGapATR * atr) &&
          (InpTesterE03MinEma200SlopeATR == 0.0 || slope >= InpTesterE03MinEma200SlopeATR * atr) &&
          (InpTesterE03MaxCloseATR == 0.0 || closeDistance <= InpTesterE03MaxCloseATR * atr);
}

bool WaitingForE03Confirmation(const uint setups, const int side, const SignalBar &bars[], const MqlTick &tick)
{
   return (setups & SETUP_E03) != 0 && MatchesEntrySide(side > 0, InpTesterEntrySide) &&
          MatchesServerHours(InpTesterE03HoursMask, tick.time) && PassesE03Quality(bars, side) &&
          PassesTrendFilter(bars, side, InpTesterTrendFilter) &&
          side * (tick.bid - bars[0].close) < InpTesterE03ConfirmationATR * bars[1].atr;
}

void EvaluateBar(const datetime currentBar, const MqlTick &tick)
{
   const int waitSeconds = strategyEnabled ? InpTesterEntryWaitSeconds : 0;
   if(tick.time < currentBar + waitSeconds)
      return;
   if(tick.time >= currentBar + SignalLifetimeSeconds)
   {
      if(InpLogNoSignal)
         PrintFormat("SP500ema SKIP bar=%I64d reason=EXPIRED_OR_DATA_NOT_READY", (long)currentBar);
      processedBar = currentBar;
      return;
   }

   SignalBar bars[SIGNAL_BAR_COUNT];
   if(!LoadSignalBars(currentBar, bars))
      return;
   if(strategyEnabled && currentBar - bars[0].time == 60)
      execution.ExitIndependentOnBar(currentBar, tick, bars[0], bars[1]);

   if(trailingAtrHandle == atrHandle && ValidIndicator(bars[0].atr))
   {
      atrBar = currentBar;
      trailingATR = bars[0].atr;
   }

   SignalMatch matches;
   const bool e07Retest = strategyEnabled && InpTesterRequireE07Retest;
   const bool exclusive = strategyEnabled && InpTesterExclusiveSetup;
   const bool routeBySpread = strategyEnabled && InpTesterSweepSpreadSwitch > 0.0;
   const bool lowSpread = routeBySpread && !UsesWideSpreadPullback(tick.bid, tick.ask, InpTesterSweepSpreadSwitch);
   const uint researchSetups = SETUP_SWEEP | SETUP_RANGE;
   const uint routeMask = lowSpread ? (uint)SETUP_SWEEP : (uint)SETUP_LEGACY;
   const uint availableMask = routeBySpread ? routeMask : (SETUP_LEGACY | (InpSetupMask & researchSetups));
   const uint fallbackMask = lowSpread ? InpTesterLowSpreadFallbackMask : 0;
   const bool allowWideSweep = routeBySpread && !lowSpread && InpTesterSweepWideFallbackMaxATR > 0.0 &&
                               QuoteWithinSpread(tick, bars[1].atr, InpTesterSweepWideFallbackMaxATR);
   const uint legacyOrSweepMask = (exclusive ? availableMask : (InpSetupMask & availableMask)) | fallbackMask;
   const uint calculateMask = allowWideSweep ? legacyOrSweepMask | SETUP_SWEEP : legacyOrSweepMask;
   if(currentBar - bars[0].time != 60 || !EvaluateSignals(bars, calculateMask, matches, e07Retest,
                                                         InpTesterE07RetestWindow, InpTesterSweepLookback,
                                                         InpTesterRangeMinDistanceATR))
   {
      processedBar = currentBar;
      if(InpLogNoSignal)
         PrintFormat("SP500ema SKIP bar=%I64d reason=GAP_OR_INVALID_DATA", (long)currentBar);
      return;
   }
   if(strategyEnabled && (calculateMask & SETUP_E02) != 0 && InpTesterE02SellCorridorBodyATR > 0.0 &&
      E02SellAfterCorridor(bars, InpTesterE02SellCorridorBodyATR))
      matches.sell |= SETUP_E02;
   // A pending E02 never displaces a new signal. Reapply the current spread,
   // context, trading hours, exposure, risk and execution checks.
   const bool confirmedE02=(InpRC2Rules & RC_B1)!=0 && (calculateMask & SETUP_E02)!=0 &&
      RC2Confirm(confirmE02Bar,currentBar,bars[0],matches.buy,matches.sell);
   if(confirmedE02) matches.sell=SETUP_E02;
   const bool hasSweepBuy = (matches.buy & SETUP_SWEEP) != 0;
   const bool hasSweepSell = (matches.sell & SETUP_SWEEP) != 0;
   const bool sweepWithinHours = (hasSweepBuy && MatchesServerHours(InpTesterSweepBuyHoursMask, tick.time)) ||
                                 (hasSweepSell && MatchesServerHours(InpTesterSweepSellHoursMask, tick.time));
   const bool useFallback = fallbackMask != 0 && ((!hasSweepBuy && !hasSweepSell) ||
                                                 (InpTesterLowSpreadFallbackOnSweepHours && !sweepWithinHours));
   const uint matchingSetups = matches.buy | matches.sell;
   const bool wideSweep = allowWideSweep && (matchingSetups & SETUP_SWEEP) != 0 &&
                          (matchingSetups & legacyOrSweepMask) == 0;
   const bool sweepRoute = (lowSpread && !useFallback) || wideSweep;
   const uint activeMask = useFallback ? fallbackMask : InpSetupMask & (wideSweep ? (uint)SETUP_SWEEP : availableMask);
   const double maxSpreadATR = sweepRoute ? InpTesterSweepMaxSpreadATR : InpMaxSpreadATR;
   if(strategyEnabled && tick.time < currentBar + InpTesterSpreadWaitSeconds &&
      ((matches.buy | matches.sell) & activeMask) != 0 && !QuoteWithinSpread(tick, bars[1].atr, maxSpreadATR))
      return;
   if(strategyEnabled && InpTesterE03ConfirmationATR > 0.0 &&
      (WaitingForE03Confirmation(matches.buy & activeMask, 1, bars, tick) ||
       WaitingForE03Confirmation(matches.sell & activeMask, -1, bars, tick)))
      return;

   processedBar = currentBar;
   if(!useFallback && fallbackMask != 0)
   {
      matches.buy &= availableMask;
      matches.sell &= availableMask;
   }

   const long day = (long)currentBar / 86400;
   if(day > lastValidDay)
   {
      ++validDays;
      lastValidDay = day;
   }

   const bool timedExit = currentBar == timeStopExitBar;
   const bool breakoutExit = !timedExit && strategyEnabled && InpTesterPb23FailExitBars > 0 &&
                             research.ShouldExitForBreakout(_Symbol, currentBar, bars[0].close, InpTesterPb23FailExitBars,
                                                            InpTesterPb23FailExitBandATR) &&
                             PositionSelect(_Symbol) && research.TracksSelectedPosition() &&
                             execution.ClosePosition((ulong)PositionGetInteger(POSITION_TICKET), "PB23_FAILED_BREAKOUT");
   if(breakoutExit)
      research.TagExpertExit("PB23_FAILED_BREAKOUT");
   bool agedExit = false;
   if(!timedExit && !breakoutExit && strategyEnabled && InpTesterAgedExitMinutes > 0)
   {
      int ema200Side = 0;
      if(bars[0].close > bars[0].ema200 && bars[1].close > bars[1].ema200)
         ema200Side = 1;
      if(bars[0].close < bars[0].ema200 && bars[1].close < bars[1].ema200)
         ema200Side = -1;
      agedExit = execution.ExitAged(currentBar, tick, bars[1].atr, ema200Side);
      if(agedExit)
         research.TagExpertExit("AGED_EXIT");
   }
   const bool emaExit = !timedExit && !breakoutExit && !agedExit && strategyEnabled && InpTesterEmaExitBandATR >= 0.0 &&
                        execution.ExitOnEma(currentBar, bars[0].close, bars[0].ema23,
                                            InpTesterEmaExitBandATR * bars[1].atr);

   const bool waitForPb23 = strategyEnabled && InpTesterPb23ConfirmBars > 0 && (activeMask & SETUP_PB23) != 0;
   PullbackTrigger buyTrigger = {}, sellTrigger = {};
   datetime buyAnchor = 0, sellAnchor = 0;
   if(waitForPb23)
   {
      if(lastFollowBar != 0 && bars[0].time - lastFollowBar != 60)
      {
         pendingBuy.bar = 0;
         pendingSell.bar = 0;
         retestBuy.breakout = 0;
         retestSell.breakout = 0;
      }
      lastFollowBar = bars[0].time;
      buyAnchor = AdvancePullback(pendingBuy, retestBuy, bars[0], 1, buyTrigger);
      sellAnchor = AdvancePullback(pendingSell, retestSell, bars[0], -1, sellTrigger);
   }

   const uint observedBuy = (matches.buy & activeMask) | (buyAnchor != 0 ? SETUP_PB23 : 0);
   const uint observedSell = (matches.sell & activeMask) | (sellAnchor != 0 ? SETUP_PB23 : 0);
   string buyId = "", sellId = "";
   if(observedBuy != 0)
   {
      buyId = LogSignal(observedBuy, "BUY", bars[0], currentBar, bars[1].atr);
      research.ObserveSignal(buyId, observedBuy, 1, currentBar, bars[0], bars[1].atr, tick);
   }
   if(observedSell != 0)
   {
      sellId = LogSignal(observedSell, "SELL", bars[0], currentBar, bars[1].atr);
      research.ObserveSignal(sellId, observedSell, -1, currentBar, bars[0], bars[1].atr, tick);
   }
   if(observedBuy == 0 && observedSell == 0 && InpLogNoSignal)
      PrintFormat("SP500ema SKIP bar=%I64d reason=NO_SETUP", (long)currentBar);
   if(!strategyEnabled || (observedBuy == 0 && observedSell == 0))
      return;
   if(timedExit || breakoutExit || emaExit || agedExit)
   {
      if(emaExit)
         research.TagExpertExit("EMA_EXIT");
      string reason = "EMA_EXIT_ON_BAR";
      if(timedExit)
         reason = "TIME_EXIT_ON_BAR";
      else if(breakoutExit)
         reason = "PB23_FAILED_BREAKOUT_ON_BAR";
      else if(agedExit)
         reason = "AGED_EXIT_ON_BAR";
      SkipTesterEntries(buyId, sellId, currentBar, reason);
      return;
   }

   uint buyActiveMask = activeMask;
   if(useFallback && InpTesterLowSpreadE01SellOnly)
      buyActiveMask &= ~((uint)SETUP_E01);
   if(useFallback && InpTesterLowSpreadE02SellOnly)
      buyActiveMask &= ~((uint)SETUP_E02);
   const uint buyCandidates = SelectSetupCandidates(matches.buy, buyActiveMask, exclusive, InpTesterEntrySide != ENTRY_SELL_ONLY);
   const uint sellCandidates = SelectSetupCandidates(matches.sell, activeMask, exclusive, InpTesterEntrySide != ENTRY_BUY_ONLY);
   const uint gapBuy = ApplyPullbackGap(buyCandidates, bars[0], 1, bars[1].atr, InpTesterPb23MinGapATR, InpTesterPb23MaxGapATR);
   const uint gapSell = ApplyPullbackGap(sellCandidates, bars[0], -1, bars[1].atr, InpTesterPb23MinGapATR, InpTesterPb23MaxGapATR);
   const uint wickBuy = ApplyPullbackWick(gapBuy, bars[0], 1, bars[1].atr, InpTesterPb23MaxPenetrationATR);
   const uint wickSell = ApplyPullbackWick(gapSell, bars[0], -1, bars[1].atr, InpTesterPb23MaxPenetrationATR);
   const bool reversalRoom = InpTesterE07MinRoomATR == 0.0 ||
                             bars[0].ema200 - bars[0].close >= InpTesterE07MinRoomATR * bars[1].atr;
   const uint reversalBuy = InpTesterAllowE07 && reversalRoom ? wickBuy & SETUP_E07 : 0;
   const uint otherBuy = wickBuy & (SETUP_ALL ^ SETUP_E07);
   uint tradableBuy = PassesTrendFilter(bars, 1, InpTesterTrendFilter) ? otherBuy : 0;
   uint tradableSell = PassesTrendFilter(bars, -1, InpTesterTrendFilter) ? wickSell : 0;
   const bool testRegime = InpTesterRegime != REGIME_DISABLED && (tradableBuy != 0 || tradableSell != 0);
   if(testRegime)
   {
      RegimeContext context;
      const bool available = ReadTesterRegime(bars[1], context);
      if(!available || !PassesRegime(context, 1, bars[1].atr, InpTesterRegime))
         tradableBuy = 0;
      if(!available || !PassesRegime(context, -1, bars[1].atr, InpTesterRegime))
         tradableSell = 0;
   }
   const bool testContext = InpTesterEntryContext != PERIOD_CURRENT && (!routeBySpread || sweepRoute) &&
                            (tradableBuy != 0 || tradableSell != 0 || buyAnchor != 0 || sellAnchor != 0);
   const int contextSide = testContext ? ReadContextDirection(currentBar) : 0;
   const bool allowContextBuy = !testContext || contextSide == 1;
   const bool allowContextSell = !testContext || contextSide == -1;
   const bool contextRejected = (!allowContextBuy && (tradableBuy != 0 || buyAnchor != 0)) ||
                                (!allowContextSell && (tradableSell != 0 || sellAnchor != 0));
   if(!allowContextBuy)
      tradableBuy = 0;
   if(!allowContextSell)
      tradableSell = 0;
   tradableBuy |= reversalBuy;
   bool waiting = false;
   bool quoteRejected = false;
   bool swingRejected = false;
   bool swingHistoryMissing = false;
   bool directWickRejected = false;
   bool confirmedBuyEntry = false, confirmedSellEntry = false;
   if(waitForPb23)
   {
      const uint buyPullback = tradableBuy & SETUP_PB23;
      const uint sellPullback = tradableSell & SETUP_PB23;
      uint directBuy = 0, directSell = 0;
      if(UsesWideSpreadPullback(tick.bid, tick.ask, InpTesterPb23DirectMinSpread))
      {
         directBuy = ApplyPullbackWick(buyPullback, bars[0], 1, bars[1].atr, InpTesterPb23DirectWickATR);
         directSell = ApplyPullbackWick(sellPullback, bars[0], -1, bars[1].atr, InpTesterPb23DirectWickATR);
         directWickRejected = (buyPullback != directBuy) || (sellPullback != directSell);
      }
      else
      {
         if(buyPullback != 0 && pendingBuy.bar == 0 && retestBuy.breakout == 0 && buyAnchor == 0)
            ArmPullback(pendingBuy, bars[0], 1, bars[1].atr, buyId);
         if(sellPullback != 0 && pendingSell.bar == 0 && retestSell.breakout == 0 && sellAnchor == 0)
            ArmPullback(pendingSell, bars[0], -1, bars[1].atr, sellId);
         waiting = (buyPullback | sellPullback) != 0;
      }
      const bool requireBreakoutSide = InpTesterPb23RetestBars > 0;
      const bool buyReady = buyAnchor != 0 && allowContextBuy && PassesBreakoutQuote(buyTrigger, 1, tick.bid, tick.ask,
                                                                  InpTesterPb23QuoteCapATR, requireBreakoutSide);
      const bool sellReady = sellAnchor != 0 && allowContextSell && PassesBreakoutQuote(sellTrigger, -1, tick.bid, tick.ask,
                                                                    InpTesterPb23QuoteCapATR, requireBreakoutSide);
      quoteRejected = (buyAnchor != 0 && allowContextBuy && !buyReady) ||
                      (sellAnchor != 0 && allowContextSell && !sellReady);
      const SwingRoomStatus buyRoom = buyReady ? Pb23SwingRoom(buyTrigger, 1, tick.ask) : SWING_ROOM_CLEAR;
      const SwingRoomStatus sellRoom = sellReady ? Pb23SwingRoom(sellTrigger, -1, tick.bid) : SWING_ROOM_CLEAR;
      swingRejected = buyRoom == SWING_ROOM_BLOCKED || sellRoom == SWING_ROOM_BLOCKED;
      swingHistoryMissing = buyRoom == SWING_HISTORY_INVALID || sellRoom == SWING_HISTORY_INVALID;
      confirmedBuyEntry = buyReady && buyRoom == SWING_ROOM_CLEAR;
      confirmedSellEntry = sellReady && sellRoom == SWING_ROOM_CLEAR;
      tradableBuy = (tradableBuy & (SETUP_ALL ^ SETUP_PB23)) | directBuy | (confirmedBuyEntry ? SETUP_PB23 : 0);
      tradableSell = (tradableSell & (SETUP_ALL ^ SETUP_PB23)) | directSell | (confirmedSellEntry ? SETUP_PB23 : 0);
      if(InpTesterLogResearch && buyAnchor != 0)
         PrintFormat("SP500ema PF_FOLLOW id=%s anchor=%I64d wait_bars=%I64d", buyId, (long)buyAnchor, (bars[0].time - buyAnchor) / 60);
      if(InpTesterLogResearch && sellAnchor != 0)
         PrintFormat("SP500ema PF_FOLLOW id=%s anchor=%I64d wait_bars=%I64d", sellId, (long)sellAnchor, (bars[0].time - sellAnchor) / 60);
   }
   const double entryATR = bars[1].atr;
   const double pairGap = (bars[0].ema23 - bars[0].ema200) / entryATR;
   const double pairSlope = (bars[0].ema200 - bars[4].ema200) / entryATR;
   const bool weakE03Buy = (tradableBuy & SETUP_E03) != 0 && !PassesE03Quality(bars, 1);
   const bool weakE03Sell = (tradableSell & SETUP_E03) != 0 && !PassesE03Quality(bars, -1);
   const bool weakE06Buy = (tradableBuy & SETUP_E06) != 0 &&
                           ((InpTesterE06MinCloseATR > 0.0 &&
                             bars[0].close - bars[0].ema200 < InpTesterE06MinCloseATR * entryATR) ||
                            (InpTesterE06MinEmaGapATR > 0.0 && pairGap < InpTesterE06MinEmaGapATR) ||
                            (InpTesterE06MinEma200SlopeATR > 0.0 && pairSlope < InpTesterE06MinEma200SlopeATR));

   const bool pb23BuyHasHourFilter = tradableBuy == SETUP_PB23 ||
                                    (InpTesterPb23HoursIncludeOverlaps && (tradableBuy & SETUP_PB23) != 0);
   const bool pb23SellHasHourFilter = tradableSell == SETUP_PB23 ||
                                     (InpTesterPb23HoursIncludeOverlaps && (tradableSell & SETUP_PB23) != 0);
   const bool buyOutsideHours = (InpTesterSetupHourPreferredScale == 0.0 && IsExcludedSetupHour(tradableBuy, 1, tick.time)) ||
                                ((tradableBuy & SETUP_E03) != 0 && !MatchesServerHours(InpTesterE03HoursMask, tick.time)) ||
                                ((tradableBuy & SETUP_E06) != 0 && !MatchesServerHours(InpTesterE06HoursMask, tick.time)) ||
                                (pb23BuyHasHourFilter && !MatchesServerHours(InpTesterPb23BuyHoursMask, tick.time)) ||
                                (tradableBuy == SETUP_PB200 && !MatchesServerHours(InpTesterPb200BuyHoursMask, tick.time)) ||
                                (tradableBuy == SETUP_E01 && !MatchesServerHours(InpTesterE01BuyHoursMask, tick.time)) ||
                                (tradableBuy == SETUP_E02 && !MatchesServerHours(InpTesterE02BuyHoursMask, tick.time)) ||
                                (tradableBuy == SETUP_E04 && (!MatchesServerHours(InpTesterE04HoursMask, tick.time) ||
                                 !MatchesServerHours(InpTesterE04BuyHoursMask, tick.time))) ||
                                (tradableBuy == SETUP_SWEEP && !MatchesServerHours(InpTesterSweepBuyHoursMask, tick.time)) ||
                                ((tradableBuy & SETUP_E05) != 0 && !MatchesServerHours(InpTesterE05HoursMask, tick.time));
   const bool sellOutsideHours = (InpTesterSetupHourPreferredScale == 0.0 && IsExcludedSetupHour(tradableSell, -1, tick.time)) ||
                                 ((tradableSell & SETUP_E03) != 0 && !MatchesServerHours(InpTesterE03HoursMask, tick.time)) ||
                                 (pb23SellHasHourFilter && !MatchesServerHours(InpTesterPb23SellHoursMask, tick.time)) ||
                                 (tradableSell == SETUP_PB200 && !MatchesServerHours(InpTesterPb200SellHoursMask, tick.time)) ||
                                 (tradableSell == SETUP_E01 && !MatchesServerHours(InpTesterE01SellHoursMask, tick.time)) ||
                                 (tradableSell == SETUP_E02 && !MatchesServerHours(InpTesterE02SellHoursMask, tick.time)) ||
                                 (tradableSell == SETUP_SWEEP && !MatchesServerHours(InpTesterSweepSellHoursMask, tick.time)) ||
                                 (tradableSell == SETUP_E04 && !MatchesServerHours(InpTesterE04HoursMask, tick.time)) ||
                                 ((tradableSell & (tradableSell - 1)) != 0 &&
                                  (!MatchesServerHours(InpTesterCombinedSellHoursMask, tick.time) ||
                                   ((tradableSell & SETUP_PB200) != 0 &&
                                    !MatchesServerHours(InpTesterCombinedPb200SellHoursMask, tick.time))));
   const uint overlap = SETUP_E04 | SETUP_E05;
   const bool rejectedE05Overlap = InpTesterAvoidE04E05Overlap && (tradableBuy & overlap) == overlap;
   const bool weakSweepBuy = tradableBuy == SETUP_SWEEP && InpTesterSweepMinBodyATR > 0.0 &&
                             bars[0].close - bars[0].open < InpTesterSweepMinBodyATR * bars[1].atr;
   const bool deepSweepBuy = tradableBuy == SETUP_SWEEP && InpTesterSweepBuyMaxBelowEma23ATR > 0.0 &&
                             MatchesServerHours(InpTesterSweepBuyMaxBelowEma23HoursMask, tick.time) &&
                             bars[0].ema23 - bars[0].close > InpTesterSweepBuyMaxBelowEma23ATR * bars[1].atr;
   const bool sweepBuyCoolingDown = tradableBuy == SETUP_SWEEP && InpTesterSweepBuyCooldownMinutes > 0 &&
                                    lastSweepBuyFill != 0 && currentBar - lastSweepBuyFill < (long)InpTesterSweepBuyCooldownMinutes * 60;
   const bool weakSweepSell = tradableSell == SETUP_SWEEP && InpTesterSweepMinBodyATR > 0.0 &&
                              bars[0].open - bars[0].close < InpTesterSweepMinBodyATR * bars[1].atr;
   const bool shallowSweepSell = tradableSell == SETUP_SWEEP && InpTesterSweepSellMinRejectionFraction > 0.0 &&
                                 bars[0].high - bars[0].close < InpTesterSweepSellMinRejectionFraction * (bars[0].high - bars[0].low);
   const bool deepSweepSell = tradableSell == SETUP_SWEEP && InpTesterSweepSellMaxAboveEma23ATR >= 0.0 &&
                              bars[0].close - bars[0].ema23 > InpTesterSweepSellMaxAboveEma23ATR * bars[1].atr;
   const bool weakPb23Sell = tradableSell == SETUP_PB23 && InpTesterPb23SellRejectionATR > 0.0 &&
                             bars[0].ema23 - bars[0].close < InpTesterPb23SellRejectionATR * bars[1].atr;
   if(buyOutsideHours || rejectedE05Overlap || weakSweepBuy || deepSweepBuy || sweepBuyCoolingDown || weakE03Buy || weakE06Buy)
      tradableBuy = 0;
   if(sellOutsideHours || weakSweepSell || shallowSweepSell || deepSweepSell || weakPb23Sell || weakE03Sell)
      tradableSell = 0;
   const bool checkBuyLaneContext = (tradableBuy & InpTesterBuyContextMask) != 0;
   const bool checkSellLaneContext = (tradableSell & InpTesterSellContextMask) != 0;
   bool laneContextRejected = false;
   if(checkBuyLaneContext || checkSellLaneContext)
   {
      const int laneContext = testContext ? contextSide : ReadContextDirection(currentBar);
      if(checkBuyLaneContext && laneContext != 1)
      {
         tradableBuy = 0;
         laneContextRejected = true;
      }
      if(checkSellLaneContext && laneContext != -1)
      {
         tradableSell = 0;
         laneContextRejected = true;
      }
   }
   if(tradableBuy != 0 && tradableSell != 0)
   {
      SkipTesterEntries(buyId, sellId, currentBar, "CONFLICTING_DIRECTIONS");
      return;
   }
   if(tradableBuy == 0 && tradableSell == 0)
   {
      string reason = "OBSERVE_ONLY_SETUP";
      if(swingRejected)
         reason = "FILTERED_BY_PB23_SWING_ROOM";
      else if(swingHistoryMissing)
         reason = "PB23_SWING_HISTORY_MISSING";
      else if(quoteRejected)
         reason = "FILTERED_BY_PB23_QUOTE";
      else if(directWickRejected)
         reason = "FILTERED_BY_PB23_DIRECT_WICK";
      else if(waiting)
         reason = "WAIT_PB23_CONFIRMATION";
      else if(contextRejected || laneContextRejected)
         reason = "FILTERED_BY_HIGHER_TIMEFRAME";
      else if(buyOutsideHours || sellOutsideHours)
         reason = "FILTERED_BY_SETUP_HOURS";
      else if(rejectedE05Overlap)
         reason = "FILTERED_BY_E04_E05_OVERLAP";
      else if(sweepBuyCoolingDown)
         reason = "FILTERED_BY_SWEEP_BUY_COOLDOWN";
      else if(weakSweepBuy || deepSweepBuy || weakSweepSell || shallowSweepSell || deepSweepSell || weakPb23Sell ||
              weakE03Buy || weakE03Sell || weakE06Buy)
         reason = "FILTERED_BY_ENTRY_STRENGTH";
      else if(testRegime)
         reason = "FILTERED_BY_M1_REGIME";
      else if(otherBuy != 0 || wickSell != 0)
         reason = "FILTERED_BY_TREND";
      else if(wickBuy == 0 && wickSell == 0 && (gapBuy != 0 || gapSell != 0))
         reason = "FILTERED_BY_PB23_WICK";
      else if(gapBuy == 0 && gapSell == 0 && (buyCandidates != 0 || sellCandidates != 0))
         reason = "FILTERED_BY_EMA_GAP";
      else if(buyCandidates == 0 && sellCandidates == 0)
         reason = "FILTERED_BY_SIDE_OR_OVERLAP";
      else if(InpTesterAllowE07 && (gapBuy & SETUP_E07) != 0 && !reversalRoom)
         reason = "FILTERED_BY_E07_TARGET_ROOM";
      SkipTesterEntries(buyId, sellId, currentBar, reason);
      return;
   }

   const bool buy = tradableBuy != 0;
   const bool confirmedPb23 = buy ? confirmedBuyEntry : confirmedSellEntry;
   const int side = buy ? 1 : -1;
   const uint executable = buy ? tradableBuy : tradableSell;
   if(!RC2EntryOK(InpRC2Rules,executable,side,bars[0].close,bars[1].low)) return;
   if(!RC3Pass(InpRC2Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23,
               bars[0].ema200-bars[4].ema200,bars[0].close,bars[1].low)) return;
   if(!buy && executable==SETUP_E02 && (InpRC2Rules & RC_B1)!=0 && !confirmedE02)
   {
      confirmE02Bar=currentBar;
      return;
   }
   if(!RC4Entry(InpRC2Rules,executable,side,bars[1].atr,tick.bid,bars[0].ema23)) return;
   if(!RC5Allow(InpRC2Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema200,
                bars[0].ema200-bars[4].ema200)) return;
   if(!RC6Allow(InpRC2Rules,executable,side,bars[1].atr,tick.ask,bars[0].ema200,
                bars[0].ema200-bars[4].ema200)) return;
   if(!RC7Allow(InpRC7Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23)) return;
   if(!RC8Allow(InpRC8Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23,
                bars[0].ema200,bars[0].ema200-bars[4].ema200)) return;
   if(!RC9Allow(InpRC9Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23,
                bars[0].ema200,bars[0].ema200-bars[4].ema200)) return;
   if(RC10Wait(InpRC10Rules,executable,side,tick.time,rc10LastLoss))
   {
      PrintFormat("RC10 PAUSE blocked=%I64d lastLoss=%I64d",(long)tick.time,(long)rc10LastLoss);
      return;
   }
   if(!RC10Allow(InpRC10Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23,bars[0].ema200)) return;
   if(!RC11Allow(InpRC11Rules,executable,side,tick.ask,bars[1].atr,bars[0].ema23,
                 bars[0].ema200-bars[4].ema200)) return;
   if(!RC12Allow(InpRC12Rules,executable,side,tick.bid,tick.ask,bars[1].atr,
                 bars[0].ema200-bars[4].ema200)) return;
   if(!RC13Allow(InpRC13Rules,executable,side,tick.bid,tick.ask,bars[1].atr,bars[0].ema23,
                 bars[0].ema200-bars[4].ema200)) return;
   if(!RC14Allow(InpRC14Rules,executable,side,tick.bid,bars[1].atr,bars[0].ema23,
                 bars[0].ema200-bars[4].ema200)) return;
   const string signalId = buy ? buyId : sellId;
   const bool e07Target = buy && tradableBuy == SETUP_E07 && InpTesterE07TargetEma200;
   const double fixedTarget = e07Target ? bars[0].ema200 : (executable == SETUP_RANGE ? bars[1].ema23 : 0.0);
   const double rewardRisk = e07Target ? InpTesterE07NetRewardRisk : 0.0;
   double fixedStop = 0.0;
   if(executable == SETUP_PB23 && confirmedPb23 &&
      (InpTesterPb23StructureStop || InpTesterPb23AnchorStopATR >= 0.0))
   {
      const double buffer = InpTesterPb23StructureStop ? 0.10 : InpTesterPb23AnchorStopATR;
      fixedStop = Pb23ProtectionLevel(buy ? buyTrigger : sellTrigger, side, buffer,
                                      !InpTesterPb23StructureStop);
      if(!ValidIndicator(fixedStop))
      {
         SkipTesterEntries(buyId, sellId, currentBar, "INVALID_PB23_STRUCTURE_SL");
         return;
      }
   }
   EntryTerms terms;
   terms.stopATR = sweepRoute ? InpTesterSweepStopATR : InpStopATR;
   const double customSweepTarget = buy ? InpTesterSweepBuyTargetATR : InpTesterSweepSellTargetATR;
   terms.targetATR = sweepRoute ? (customSweepTarget > 0.0 ? customSweepTarget : InpTesterSweepTargetATR) : InpTargetATR;
   terms.maxSpreadATR = maxSpreadATR;
   terms.sweepRoute = sweepRoute;
   terms.overlapRiskScale = executable == SETUP_PB23 && !buy ? InpTesterPb23SellOverlapRiskScale : 1.0;
   terms.preferredRiskScale = 1.0;
   terms.sizingStopATR = 0.0;
   if(sweepRoute && executable == SETUP_SWEEP && !buy && InpTesterSweepSellStopATR > 0.0)
   {
      terms.sizingStopATR = terms.stopATR;
      terms.stopATR = InpTesterSweepSellStopATR;
   }
   if(sweepRoute && executable == SETUP_SWEEP && !buy && InpTesterSweepSellWickStopBufferATR >= 0.0)
   {
      // Signal highs are Bid prices while the stop of a Sell is triggered on Ask.
      const double wickStopATR = (bars[0].high - tick.bid + (tick.ask - tick.bid)) / bars[1].atr +
                                InpTesterSweepSellWickStopBufferATR;
      terms.sizingStopATR = MathMax(terms.sizingStopATR, terms.stopATR);
      terms.stopATR = MathMin(terms.stopATR, MathMax(InpTesterSweepSellWickStopMinATR, wickStopATR));
   }
   if(executable == SETUP_PB23)
   {
      const double pullbackStop = buy ? InpTesterPb23BuyStopATR : InpTesterPb23SellStopATR;
      const double pullbackTarget = buy ? InpTesterPb23BuyTargetATR : InpTesterPb23SellTargetATR;
      if(pullbackStop > 0.0 && (buy || MatchesServerHours(InpTesterPb23SellStopHoursMask, tick.time)))
         terms.stopATR = pullbackStop;
      if(pullbackTarget > 0.0)
         terms.targetATR = pullbackTarget;
      if(!buy)
      {
         terms.sizingStopATR = InpTesterPb23SellSizingStopATR;
         if(InpTesterPb23SellRiskHoursMask != 0 && MatchesServerHours(InpTesterPb23SellRiskHoursMask, tick.time))
            terms.preferredRiskScale = InpTesterPb23SellHoursRiskScale;
      }
   }
   else if(executable == SETUP_PB200 && !buy && InpTesterPb200SellStopATR > 0.0)
      terms.stopATR = InpTesterPb200SellStopATR;
   else if(executable == SETUP_PB200 && buy && InpTesterPb200BuyStopATR > 0.0)
      terms.stopATR = InpTesterPb200BuyStopATR;
   else if((executable & SETUP_E05) != 0 && InpTesterE05StopATR > 0.0)
      terms.stopATR = InpTesterE05StopATR;
   else if((executable & SETUP_E04) != 0 && InpTesterE04StopATR > 0.0)
      terms.stopATR = InpTesterE04StopATR;
   else if(executable == SETUP_E07 && InpTesterE07StopATR > 0.0)
      terms.stopATR = InpTesterE07StopATR;

   const double nextStop=RC10Stop(InpRC10Rules,executable,side,terms.stopATR);
   if(nextStop!=terms.stopATR)
   {
      // Size against the larger of the original and the experimental distances.
      terms.sizingStopATR=MathMax(terms.sizingStopATR,MathMax(nextStop,terms.stopATR));
      terms.stopATR=nextStop;
   }
   const double guardedStop = RC11Stop(InpRC11Rules,executable,side,
                                      RC6Stop(InpRC2Rules,executable,side,terms.stopATR));
   if(guardedStop < terms.stopATR)
   {
      terms.sizingStopATR = MathMax(terms.sizingStopATR,terms.stopATR);
      terms.stopATR = guardedStop;
   }

   if(executable == SETUP_E01 && !buy)
   {
      if(InpTesterE01SellStopATR > 0.0)
         terms.stopATR = InpTesterE01SellStopATR;
      if(InpTesterE01SellTargetATR > 0.0)
         terms.targetATR = InpTesterE01SellTargetATR;
      terms.sizingStopATR = InpTesterE01SellSizingStopATR;
   }
   else if(executable == SETUP_E04 && buy && InpTesterE04BuyTargetATR > 0.0)
      terms.targetATR = InpTesterE04BuyTargetATR;
   else if(executable == SETUP_E02 && buy && InpTesterE02BuyTargetATR > 0.0)
      terms.targetATR = InpTesterE02BuyTargetATR;
   else if(executable == SETUP_E02 && !buy && InpTesterE02SellTargetATR > 0.0)
      terms.targetATR = InpTesterE02SellTargetATR;
   else if(executable == SETUP_SWEEP && buy)
   {
      double buyStopATR = 0.0;
      if(InpTesterSweepBuyStopATR > 0.0 && MatchesServerHours(InpTesterSweepBuyStopHoursMask, tick.time))
         buyStopATR = InpTesterSweepBuyStopATR;
      else if(InpTesterSweepBuySecondStopATR > 0.0 && MatchesServerHours(InpTesterSweepBuySecondStopHoursMask, tick.time))
         buyStopATR = InpTesterSweepBuySecondStopATR;
      if(buyStopATR > 0.0)
      {
         terms.sizingStopATR = terms.stopATR;
         terms.stopATR = buyStopATR;
      }
   }

   const double baseStopATR = terms.stopATR;
   const double e03Stop = !buy && InpTesterE03SellStopATR > 0.0 ? InpTesterE03SellStopATR : InpTesterE03StopATR;
   if((executable & SETUP_E03) != 0 && e03Stop > 0.0)
      terms.stopATR = MathMin(terms.stopATR, e03Stop);
   if((executable & SETUP_E06) != 0 && InpTesterE06StopATR > 0.0)
      terms.stopATR = MathMin(terms.stopATR, InpTesterE06StopATR);
   if(terms.stopATR < baseStopATR)
      terms.sizingStopATR = MathMax(terms.sizingStopATR, baseStopATR);

   if(!buy && (executable & (executable - 1)) != 0)
      terms.preferredRiskScale *= InpTesterCombinedSellPreferredScale;
   if(InpTesterSetupHourPreferredScale > 0.0 && IsExcludedSetupHour(executable, side, tick.time))
      terms.preferredRiskScale *= InpTesterSetupHourPreferredScale;
   if((executable & InpTesterSecondaryLanePreferredMask) == executable)
      terms.preferredRiskScale *= InpTesterSecondaryLanePreferredScale;
   if(InpTesterWeakTrendPreferredScale < 1.0 && (executable & InpTesterWeakTrendSizingMask) == executable &&
      MatchesEntrySide(buy, InpTesterWeakTrendSide) && !PassesTrendFilter(bars, side, InpTesterWeakTrendMode))
      terms.preferredRiskScale *= InpTesterWeakTrendPreferredScale;
   const bool addOnAllowed = (executable & InpTesterAddOnSetupMask) != 0 &&
                             (buy ? InpTesterAddOnSide != ENTRY_SELL_ONLY : InpTesterAddOnSide != ENTRY_BUY_ONLY) &&
                             PassesTrendFilter(bars, side, InpTesterAddOnTrend);
   double primaryRiskScale = 1.0;
   if(routeBySpread && !sweepRoute)
      primaryRiskScale = InpTesterStandardPrimaryRiskScale;
   else if(sweepRoute)
      primaryRiskScale = buy ? InpTesterSweepBuyPrimaryRiskScale : InpTesterSweepSellPrimaryRiskScale;
   const double firstMultiplier = SetupRiskMultiplier(executable, buy, InpTesterPrimaryReducedSizeMask,
                                                      InpTesterPrimaryReducedSizeSide, InpTesterPrimaryReducedSizeMultiplier);
   const double secondMultiplier = SetupRiskMultiplier(executable, buy, InpTesterPrimarySecondReducedSizeMask,
                                                       InpTesterPrimarySecondReducedSizeSide, InpTesterPrimarySecondReducedSizeMultiplier,
                                                       InpTesterPrimarySecondReducedSizeExactMask);
   primaryRiskScale *= MathMin(firstMultiplier, secondMultiplier);
   if(executable == SETUP_E01)
   {
      primaryRiskScale *= buy ? InpTesterE01BuyRiskScale : InpTesterE01SellRiskScale;
      const uint hours = buy ? InpTesterE01BuyRiskHoursMask : InpTesterE01SellRiskHoursMask;
      if(hours != 0 && MatchesServerHours(hours, tick.time))
      {
         primaryRiskScale *= InpTesterE01RiskHoursScale;
         terms.preferredRiskScale *= buy ? InpTesterE01BuyHoursPreferredScale : InpTesterE01SellHoursPreferredScale;
      }
      if(!buy && InpTesterE01SellWeakRiskScale < 1.0)
         primaryRiskScale *= E01ConfirmationRiskScale(bars[0], bars[1].atr, side, InpTesterE01SellMinBodyATR,
                                                     InpTesterE01SellMinBreakATR, InpTesterE01SellWeakRiskScale);
      if(buy && InpTesterE01BuyWeakRiskScale < 1.0)
         terms.preferredRiskScale *= E01ConfirmationRiskScale(bars[0], bars[1].atr, side, InpTesterE01BuyMinBodyATR,
                                                             0.0, InpTesterE01BuyWeakRiskScale);
   }
   if(InpTesterPrimaryRiskHoursMask != 0 && MatchesEntrySide(buy, InpTesterPrimaryRiskHoursSide) &&
      MatchesServerHours(InpTesterPrimaryRiskHoursMask, tick.time))
      primaryRiskScale *= InpTesterPrimaryRiskHoursMultiplier;
   if(!buy && InpTesterWeakSellPreferredScale < 1.0 && (executable & InpTesterWeakSellSizingMask) == executable)
      terms.preferredRiskScale *= SellConfirmationVolumeScale(bars[0], bars[4], bars[1].atr, tick.ask - tick.bid,
                                                             InpTesterWeakSellMinDriftATR, InpTesterWeakSellMinRejectionATR,
                                                             InpTesterWeakSellMaxSpreadATR, InpTesterWeakSellPreferredScale);
   primaryRiskScale*=RC3Size(InpRC2Rules,executable,side,bars[1].atr,tick.bid,tick.ask,bars[0].ema23,
                             bars[0].ema200-bars[4].ema200);
   const string result = execution.Enter(side, bars[0].time, bars[1].atr, tick, signalId, terms, executable,
                                         addOnAllowed, primaryRiskScale, fixedTarget, rewardRisk, fixedStop);
   if(InpTesterIndependentLogPaths && execution.LastEntryOrder()!=0)
      PrintFormat("RC2 CONTEXT id=%I64u ema23=%.5f ema200=%.5f slope=%.5f spread=%.5f atr=%.5f",
                  execution.LastEntryOrder(),bars[0].ema23,bars[0].ema200,
                  bars[0].ema200-bars[4].ema200,tick.ask-tick.bid,bars[1].atr);
   if(InpTesterPairDiagnostics && (executable & (SETUP_E03 | SETUP_E06)) != 0)
   {
      const double previousExtreme = buy ? bars[1].high : bars[1].low;
      PrintFormat("SP500ema PAIR_SIGNAL bar=%I64d mask=%u side=%d gap=%.5f slope=%.5f break=%.5f close=%.5f body=%.5f spread=%.5f result=%s",
                  (long)currentBar, executable, side, side * pairGap, side * pairSlope,
                  side * (bars[0].close - previousExtreme) / entryATR,
                  side * (bars[0].close - bars[0].ema200) / entryATR,
                  side * (bars[0].close - bars[0].open) / entryATR, (tick.ask - tick.bid) / entryATR, result);
   }
   if(buy && executable == SETUP_SWEEP && result == "FILLED_OR_PARTIAL")
      lastSweepBuyFill = currentBar;
   if(trackTesterPaths)
   {
      PullbackTrigger breakout = {};
      if(InpTesterPb23FailExitBars > 0 && executable == SETUP_PB23 && confirmedPb23)
         breakout = buy ? buyTrigger : sellTrigger;
      research.RecordRequest(execution.LastEntryOrder(), signalId, tick, execution.LastEntryPrice(), bars[1].atr, breakout);
   }
   research.Decision(signalId, executable, result);
   research.Decision(buy ? sellId : buyId, 0, "OTHER_SIDE_FILTERED");
   if(InpTesterVerbose || demoReady)
      PrintFormat("SP500ema ENTRY id=%s executable_setups=%s reason=%s", signalId, SetupNames(executable), result);
}

void OnTick()
{
   if(demoReady && !ExecutionAllowed()) return;
   MqlTick tick;
   if(!SymbolInfoTick(_Symbol, tick))
      return;

   const datetime currentBar = iTime(_Symbol, PERIOD_M1, 0);
   if(currentBar == 0)
      return;
   if(trackTesterPaths)
   {
      research.ObserveMinute(currentBar, tick);
      research.ObservePosition(_Symbol, tick);
   }
   if(strategyEnabled && InpTesterTimeStopBars > 0 && lastTimeStopCheck != currentBar)
   {
      lastTimeStopCheck = currentBar;
      if(research.ShouldExitForTime(_Symbol, InpTesterTimeStopBars) && PositionSelect(_Symbol) &&
         research.TracksSelectedPosition() && execution.ClosePosition((ulong)PositionGetInteger(POSITION_TICKET), "TIME_EXIT"))
      {
         timeStopExitBar = currentBar;
         research.TagExpertExit("TIME_EXIT");
      }
   }
   if(currentBar != processedBar)
      EvaluateBar(currentBar, tick);

   if(!strategyEnabled)
      return;
   if(InpTesterTrailUseEntryATR)
   {
      execution.Trail(tick, research.EntryATR(_Symbol));
      return;
   }
   if(atrBar != currentBar)
   {
      double atr[1];
      if(CopyBuffer(trailingAtrHandle, 0, 1, 1, atr) == 1 && currentBar == iTime(_Symbol, PERIOD_M1, 0) &&
         ValidIndicator(atr[0]))
      {
         atrBar = currentBar;
         trailingATR = atr[0];
      }
   }
   if(atrBar == currentBar)
      execution.Trail(tick, trailingATR, trailingAtrHandle);
}

void OnTradeTransaction(const MqlTradeTransaction &transaction, const MqlTradeRequest &request,
                        const MqlTradeResult &result)
{
   if(strategyEnabled && (InpRC10Rules & RC10_PAUSE)!=0 && transaction.type==TRADE_TRANSACTION_DEAL_ADD)
      RC10Observe(transaction.deal,_Symbol,InpMagic);
   if(transaction.type != TRADE_TRANSACTION_DEAL_ADD)
      return;
   if(demoReady)
   {
      if(transaction.symbol == _Symbol)
         demoReconcile=true;
      return;
   }
   if(trackTesterPaths)
      research.OnDeal(transaction.deal, _Symbol, InpMagic);
   if(strategyEnabled && InpTesterLaneRiskLookback > 0)
      execution.ObserveClosedDeal(transaction.deal);
}

double OnTester()
{
   if(strategyEnabled)
   {
      execution.ReportIndependentPositions();
      ReportTesterMetrics(_Symbol, InpMagic, validDays, InpTesterLogPositions, InpTesterLogResearch, InpTesterMaxPositions > 1,
                          InpTesterIndependentLogPaths);
   }
   return 0.0;
}
