#ifndef SP500EMA_EXECUTION_MQH
#define SP500EMA_EXECUTION_MQH

#include <Trade/Trade.mqh>
#include "SP500emaDemo.mqh"
#include "SP500emaRC10Pause.mqh"
#include "SP500emaProtection.mqh"
#include "SP500emaLaneRisk.mqh"
#include "SP500emaSignals.mqh"
#include "SP500emaRC2.mqh"
#include "SP500emaRC3.mqh"
#include "SP500emaRC4.mqh"
#include "SP500emaRC5.mqh"
#include "SP500emaRC6.mqh"
#include "SP500emaRC7.mqh"
#include "SP500emaRC8.mqh"
#include "SP500emaRC12.mqh"
#include "SP500emaRC13.mqh"
#include "SP500emaRC14.mqh"

#define TesterIndependentPositionLimit 10
#define SessionRiskGroups 6
#define SessionRiskGroupSeconds 14400

struct IndependentStallRule
{
   int minutes;
   uint setup;
   int side;
   double maxMfeR;
   double minAdverseR;
   double emaBandATR;
   uint hoursMask;
};

struct ExecutionSettings
{
   ulong magic;
   ulong deviationPoints;
   int cooldownBars;
   int limitExpiryMinutes;
   double limitEntryATR;
   double riskPercent;
   int maxPositions;
   bool independentPositions;
   double independentRiskShare;
   int independentMaxPerSetup;
   int secondaryMaxPerSetup;
   uint secondaryPositionMask;
   double priorityRiskReserve;
   uint priorityRiskMask;
   bool independentLogPaths;
   IndependentStallRule independentExit;
   IndependentStallRule sweepBuyExit;
   IndependentStallRule e01SellExit;
   uint emaFailureMask;
   int emaFailureSide;
   double emaFailureBandATR;
   double emaFailureAdverseATR;
   bool emaFailureUseEma200;
   bool emaFailureContains;
   int emaFailureCloses;
   int laneRiskLookback;
   uint laneRiskMask;
   int laneRiskSide;
   double laneRiskMinimumPF;
   double laneRiskMultiplier;
   int sessionRiskLookback;
   uint sessionRiskMask;
   int sessionRiskSide;
   double sessionRiskMinimumPF;
   double sessionRiskPreferredScale;
   double addOnMinProfitATR;
   double primaryRiskShare;
   bool addOnRequireProtected;
   double addOnMaxSpreadATR;
   double addOnTargetATR;
   int agedExitMinutes;
   double agedExitMinAdverseATR;
   bool agedExitRequireEma200;
   double dailyLossPercent;
   double dailySoftLossPercent;
   double dailySoftRiskMultiplier;
   uint dailySoftRiskMask;
   double trailingStartATR;
   double trailingDistanceATR;
   double sweepTrailingStartATR;
   double sweepTrailingDistanceATR;
   double sweepBuyTrailingStartATR;
   double sweepBuyTrailingDistanceATR;
   double sweepBuySecondTrailingStartATR;
   double sweepBuySecondTrailingDistanceATR;
   uint sweepBuySecondTrailingHoursMask;
   double sweepBuySoftTrailingStartATR;
   double sweepBuySoftTrailingDistanceATR;
   double independentEntryATRWeight;
   uint independentEntryATRMask;
   bool independentATRCapOnly;
   double sweepSellTrailingStartATR;
   double sweepSellTrailingDistanceATR;
   double trailingStepATR;
   double breakEvenStartATR;
   double e03E06BreakEvenStartATR;
   double e06BreakEvenStartATR;
   double roundTripCostPerLot;
   bool verbose;
};

struct EntryTerms
{
   double stopATR;
   double targetATR;
   double maxSpreadATR;
   bool sweepRoute;
   double overlapRiskScale;
   double preferredRiskScale;
   double sizingStopATR;
};

struct IndependentPositionPath
{
   ulong id;
   uint setup;
   int side;
   datetime openedAt;
   double open;
   double initialRisk;
   double mfe;
   double mae;
   double spreadATR;
   int concurrent;
   int lastSample;
   double signalATR;
};

bool QuoteWithinSpread(const MqlTick &tick, const double atr, const double maxSpreadATR)
{
   return tick.bid > 0.0 && tick.ask >= tick.bid && tick.ask - tick.bid <= maxSpreadATR * atr;
}

class TesterExecution
{
private:
   CTrade settingsTrade;
   double lastSignalATR;
   ExecutionSettings settings;
   string symbol;
   string reservationKey;
   double tickSize;
   double point;
   int digits;
   ulong trailTicket[TesterIndependentPositionLimit];
   double trailEntryATR[TesterIndependentPositionLimit];
   datetime lastTrailAttempt[TesterIndependentPositionLimit];
   IndependentPositionPath independentPaths[TesterIndependentPositionLimit];
   datetime lastIndependentExitBar;
   int peakIndependentPositions;
   bool sawOppositePositions;
   int independentTrailUpdates;
   ClosedLaneRisk closedLaneRisk;
   ClosedLaneRisk closedSessionRisk[SessionRiskGroups];
   int sessionRiskObservations;
   int laneRiskObservations;
   int laneRiskReducedEntries;
   int dailySoftReducedEntries;
   string comment;
   ulong lastEntryOrder;
   double lastEntryPrice;

   bool UsesLaneRisk(const uint setup, const int side) const
   {
      return (setup & settings.laneRiskMask) != 0 && (settings.laneRiskSide == 0 || side == settings.laneRiskSide);
   }

   bool UsesSessionRisk(const uint setup, const int side) const
   {
      return settings.sessionRiskLookback > 0 && (setup & settings.sessionRiskMask) != 0 &&
             (settings.sessionRiskSide == 0 || side == settings.sessionRiskSide);
   }

   int SessionRiskGroup(const datetime time) const
   {
      return (int)(((long)time / SessionRiskGroupSeconds) % SessionRiskGroups);
   }

   double SweepTrailStart(const bool buy) const
   {
      const double custom = buy ? settings.sweepBuyTrailingStartATR : settings.sweepSellTrailingStartATR;
      return custom > 0.0 ? custom : settings.sweepTrailingStartATR;
   }

   double BrokerDistance(const bool includeFreeze) const
   {
      long distance = SymbolInfoInteger(symbol, SYMBOL_TRADE_STOPS_LEVEL);
      if(includeFreeze)
      {
         const long freeze = SymbolInfoInteger(symbol, SYMBOL_TRADE_FREEZE_LEVEL);
         if(freeze > distance)
            distance = freeze;
      }
      return point * distance + tickSize;
   }

   bool HasExposure() const
   {
      if(PositionSelect(symbol))
         return true;
      for(int i = 0; i < OrdersTotal(); ++i)
         if(OrderGetTicket(i) > 0 && OrderGetString(ORDER_SYMBOL) == symbol)
            return true;
      return false;
   }

   double DailyRiskMultiplier(const datetime now, const uint setupMask) const
   {
      MqlDateTime parts;
      if(!TimeToStruct(now, parts))
         return 0.0;
      parts.hour = 0;
      parts.min = 0;
      parts.sec = 0;
      if(!HistorySelect(StructToTime(parts), now))
         return 0.0;
      double net = 0.0;
      for(int i = 0; i < HistoryDealsTotal(); ++i)
      {
         const ulong deal = HistoryDealGetTicket(i);
         if(deal == 0)
            return 0.0;
         if(HistoryDealGetString(deal, DEAL_SYMBOL) != symbol ||
            (ulong)HistoryDealGetInteger(deal, DEAL_MAGIC) != settings.magic)
            continue;
         net += HistoryDealGetDouble(deal, DEAL_PROFIT) + HistoryDealGetDouble(deal, DEAL_COMMISSION) +
                HistoryDealGetDouble(deal, DEAL_SWAP) + HistoryDealGetDouble(deal, DEAL_FEE);
      }
      const double startingBalance = AccountInfoDouble(ACCOUNT_BALANCE) - net;
      const double softThreshold = (setupMask & settings.dailySoftRiskMask) != 0 ? settings.dailySoftLossPercent : 0.0;
      return DailyEntryRiskMultiplier(startingBalance, net, settings.dailyLossPercent, softThreshold,
                                      settings.dailySoftRiskMultiplier);
   }

   bool AvailableRisk(const int side, const uint setupMask, const double overlapRiskScale, const double atr, const MqlTick &tick,
                      double &budget, bool &addOn) const
   {
      addOn = false;
      budget = AccountInfoDouble(ACCOUNT_EQUITY) * settings.riskPercent / 100.0;
      if(settings.independentPositions)
         return IndependentRisk(side, setupMask, overlapRiskScale, budget);
      if(settings.maxPositions == 1)
         return !HasExposure();

      for(int i = 0; i < OrdersTotal(); ++i)
         if(OrderGetTicket(i) > 0 && OrderGetString(ORDER_SYMBOL) == symbol)
            return false;

      const ENUM_ORDER_TYPE type = side > 0 ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;
      const ENUM_POSITION_TYPE positionType = side > 0 ? POSITION_TYPE_BUY : POSITION_TYPE_SELL;
      const double quote = side > 0 ? tick.bid : tick.ask;
      double occupiedRisk = 0.0;
      int openCount = 0;
      for(int i = PositionsTotal() - 1; i >= 0; --i)
      {
         if(PositionGetTicket(i) == 0 || PositionGetString(POSITION_SYMBOL) != symbol)
            continue;
         ++openCount;
         const double open = PositionGetDouble(POSITION_PRICE_OPEN);
         const double stop = PositionGetDouble(POSITION_SL);
         if(openCount >= settings.maxPositions || !OwnedSelection(settings.magic, symbol) ||
            PositionGetInteger(POSITION_TYPE) != positionType || stop <= 0.0 ||
            side * (quote - open) < settings.addOnMinProfitATR * atr ||
            (settings.addOnRequireProtected && side * (stop - open) < -tickSize * 1e-8))
            return false;
         double atStop = 0.0;
         if(!OrderCalcProfit(type, symbol, PositionGetDouble(POSITION_VOLUME), open, stop, atStop))
            return false;
         occupiedRisk += MathMax(0.0, -atStop);
      }
      addOn = openCount != 0;
      const double share = addOn ? 1.0 - settings.primaryRiskShare : settings.primaryRiskShare;
      budget = MathMin(budget * share, budget - occupiedRisk);
      return budget > 0.0;
   }

   bool IndependentRisk(const int side, const uint setupMask, const double overlapRiskScale, double &budget) const
   {
      for(int i = 0; i < OrdersTotal(); ++i)
         if(OrderGetTicket(i) > 0 && OrderGetString(ORDER_SYMBOL) == symbol &&
            (ulong)OrderGetInteger(ORDER_MAGIC) == settings.magic)
            return false;

      double occupiedRisk = 0.0;
      int openCount = 0;
      int sameSetup = 0;
      int setupLimit = settings.independentMaxPerSetup;
      if(settings.secondaryMaxPerSetup > 0 && (setupMask & settings.secondaryPositionMask) == setupMask)
         setupLimit = setupLimit > 0 ? MathMin(setupLimit, settings.secondaryMaxPerSetup) : settings.secondaryMaxPerSetup;
      for(int i = PositionsTotal() - 1; i >= 0; --i)
      {
         if(PositionGetTicket(i) == 0 || PositionGetString(POSITION_SYMBOL) != symbol ||
            !OwnedSelection(settings.magic, symbol))
            continue;
         const double stop = PositionGetDouble(POSITION_SL);
         if(++openCount >= settings.maxPositions || stop <= 0.0)
            return false;

         const bool buy = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY;
         if(setupLimit > 0 && buy == (side > 0))
         {
            const string positionComment = PositionGetString(POSITION_COMMENT);
            const int maskStart = StringFind(positionComment, " p ");
            if(maskStart >= 0 && (uint)StringToInteger(StringSubstr(positionComment, maskStart + 3)) == setupMask &&
               ++sameSetup >= setupLimit)
               return false;
         }
         const ENUM_ORDER_TYPE type = buy ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;
         double atStop = 0.0;
         if(!OrderCalcProfit(type, symbol, PositionGetDouble(POSITION_VOLUME), PositionGetDouble(POSITION_PRICE_OPEN), stop, atStop))
            return false;
         occupiedRisk += MathMax(0.0, -atStop);
      }
      const double riskCap = (setupMask & settings.priorityRiskMask) == 0 ? budget * (1.0 - settings.priorityRiskReserve) : budget;
      budget = MathMin(budget * settings.independentRiskShare, riskCap - occupiedRisk);
      if(openCount > 0)
         budget *= overlapRiskScale;
      return budget > 0.0;
   }

   double RiskVolume(const ENUM_ORDER_TYPE type, const double price, const double stop, const double budget,
                     const double preferredScale) const
   {
      const double minimum = SymbolInfoDouble(symbol, SYMBOL_VOLUME_MIN);
      const double maximum = SymbolInfoDouble(symbol, SYMBOL_VOLUME_MAX);
      const double step = SymbolInfoDouble(symbol, SYMBOL_VOLUME_STEP);
      if(minimum <= 0.0 || maximum < minimum || step <= 0.0)
         return 0.0;
      double lossAtMinimum = 0.0;
      if(!OrderCalcProfit(type, symbol, minimum, price, stop, lossAtMinimum) || lossAtMinimum >= 0.0)
         return 0.0;

      const double limit = SymbolInfoDouble(symbol, SYMBOL_VOLUME_LIMIT);
      const double maxVolume = limit > 0.0 ? MathMin(limit, maximum) : maximum;
      const double affordable = budget * minimum / -lossAtMinimum;
      return RiskLimitedVolume(affordable, minimum, maxVolume, step, preferredScale);
   }

   bool Reserve(const datetime bar)
   {
      double previous = 0.0;
      if(!GlobalVariableGet(reservationKey, previous) ||
         (previous > 0.0 && bar - (datetime)previous <= (long)settings.cooldownBars * 60))
         return false;
      if(!GlobalVariableSetOnCondition(reservationKey, (double)bar, previous))
         return false;
      GlobalVariablesFlush();
      return true;
   }

public:
   bool Configure(const string chartSymbol, const ExecutionSettings &config, const string version)
   {
      if(!ExecutionAllowed())
         return false;
      symbol = chartSymbol;
      settings = config;
      comment = "SP500ema " + version;
      tickSize = SymbolInfoDouble(symbol, SYMBOL_TRADE_TICK_SIZE);
      point = SymbolInfoDouble(symbol, SYMBOL_POINT);
      digits = (int)SymbolInfoInteger(symbol, SYMBOL_DIGITS);
      if(tickSize <= 0.0 || point <= 0.0 || digits < 0)
         return false;
      if((settings.independentPositions || settings.maxPositions > 1) &&
         AccountInfoInteger(ACCOUNT_MARGIN_MODE) != ACCOUNT_MARGIN_MODE_RETAIL_HEDGING)
         return false;
      if(settings.limitEntryATR > 0.0 &&
         ((SymbolInfoInteger(symbol, SYMBOL_ORDER_MODE) & SYMBOL_ORDER_LIMIT) == 0 ||
          (SymbolInfoInteger(symbol, SYMBOL_EXPIRATION_MODE) & SYMBOL_EXPIRATION_SPECIFIED) == 0))
      {
         Print("SP500ema INIT_INVALID Symbol must support limit orders with a specified expiration.");
         return false;
      }
      reservationKey = StringFormat("SP500ema:%I64d:%I64u:%s", AccountInfoInteger(ACCOUNT_LOGIN), settings.magic, symbol);
      if(!GlobalVariableCheck(reservationKey) && GlobalVariableSet(reservationKey, 0.0) == 0)
         return false;
      settingsTrade.SetExpertMagicNumber(settings.magic);
      settingsTrade.SetDeviationInPoints(settings.deviationPoints);
      settingsTrade.SetAsyncMode(false);
      ArrayInitialize(trailTicket, 0);
      ArrayInitialize(trailEntryATR, 0.0);
      ArrayInitialize(lastTrailAttempt, 0);
      for(int slot = 0; slot < TesterIndependentPositionLimit; ++slot)
         ZeroMemory(independentPaths[slot]);
      lastIndependentExitBar = 0;
      peakIndependentPositions = 0;
      sawOppositePositions = false;
      independentTrailUpdates = 0;
      closedLaneRisk.Reset(settings.laneRiskLookback);
      for(int group = 0; group < SessionRiskGroups; ++group)
         closedSessionRisk[group].Reset(settings.sessionRiskLookback);
      sessionRiskObservations = 0;
      laneRiskObservations = 0;
      laneRiskReducedEntries = 0;
      dailySoftReducedEntries = 0;
      lastEntryOrder = 0;
      return settingsTrade.SetTypeFillingBySymbol(symbol);
   }

   ulong LastEntryOrder() const
   {
      return lastEntryOrder;
   }

   double LastEntryPrice() const
   {
      return lastEntryPrice;
   }

   void ObserveClosedDeal(const ulong deal)
   {
      if((settings.laneRiskLookback == 0 && settings.sessionRiskLookback == 0) || !HistoryDealSelect(deal) ||
         HistoryDealGetString(deal, DEAL_SYMBOL) != symbol)
         return;
      const long direction = HistoryDealGetInteger(deal, DEAL_ENTRY);
      if(direction != DEAL_ENTRY_OUT && direction != DEAL_ENTRY_OUT_BY)
         return;
      const ulong id = (ulong)HistoryDealGetInteger(deal, DEAL_POSITION_ID);
      if(id == 0 || !HistorySelectByPosition(id))
         return;

      double opened = 0.0, closed = 0.0, net = 0.0;
      ulong finalExit = 0;
      int lane = -1;
      int session = -1;
      bool trackLane = false;
      for(int i = 0; i < HistoryDealsTotal(); ++i)
      {
         const ulong item = HistoryDealGetTicket(i);
         if(item == 0)
            return;
         const long entry = HistoryDealGetInteger(item, DEAL_ENTRY);
         const long type = HistoryDealGetInteger(item, DEAL_TYPE);
         const double volume = HistoryDealGetDouble(item, DEAL_VOLUME);
         if((type == DEAL_TYPE_BUY || type == DEAL_TYPE_SELL) && entry == DEAL_ENTRY_IN)
         {
            if(opened == 0.0)
            {
               if((ulong)HistoryDealGetInteger(item, DEAL_MAGIC) != settings.magic)
                  return;
               const string note = HistoryDealGetString(item, DEAL_COMMENT);
               const int start = StringFind(note, " p ");
               const uint setup = start < 0 ? 0 : (uint)StringToInteger(StringSubstr(note, start + 3));
               const int side = type == DEAL_TYPE_BUY ? 1 : -1;
               trackLane = settings.laneRiskLookback > 0 && UsesLaneRisk(setup, side);
               if(UsesSessionRisk(setup, side))
                  session = SessionRiskGroup((datetime)HistoryDealGetInteger(item, DEAL_TIME));
               if(!trackLane && session < 0)
                  return;
               lane = LaneRiskIndex(setup, side);
            }
            opened += volume;
         }
         else if((type == DEAL_TYPE_BUY || type == DEAL_TYPE_SELL) && (entry == DEAL_ENTRY_OUT || entry == DEAL_ENTRY_OUT_BY))
         {
            closed += volume;
            finalExit = item;
         }
         net += HistoryDealGetDouble(item, DEAL_PROFIT) + HistoryDealGetDouble(item, DEAL_COMMISSION) +
                HistoryDealGetDouble(item, DEAL_SWAP) + HistoryDealGetDouble(item, DEAL_FEE);
      }
      if(finalExit != deal || opened <= 0.0 || MathAbs(opened - closed) >= 1e-8)
         return;
      if(trackLane && closedLaneRisk.Record(lane, net / opened))
         ++laneRiskObservations;
      if(session >= 0 && closedSessionRisk[session].Record(lane, net / opened))
         ++sessionRiskObservations;
   }

   // Rebuild from the broker ledger after reconnects and deal batches. An
   // OnTradeTransaction callback can arrive before the complete fill chain.
   bool ReconcileDemo(datetime &lastSweep)
   {
      if(!demoReady || !ExecutionAllowed() || !HistorySelect(demoStart,TimeCurrent())) return false;
      ulong deals[];
      const int n = HistoryDealsTotal();
      if(ArrayResize(deals,n) != n) return false;
      int used = 0;
      for(int i=0; i<n; ++i)
      {
         const ulong id = HistoryDealGetTicket(i);
         if(!id) return false;
         if(HistoryDealGetInteger(id,DEAL_MAGIC) != (long)settings.magic ||
            HistoryDealGetString(id,DEAL_SYMBOL) != symbol) continue;
         if(HistoryDealGetInteger(id,DEAL_ENTRY) == DEAL_ENTRY_IN)
         {
            const string note = HistoryDealGetString(id,DEAL_COMMENT);
            if(!DemoNote(note)) return false;
            if(HistoryDealGetInteger(id,DEAL_TYPE) == DEAL_TYPE_BUY &&
               (uint)StringToInteger(StringSubstr(note,StringFind(note," p ")+3)) == SETUP_SWEEP)
               lastSweep = (datetime)(HistoryDealGetInteger(id,DEAL_TIME)/60*60);
         }
         deals[used++] = id;
      }
      const int file = FileOpen("SP500ema-1096-deals.csv",FILE_WRITE|FILE_CSV|FILE_ANSI|FILE_SHARE_READ,',');
      if(file == INVALID_HANDLE) return false;
      FileWrite(file,"server_time","deal","position","entry","type","volume","price","profit","commission","swap","fee","comment");
      for(int i=0; i<used; ++i)
      {
         const ulong id=deals[i];
         FileWrite(file,TimeToString((datetime)HistoryDealGetInteger(id,DEAL_TIME),TIME_DATE|TIME_SECONDS),id,
                   HistoryDealGetInteger(id,DEAL_POSITION_ID),HistoryDealGetInteger(id,DEAL_ENTRY),
                   HistoryDealGetInteger(id,DEAL_TYPE),HistoryDealGetDouble(id,DEAL_VOLUME),
                   HistoryDealGetDouble(id,DEAL_PRICE),HistoryDealGetDouble(id,DEAL_PROFIT),
                   HistoryDealGetDouble(id,DEAL_COMMISSION),HistoryDealGetDouble(id,DEAL_SWAP),
                   HistoryDealGetDouble(id,DEAL_FEE),HistoryDealGetString(id,DEAL_COMMENT));
      }
      FileClose(file);
      closedLaneRisk.Reset(settings.laneRiskLookback);
      for(int group=0; group<SessionRiskGroups; ++group)
         closedSessionRisk[group].Reset(settings.sessionRiskLookback);
      laneRiskObservations=0;
      sessionRiskObservations=0;
      for(int i=0; i<used; ++i)
      {
         ObserveClosedDeal(deals[i]);
         RC10Observe(deals[i],symbol,settings.magic);
      }
      PrintFormat("SP500ema DEMO reconciled deals=%d lane=%d session=%d",used,laneRiskObservations,sessionRiskObservations);
      return true;
   }

   string Enter(const int side, const datetime bar, const double atr, const MqlTick &tick,
                const string signalId, const EntryTerms &terms,
                const uint setupMask, const bool addOnAllowed, const double primaryRiskScale,
                const double fixedTarget = 0.0, const double minimumRewardRisk = 0.0,
                const double fixedStop = 0.0)
   {
      lastEntryOrder = 0;
      lastEntryPrice = 0.0;
      if(!ExecutionAllowed() || !MQLInfoInteger(MQL_TRADE_ALLOWED) ||
         !TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) || !AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) ||
         !AccountInfoInteger(ACCOUNT_TRADE_EXPERT))
         return "TRADE_DISABLED";

      const long tradeMode = SymbolInfoInteger(symbol, SYMBOL_TRADE_MODE);
      if(tradeMode != SYMBOL_TRADE_MODE_FULL &&
         !(side > 0 && tradeMode == SYMBOL_TRADE_MODE_LONGONLY) &&
         !(side < 0 && tradeMode == SYMBOL_TRADE_MODE_SHORTONLY))
         return "SYMBOL_DIRECTION_DISABLED";
      const long orderMode = SymbolInfoInteger(symbol, SYMBOL_ORDER_MODE);
      if((orderMode & SYMBOL_ORDER_MARKET) == 0 || (orderMode & SYMBOL_ORDER_SL) == 0 ||
         (orderMode & SYMBOL_ORDER_TP) == 0)
         return "ORDER_MODE_UNSUPPORTED";
      if(!QuoteWithinSpread(tick, atr, terms.maxSpreadATR))
         return "SPREAD_OR_QUOTE";
      double riskBudget = 0.0;
      bool addOn = false;
      if(!AvailableRisk(side, setupMask, terms.overlapRiskScale, atr, tick, riskBudget, addOn))
         return "EXISTING_EXPOSURE";
      if(addOn && (!addOnAllowed || (settings.addOnMaxSpreadATR > 0.0 && tick.ask - tick.bid > settings.addOnMaxSpreadATR * atr)))
         return "FILTERED_BY_ADD_ON_RULES";
      if(!addOn)
         riskBudget *= primaryRiskScale;
      const double recentRisk = UsesLaneRisk(setupMask, side) ?
                                closedLaneRisk.Multiplier(LaneRiskIndex(setupMask, side), settings.laneRiskMinimumPF,
                                                          settings.laneRiskMultiplier) : 1.0;
      riskBudget *= recentRisk;
      const double dailyRisk = DailyRiskMultiplier(tick.time, setupMask);
      if(dailyRisk <= 0.0)
         return "DAILY_LOSS_OR_HISTORY";
      riskBudget *= dailyRisk;

      const bool buy = side > 0;
      const ENUM_ORDER_TYPE type = buy ? ORDER_TYPE_BUY : ORDER_TYPE_SELL;
      const double distance = BrokerDistance(false);
      const bool useLimit = settings.limitEntryATR > 0.0;
      const double quote = buy ? tick.ask : tick.bid;
      const double price = useLimit ? LimitEntryPrice(side, quote, settings.limitEntryATR * atr, distance, tickSize, digits) : quote;
      const double stopBase = quote - side * terms.stopATR * atr;
      const double targetATR = addOn && settings.addOnTargetATR > 0.0 ? settings.addOnTargetATR : terms.targetATR;
      const double targetBase = quote + side * targetATR * atr;
      const double stop = fixedStop > 0.0 ? RoundToTick(fixedStop, tickSize, digits, !buy) :
                          RoundToTick(buy ? MathMin(stopBase, tick.bid - distance) :
                                            MathMax(stopBase, tick.ask + distance), tickSize, digits, !buy);
      const double target = fixedTarget > 0.0 ? RoundToTick(fixedTarget, tickSize, digits, !buy) :
                            RoundToTick(buy ? MathMax(targetBase, tick.bid + distance) :
                                             MathMin(targetBase, tick.ask - distance), tickSize, digits, buy);
      if(stop <= 0.0 || target <= 0.0)
         return "INVALID_PROTECTION";
      if(useLimit && (side * (price - stop) < distance || side * (target - price) < distance))
         return "INVALID_LIMIT_PROTECTION";
      if(fixedStop > 0.0 && side * ((buy ? tick.bid : tick.ask) - stop) < distance)
         return "INVALID_PB23_STRUCTURE_SL";
      if(fixedTarget > 0.0 && side * (target - price) < distance)
         return "INVALID_EMA_RANGE_TARGET";
      const double adversePrice = AdverseEntryPrice(side, price, settings.deviationPoints, point);
      if(adversePrice <= 0.0 || !MathIsValidNumber(adversePrice))
         return "INVALID_RISK_PRICE";
      const double sizingStop = addOn ? stop : ConservativeSizingStop(side, quote, stop, terms.sizingStopATR * atr, tickSize, digits);
      double preferredScale = addOn ? 1.0 : terms.preferredRiskScale;
      if(!addOn && UsesSessionRisk(setupMask, side))
         preferredScale *= closedSessionRisk[SessionRiskGroup(tick.time)].Multiplier(LaneRiskIndex(setupMask, side),
                                                                                     settings.sessionRiskMinimumPF,
                                                                                     settings.sessionRiskPreferredScale);
      const double volume = RiskVolume(type, adversePrice, sizingStop, riskBudget, preferredScale);
      if(volume <= 0.0)
         return "VOLUME_BELOW_RISK_LIMIT";
      if(minimumRewardRisk > 0.0)
      {
         double expectedGain = 0.0, expectedLoss = 0.0;
         if(!OrderCalcProfit(type, symbol, volume, price, target, expectedGain) ||
            !OrderCalcProfit(type, symbol, volume, price, stop, expectedLoss))
            return "REWARD_RISK_CALC_FAILED";
         const double cost = volume * settings.roundTripCostPerLot;
         const double risk = cost - expectedLoss;
         if(risk <= 0.0 || expectedGain - cost < minimumRewardRisk * risk)
            return "FILTERED_BY_NET_REWARD_RISK";
      }
      double margin = 0.0;
      if(!OrderCalcMargin(type, symbol, volume, price, margin) || margin > AccountInfoDouble(ACCOUNT_MARGIN_FREE))
         return "INSUFFICIENT_MARGIN";
      if(!DemoCanEnter(settings.maxPositions))
         return "DEMO_ENTRY_PAUSED";
      if(!Reserve(bar))
         return "DUPLICATE_OR_COOLDOWN";

      const bool softTrail = terms.sweepRoute && buy && dailyRisk < 1.0 && settings.sweepBuySoftTrailingStartATR > 0.0;
      const bool routedTrail = terms.sweepRoute &&
                               (SweepTrailStart(buy) > 0.0 || (buy && settings.sweepBuySecondTrailingStartATR > 0.0));
      const string routeComment = softTrail ? comment + " SWF" : (routedTrail ? comment + " SW" : comment);
      const string entryComment = StringFormat("%s%s%u", routeComment, addOn ? " addon " : " p ", setupMask);
      if(!ExecutionAllowed()) return "TRADE_DISABLED";
      bool sent = false;
      if(useLimit)
      {
         const datetime expiry = (datetime)((long)tick.time + (long)settings.limitExpiryMinutes * 60);
         settingsTrade.SetTypeFilling(ORDER_FILLING_RETURN);
         sent = buy ? settingsTrade.BuyLimit(volume, price, symbol, stop, target, ORDER_TIME_SPECIFIED, expiry, entryComment) :
                      settingsTrade.SellLimit(volume, price, symbol, stop, target, ORDER_TIME_SPECIFIED, expiry, entryComment);
         settingsTrade.SetTypeFillingBySymbol(symbol);
      }
      else
      {
         sent = buy ? settingsTrade.Buy(volume, symbol, price, stop, target, entryComment) :
                      settingsTrade.Sell(volume, symbol, price, stop, target, entryComment);
      }
      const uint retcode = settingsTrade.ResultRetcode();
      if(demoReady)
      {
         demoReconcile = true;
         if(retcode != TRADE_RETCODE_DONE && retcode != TRADE_RETCODE_DONE_PARTIAL)
         {
            GlobalVariableSet(demoKey+"pause",1);
            GlobalVariablesFlush();
            PrintFormat("SP500ema DEMO entry paused for reconciliation retcode=%u",retcode);
         }
      }
      if(recentRisk < 1.0 && sent && (retcode == TRADE_RETCODE_DONE || retcode == TRADE_RETCODE_DONE_PARTIAL ||
                                     retcode == TRADE_RETCODE_PLACED))
         ++laneRiskReducedEntries;
      if(dailyRisk < 1.0 && sent && settingsTrade.ResultDeal() != 0 &&
         (retcode == TRADE_RETCODE_DONE || retcode == TRADE_RETCODE_DONE_PARTIAL))
         ++dailySoftReducedEntries;
      lastEntryOrder = settingsTrade.ResultOrder();
      lastSignalATR=atr;
      lastEntryPrice = price;
      if(sent && lastEntryOrder == 0 && settingsTrade.ResultDeal() != 0)
         lastEntryOrder = (ulong)HistoryDealGetInteger(settingsTrade.ResultDeal(), DEAL_ORDER);
      if(settings.verbose)
         PrintFormat("SP500ema EXECUTION id=%s sent=%s retcode=%u deal=%I64u order=%I64u volume=%.8f sl=%.*f tp=%.*f exposure=%s",
                     signalId, sent ? "yes" : "no", retcode, settingsTrade.ResultDeal(), settingsTrade.ResultOrder(),
                     volume, digits, stop, digits, target, HasExposure() ? "yes" : "no");
      if(sent && (retcode == TRADE_RETCODE_DONE || retcode == TRADE_RETCODE_DONE_PARTIAL))
         return settingsTrade.ResultDeal() != 0 || (settings.maxPositions == 1 && HasExposure()) ? "FILLED_OR_PARTIAL" : "RECONCILE_FILL";
      return sent && retcode == TRADE_RETCODE_PLACED ? "PLACED" : "REQUEST_NOT_CONFIRMED";
   }

   bool ExitOnEma(const datetime currentBar, const double close, const double ema, const double band)
   {
      if(!ExecutionAllowed() || !PositionSelect(symbol) ||
         !OwnedSelection(settings.magic, symbol) ||
         (datetime)PositionGetInteger(POSITION_TIME) >= currentBar)
         return false;

      const int side = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? 1 : -1;
      if(!EmaProtectionBroken(side, close, ema, band))
         return false;
      return ClosePosition((ulong)PositionGetInteger(POSITION_TICKET), "EMA_EXIT");
   }

   bool ExitAged(const datetime currentBar, const MqlTick &tick, const double atr, const int ema200Side)
   {
      if(!ExecutionAllowed() || settings.agedExitMinutes <= 0 || atr <= 0.0 ||
         tick.bid <= 0.0 || tick.ask < tick.bid)
         return false;

      bool attempted = false;
      for(int i = PositionsTotal() - 1; i >= 0; --i)
      {
         const ulong ticket = PositionGetTicket(i);
         if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != symbol ||
            !OwnedSelection(settings.magic, symbol) ||
            currentBar - PositionGetInteger(POSITION_TIME) < (long)settings.agedExitMinutes * 60)
            continue;

         const int side = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? 1 : -1;
         if(settings.agedExitRequireEma200 && ema200Side != -side)
            continue;
         const double quote = side > 0 ? tick.bid : tick.ask;
         const double adverse = side * (PositionGetDouble(POSITION_PRICE_OPEN) - quote);
         if(settings.agedExitMinAdverseATR >= 0.0 && adverse < settings.agedExitMinAdverseATR * atr)
            continue;
         if(ClosePosition(ticket, "AGED_EXIT"))
            attempted = true;
      }
      return attempted;
   }

   bool ClosePosition(const ulong ticket, const string label)
   {
      if(!ExecutionAllowed() || ticket == 0 || !PositionSelectByTicket(ticket) ||
         PositionGetString(POSITION_SYMBOL) != symbol || !OwnedSelection(settings.magic, symbol))
         return false;

      const bool sent = settingsTrade.PositionClose(ticket);
      const uint retcode = settingsTrade.ResultRetcode();
      const bool closed = !PositionSelectByTicket(ticket);
      PrintFormat("SP500ema %s ticket=%I64u sent=%s retcode=%u closed=%s",
                  label, ticket, sent ? "yes" : "no", retcode, closed ? "yes" : "no");
      // A same-bar entry is suppressed even when the broker has not confirmed the close.
      return true;
   }

private:
   void ReportIndependentPath(const int slot)
   {
      const IndependentPositionPath path = independentPaths[slot];
      if(settings.independentLogPaths && path.id != 0 && path.initialRisk > 0.0)
         PrintFormat("SP500ema INDEPENDENT_PATH id=%I64u opened_at=%I64d mfe_r=%.8f mae_r=%.8f spread_atr=%.8f concurrent=%d",
                     path.id, (long)path.openedAt, path.mfe / path.initialRisk, path.mae / path.initialRisk,
                     path.spreadATR, path.concurrent);
      ZeroMemory(independentPaths[slot]);
   }

   void ObserveIndependentPath(const int slot, const MqlTick &tick, const double atr, const int concurrent)
   {
      if(!settings.independentLogPaths && !HasIndependentBarExit() && (InpRC2Rules & (RC5_FLEX|RC5_WIDE))==0)
         return;
      if(independentPaths[slot].id == 0)
      {
         const string positionComment = PositionGetString(POSITION_COMMENT);
         const int start = StringFind(positionComment, " p ");
         independentPaths[slot].id = (ulong)PositionGetInteger(POSITION_IDENTIFIER);
         if(lastEntryOrder==independentPaths[slot].id)
            independentPaths[slot].signalATR=lastSignalATR;
         independentPaths[slot].setup = start < 0 ? 0 : (uint)StringToInteger(StringSubstr(positionComment, start + 3));
         independentPaths[slot].side = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY ? 1 : -1;
         independentPaths[slot].openedAt = (datetime)PositionGetInteger(POSITION_TIME);
         independentPaths[slot].open = PositionGetDouble(POSITION_PRICE_OPEN);
         const double stop = PositionGetDouble(POSITION_SL);
         independentPaths[slot].initialRisk = stop > 0.0 ? independentPaths[slot].side * (independentPaths[slot].open - stop) : 0.0;
         if(demoReady)
         {
            const string key=demoKey+(string)independentPaths[slot].id;
            double original=0.0;
            if(GlobalVariableGet(key+".risk",original))
               independentPaths[slot].initialRisk=original;
            else if(independentPaths[slot].initialRisk>0)
               GlobalVariableSet(key+".risk",independentPaths[slot].initialRisk);
            if(GlobalVariableCheck(key+".mfe")) independentPaths[slot].mfe=GlobalVariableGet(key+".mfe");
         }
         independentPaths[slot].spreadATR = (tick.ask - tick.bid) / atr;
         independentPaths[slot].concurrent = concurrent;
         if(settings.independentLogPaths)
            PrintFormat("RC2 OPEN id=%I64u fill=%.5f sl=%.5f lots=%.5f",independentPaths[slot].id,
                        independentPaths[slot].open,stop,PositionGetDouble(POSITION_VOLUME));
      }
      const int side = independentPaths[slot].side;
      const double move = side * ((side > 0 ? tick.bid : tick.ask) - independentPaths[slot].open);
      if(demoReady && move > independentPaths[slot].mfe)
         GlobalVariableSet(demoKey+(string)independentPaths[slot].id+".mfe",move);
      independentPaths[slot].mfe = MathMax(independentPaths[slot].mfe, move);
      independentPaths[slot].mae = MathMax(independentPaths[slot].mae, -move);
      if(settings.independentLogPaths && independentPaths[slot].initialRisk>0)
      {
         const int minute=(int)((tick.time-independentPaths[slot].openedAt)/60);
         if(minute>independentPaths[slot].lastSample && (minute<=3 || minute==5))
         {
            independentPaths[slot].lastSample=minute;
            const double risk=independentPaths[slot].initialRisk;
            PrintFormat("RC2 SAMPLE id=%I64u minute=%d elapsed=%I64d mfe=%.6f mae=%.6f move=%.6f",
                        independentPaths[slot].id,minute,(long)(tick.time-independentPaths[slot].openedAt),
                        independentPaths[slot].mfe/risk,independentPaths[slot].mae/risk,move/risk);
         }
      }
   }

   void TrailSelected(const MqlTick &tick, const double atr, const int slot, const int referenceATRHandle = INVALID_HANDLE)
   {
      const ulong ticket = (ulong)PositionGetInteger(POSITION_TICKET);
      const double oldStop = PositionGetDouble(POSITION_SL);
      if(ticket == 0 || oldStop <= 0.0 || !OwnedSelection(settings.magic, symbol) ||
         (tick.time == lastTrailAttempt[slot] && (settings.maxPositions == 1 || ticket == trailTicket[slot])))
         return;
      const bool buy = PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY;
      const int side = buy ? 1 : -1;
      const double price = buy ? tick.bid : tick.ask;
      const double open = PositionGetDouble(POSITION_PRICE_OPEN);
      const double brokerDistance = BrokerDistance(true);
      const double sweepStart = SweepTrailStart(buy);
      const string note = PositionGetString(POSITION_COMMENT);
      if(settings.independentEntryATRWeight > 0.0 && referenceATRHandle != INVALID_HANDLE && trailEntryATR[slot] == 0.0)
      {
         const int start = StringFind(note, " p ");
         const uint setup = start >= 0 ? (uint)StringToInteger(StringSubstr(note, start + 3)) : 0;
         if((setup & settings.independentEntryATRMask) == 0)
            trailEntryATR[slot] = -1.0;
         else
         {
            const int openedBar = iBarShift(symbol, PERIOD_M1, (datetime)PositionGetInteger(POSITION_TIME), false);
            double value[1];
            if(openedBar >= 0 && CopyBuffer(referenceATRHandle, 0, openedBar + 1, 1, value) == 1 &&
               value[0] > 0.0 && MathIsValidNumber(value[0]) && value[0] != EMPTY_VALUE)
               trailEntryATR[slot] = value[0];
         }
      }
      const double trailATR = TrailingReferenceATR(atr, trailEntryATR[slot], settings.independentEntryATRWeight,
                                                  settings.independentATRCapOnly);
      const bool softTrail = buy && settings.sweepBuySoftTrailingStartATR > 0.0 && StringFind(note, " SWF ") >= 0;
      const bool sweepRoute = StringFind(note, " SW") >= 0;
      const double customDistance = buy ? settings.sweepBuyTrailingDistanceATR : settings.sweepSellTrailingDistanceATR;
      const double sweepDistance = customDistance > 0.0 ? customDistance : settings.sweepTrailingDistanceATR;
      double startATR = settings.trailingStartATR, distanceATR = settings.trailingDistanceATR;
      if(sweepRoute && sweepStart > 0.0)
      {
         startATR = sweepStart;
         distanceATR = RC5Distance(InpRC2Rules,independentPaths[slot].setup,side,
                                  independentPaths[slot].spreadATR,sweepDistance);
      }
      if(sweepRoute && buy && settings.sweepBuySecondTrailingStartATR > 0.0)
      {
         const int openedHour = (int)((long)PositionGetInteger(POSITION_TIME) / 3600 % 24);
         const uint hours = settings.sweepBuySecondTrailingHoursMask;
         if(hours == 0 || (hours & ((uint)1 << openedHour)) != 0)
         {
            startATR = settings.sweepBuySecondTrailingStartATR;
            distanceATR = settings.sweepBuySecondTrailingDistanceATR;
         }
      }
      if(softTrail)
      {
         startATR = settings.sweepBuySoftTrailingStartATR;
         distanceATR = settings.sweepBuySoftTrailingDistanceATR;
      }
      const double distance = MathMax(distanceATR * trailATR, brokerDistance);
      double stop = 0.0;
      const bool hasTrail = CalculateTrailingStop(side, price, open, oldStop, startATR * trailATR, distance,
                                                   settings.trailingStepATR * trailATR, tickSize, digits, stop);
      double breakEvenStartATR = settings.breakEvenStartATR;
      if(settings.e03E06BreakEvenStartATR > 0.0 || settings.e06BreakEvenStartATR >= 0.0)
      {
         const int start = StringFind(note, " p ");
         const uint setup = start >= 0 ? (uint)StringToInteger(StringSubstr(note, start + 3)) : 0;
         if((setup & (SETUP_E03 | SETUP_E06)) != 0)
         {
            if(settings.e03E06BreakEvenStartATR > 0.0)
               breakEvenStartATR = settings.e03E06BreakEvenStartATR;
            if((setup & SETUP_E06) != 0 && settings.e06BreakEvenStartATR >= 0.0)
               breakEvenStartATR = settings.e06BreakEvenStartATR;
         }
      }
      double breakEven = 0.0;
      if(RC2Protect(InpRC2Rules,independentPaths[slot].setup,side))
         breakEvenStartATR=0.50;
      breakEvenStartATR=RC4Protect(InpRC2Rules,independentPaths[slot].setup,side,breakEvenStartATR);
      breakEvenStartATR=RC6BreakEven(InpRC2Rules,independentPaths[slot].setup,side,breakEvenStartATR);
      breakEvenStartATR=RC7BreakEven(InpRC7Rules,independentPaths[slot].setup,side,breakEvenStartATR);
      const double trigger=RC14BreakEven(InpRC14Rules,independentPaths[slot].setup,side,
                                        independentPaths[slot].signalATR,breakEvenStartATR*atr);
      const bool hasBreakEven = trigger > 0.0 &&
                                CalculateBreakEvenStop(side, price, open, oldStop, trigger,
                                                       brokerDistance, tickSize, digits, breakEven);
      if(!hasTrail && !hasBreakEven)
         return;
      if(hasBreakEven && (!hasTrail || side * (breakEven - stop) > 0.0))
         stop = breakEven;

      const double target = PositionGetDouble(POSITION_TP);
      trailTicket[slot] = ticket;
      lastTrailAttempt[slot] = tick.time;
      if(!ExecutionAllowed() || !PositionSelectByTicket(ticket) || !OwnedSelection(settings.magic,symbol) ||
         PositionGetDouble(POSITION_SL) != oldStop || PositionGetDouble(POSITION_TP) != target) return;
      const bool sent = settingsTrade.PositionModify(ticket, stop, target);
      const uint retcode = settingsTrade.ResultRetcode();
      const bool found = PositionSelectByTicket(ticket);
      const double actual = found ? PositionGetDouble(POSITION_SL) : 0.0;
      const bool verified = sent && retcode == TRADE_RETCODE_DONE && found && MathAbs(actual - stop) < 0.5 * tickSize;
      if(settings.independentPositions && verified)
         ++independentTrailUpdates;
      if(settings.verbose)
         PrintFormat("SP500ema TRAIL ticket=%I64u sent=%s retcode=%u old=%.*f proposed=%.*f actual=%.*f verified=%s",
                     ticket, sent ? "yes" : "no", retcode, digits, oldStop, digits, stop, digits, actual,
                     verified ? "yes" : "no");
   }

   int IndependentTrailSlot(const ulong ticket)
   {
      int available = -1;
      for(int slot = 0; slot < settings.maxPositions; ++slot)
      {
         if(trailTicket[slot] == ticket)
            return slot;
         if(trailTicket[slot] == 0 && available < 0)
            available = slot;
      }
      if(available >= 0)
      {
         trailTicket[available] = ticket;
         trailEntryATR[available] = 0.0;
         lastTrailAttempt[available] = 0;
      }
      return available;
   }

   bool HasIndependentBarExit() const
   {
      return (InpRC13Rules & RC13_SNAP)!=0 || (InpRC12Rules & RC12_BRAKE)!=0 || (InpRC2Rules & (RC_B2|RC_C2|RC3_GIVEBACK|RC4_REJECT|RC4_FAIL|RC4_FADE|RC6_STALL))!=0 || settings.independentExit.minutes > 0 || settings.sweepBuyExit.minutes > 0 ||
             settings.e01SellExit.minutes > 0 || settings.emaFailureMask != 0;
   }

   bool ShouldExitStalled(const IndependentPositionPath &path, const IndependentStallRule &rule,
                          const MqlTick &tick, const double close, const double ema, const double atr) const
   {
      if(rule.minutes <= 0 || path.setup != rule.setup || (rule.side != 0 && rule.side != path.side) ||
         tick.time - path.openedAt < (long)rule.minutes * 60 || path.mfe >= rule.maxMfeR * path.initialRisk)
         return false;
      const int entryHour = (int)((long)path.openedAt / 3600 % 24);
      if(rule.hoursMask != 0 && (rule.hoursMask & ((uint)1 << entryHour)) == 0)
         return false;
      const double quote = path.side > 0 ? tick.bid : tick.ask;
      if(quote <= 0.0 || path.side * (path.open - quote) < rule.minAdverseR * path.initialRisk)
         return false;
      return rule.emaBandATR < 0.0 || EmaProtectionBroken(path.side, close, ema, rule.emaBandATR * atr);
   }

   bool ShouldExitEmaFailure(const IndependentPositionPath &path, const MqlTick &tick,
                             const SignalBar &current, const SignalBar &previous) const
   {
      if((path.setup & settings.emaFailureMask) == 0 ||
         (!settings.emaFailureContains && (path.setup & (path.setup - 1)) != 0) ||
         (settings.emaFailureSide != 0 && path.side != settings.emaFailureSide) ||
         current.time - previous.time != 60 || current.time + 60 <= path.openedAt)
         return false;
      const double currentEma = settings.emaFailureUseEma200 ? current.ema200 : current.ema23;
      const double currentDepth = path.side * (currentEma - current.close);
      const double band = settings.emaFailureBandATR * previous.atr;
      const double quote = path.side > 0 ? tick.bid : tick.ask;
      if(currentDepth <= band || quote <= 0.0 ||
         path.side * (path.open - quote) < settings.emaFailureAdverseATR * previous.atr)
         return false;
      if(settings.emaFailureCloses == 1)
         return true;
      const double previousEma = settings.emaFailureUseEma200 ? previous.ema200 : previous.ema23;
      const double previousDepth = path.side * (previousEma - previous.close);
      return previous.time + 60 > path.openedAt && previousDepth > band && currentDepth > previousDepth;
   }

public:
   void ExitIndependentOnBar(const datetime bar, const MqlTick &tick, const SignalBar &current, const SignalBar &previous)
   {
      if(!settings.independentPositions || lastIndependentExitBar == bar || !HasIndependentBarExit())
         return;
      lastIndependentExitBar = bar;
      for(int slot = 0; slot < settings.maxPositions; ++slot)
      {
         const IndependentPositionPath path = independentPaths[slot];
         const ulong ticket = trailTicket[slot];
         if(ticket == 0 || path.id == 0 || path.initialRisk <= 0.0)
            continue;
         const double loss=path.side==1 ? path.open-tick.bid : tick.ask-path.open;
         if(tick.bid>0 && current.time-previous.time==60 && path.openedAt>=current.time &&
            path.openedAt<bar && previous.ema23>0 && RC13Snap(InpRC13Rules,path.setup,path.side,
            tick.time-path.openedAt,path.signalATR,path.open-previous.ema23,loss,path.mfe))
            ClosePosition(ticket,"RC13_SNAP_EXIT");
         else if(tick.bid>0 && RC12Brake(InpRC12Rules,path.setup,path.side,tick.time-path.openedAt,path.signalATR,loss,path.mfe))
            ClosePosition(ticket,"RC12_BRAKE_EXIT");
         else if(RC8Guard(InpRC8Rules,path.setup,path.side,tick.time-path.openedAt,path.initialRisk,loss))
            ClosePosition(ticket,"RC8_GUARD_EXIT");
         else if(RC6Stalled(InpRC2Rules,path.setup,path.side,tick.time-path.openedAt,path.signalATR,loss,path.mfe))
            ClosePosition(ticket,"RC6_STALL_EXIT");
         else if(RC4Exit(InpRC2Rules,path.setup,path.side,tick.time-path.openedAt,path.signalATR,loss,path.mfe))
            ClosePosition(ticket,"RC4_EARLY_EXIT");
         else if(RC3FailedRecovery(InpRC2Rules,path.setup,path.side,path.signalATR,path.mfe,
                              path.open,tick.ask,current.close,current.ema23,current.ema200))
            ClosePosition(ticket,"RC3_GIVEBACK_EXIT");
         else if(RC2Exit(InpRC2Rules,path.setup,path.side,path.openedAt,path.open,tick.ask,current,previous))
            ClosePosition(ticket, "RC2_EMA23_EXIT");
         else if(ShouldExitStalled(path, settings.independentExit, tick, current.close, current.ema23, previous.atr) ||
            ShouldExitStalled(path, settings.sweepBuyExit, tick, current.close, current.ema23, previous.atr) ||
            ShouldExitStalled(path, settings.e01SellExit, tick, current.close, current.ema23, previous.atr))
            ClosePosition(ticket, "INDEPENDENT_STALL_EXIT");
         else if(ShouldExitEmaFailure(path, tick, current, previous))
            ClosePosition(ticket, "INDEPENDENT_EMA_FAILURE_EXIT");
      }
   }

   void Trail(const MqlTick &tick, const double atr, const int referenceATRHandle = INVALID_HANDLE)
   {
      if(!ExecutionAllowed() || atr <= 0.0 || tick.bid <= 0.0 || tick.ask < tick.bid)
         return;
      if(settings.independentPositions)
      {
         for(int slot = 0; slot < settings.maxPositions; ++slot)
            if(trailTicket[slot] != 0 && !PositionSelectByTicket(trailTicket[slot]))
            {
               ReportIndependentPath(slot);
               trailTicket[slot] = 0;
            }

         int buys = 0;
         int sells = 0;
         ulong tickets[TesterIndependentPositionLimit];
         int count = 0;
         for(int i = PositionsTotal() - 1; i >= 0; --i)
         {
            const ulong ticket = PositionGetTicket(i);
            if(ticket == 0 || PositionGetString(POSITION_SYMBOL) != symbol ||
               !OwnedSelection(settings.magic, symbol))
               continue;
            if(PositionGetInteger(POSITION_TYPE) == POSITION_TYPE_BUY)
               ++buys;
            else
               ++sells;
            if(count < settings.maxPositions)
               tickets[count++] = ticket;
         }
         if(buys + sells > peakIndependentPositions)
            peakIndependentPositions = buys + sells;
         if(buys > 0 && sells > 0)
            sawOppositePositions = true;
         for(int i = 0; i < count; ++i)
         {
            if(!PositionSelectByTicket(tickets[i]))
               continue;
            const int slot = IndependentTrailSlot(tickets[i]);
            if(slot >= 0)
            {
               ObserveIndependentPath(slot, tick, atr, count);
               TrailSelected(tick, atr, slot, referenceATRHandle);
            }
         }
         return;
      }
      if(settings.maxPositions == 1)
      {
         if(tick.time != lastTrailAttempt[0] && PositionSelect(symbol))
            TrailSelected(tick, atr, 0);
         return;
      }

      int slot = 0;
      for(int i = PositionsTotal() - 1; i >= 0 && slot < settings.maxPositions; --i)
         if(PositionGetTicket(i) != 0 && PositionGetString(POSITION_SYMBOL) == symbol &&
            OwnedSelection(settings.magic, symbol))
            TrailSelected(tick, atr, slot++);
   }

   void ReportIndependentPositions()
   {
      if(settings.dailySoftLossPercent > 0.0)
         PrintFormat("SP500ema DAILY_SOFT_RISK reduced_entries=%d", dailySoftReducedEntries);
      if(settings.independentPositions)
      {
         for(int slot = 0; slot < settings.maxPositions; ++slot)
            ReportIndependentPath(slot);
         PrintFormat("SP500ema INDEPENDENT peak=%d mixed=%s trail_updates=%d", peakIndependentPositions,
                     sawOppositePositions ? "yes" : "no", independentTrailUpdates);
         if(settings.laneRiskLookback > 0)
            PrintFormat("SP500ema LANE_RISK observations=%d reduced_entries=%d", laneRiskObservations, laneRiskReducedEntries);
         if(settings.sessionRiskLookback > 0)
            PrintFormat("SP500ema SESSION_RISK observations=%d", sessionRiskObservations);
      }
   }
};

#endif
