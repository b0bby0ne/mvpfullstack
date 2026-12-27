#ifndef SP500EMA_RESEARCH_MQH
#define SP500EMA_RESEARCH_MQH

#include "SP500emaSignals.mqh"

#define RESEARCH_PROBE_CAPACITY 36

struct QuoteProbe
{
   string id;
   datetime bar;
   int side;
   double entryQuote;
   double atr;
};

struct PositionPath
{
   ulong id;
   string signalId;
   int side;
   long openedMsc;
   long requestedMsc;
   double requested;
   double entrySpread;
   double fill;
   double initialStop;
   double entryATR;
   double favorable;
   double adverse;
   bool partial;
   PullbackTrigger breakout;
};

void UpdateExcursions(const int side, const double entry, const double executableExit,
                      double &favorable, double &adverse)
{
   const double move = side * (executableExit - entry);
   favorable = MathMax(favorable, move);
   adverse = MathMax(adverse, -move);
}

bool FailedBreakoutExitDue(const PullbackTrigger &breakout, const int side, const datetime entryBar,
                           const datetime currentBar, const double close, const int window, const double bandATR)
{
   const long age = currentBar - entryBar;
   return breakout.anchor != 0 && breakout.atr > 0.0 && entryBar > 0 && age >= 60 && age <= window * 60 &&
          side * (close - breakout.level) < -bandATR * breakout.atr;
}

class TesterResearch
{
private:
   QuoteProbe probes[RESEARCH_PROBE_CAPACITY];
   PositionPath path;
   datetime lastMinute;
   ulong requestOrder;
   string requestId;
   MqlTick requestQuote;
   double requestATR;
   double requestPrice;
   PullbackTrigger requestBreakout;
   string expertExit;
   bool logResearch;

   string Outcome(const QuoteProbe &probe, const MqlTick &tick) const
   {
      const double executableExit = probe.side > 0 ? tick.bid : tick.ask;
      return DoubleToString(probe.side * (executableExit - probe.entryQuote) / probe.atr, 8);
   }

public:
   void Configure(const bool enabled)
   {
      logResearch = enabled;
      lastMinute = 0;
      requestOrder = 0;
      ZeroMemory(path);
      for(int i = 0; i < RESEARCH_PROBE_CAPACITY; ++i)
         probes[i].bar = 0;
   }

   void ObserveSignal(const string id, const uint setups, const int side, const datetime currentBar,
                      const SignalBar &bar, const double atr, const MqlTick &tick)
   {
      if(!logResearch)
         return;
      PrintFormat("SP500ema PF_SIGNAL id=%s bar=%I64d quote_msc=%I64d mask=%u side=%d open=%.8f high=%.8f low=%.8f close=%.8f ema23=%.8f ema200=%.8f atr=%.8f bid=%.8f ask=%.8f",
                  id, (long)currentBar, tick.time_msc, setups, side, bar.open, bar.high, bar.low, bar.close,
                  bar.ema23, bar.ema200, atr, tick.bid, tick.ask);
      if(tick.bid <= 0.0 || tick.ask < tick.bid)
         return;

      for(int i = 0; i < RESEARCH_PROBE_CAPACITY; ++i)
      {
         if(probes[i].bar != 0)
            continue;
         probes[i].id = id;
         probes[i].bar = currentBar;
         probes[i].side = side;
         probes[i].entryQuote = side > 0 ? tick.ask : tick.bid;
         probes[i].atr = atr;
         return;
      }
      PrintFormat("SP500ema PF_WARNING id=%s reason=PROBE_CAPACITY", id);
   }

   void ObserveMinute(const datetime currentBar, const MqlTick &tick)
   {
      if(!logResearch || currentBar == lastMinute || tick.bid <= 0.0 || tick.ask < tick.bid)
         return;
      const bool gap = lastMinute != 0 && currentBar - lastMinute != 60;
      lastMinute = currentBar;
      for(int i = 0; i < RESEARCH_PROBE_CAPACITY; ++i)
      {
         if(probes[i].bar == 0)
            continue;
         const long age = (currentBar - probes[i].bar) / 60;
         if(gap || age > 15)
         {
            PrintFormat("SP500ema PF_PROBE_GAP id=%s age=%I64d", probes[i].id, age);
            probes[i].bar = 0;
            continue;
         }
         if(age == 5 || age == 15)
            PrintFormat("SP500ema PF_PROBE id=%s h=%I64d move_atr=%s", probes[i].id, age, Outcome(probes[i], tick));
         if(age == 15)
            probes[i].bar = 0;
      }
   }

   void Decision(const string id, const uint setups, const string reason)
   {
      if(logResearch && id != "")
         PrintFormat("SP500ema PF_DECISION id=%s mask=%u reason=%s", id, setups, reason);
   }

   void RecordRequest(const ulong order, const string signalId, const MqlTick &tick, const double price, const double atr,
                      const PullbackTrigger &breakout)
   {
      if(order == 0)
         return;
      requestOrder = order;
      requestId = signalId;
      requestQuote = tick;
      requestPrice = price;
      requestATR = atr;
      requestBreakout = breakout;
   }

   void ObservePosition(const string symbol, const MqlTick &tick)
   {
      if(path.id == 0 || tick.bid <= 0.0 || tick.ask < tick.bid || !PositionSelect(symbol) ||
         (ulong)PositionGetInteger(POSITION_IDENTIFIER) != path.id)
         return;
      UpdateExcursions(path.side, path.fill, path.side > 0 ? tick.bid : tick.ask, path.favorable, path.adverse);
   }

   void TagExpertExit(const string label)
   {
      expertExit = label;
   }

   bool ShouldExitForTime(const string symbol, const int maxBars) const
   {
      const double risk = path.side * (path.fill - path.initialStop);
      if(maxBars == 0 || path.id == 0 || path.partial || risk <= 0.0 || path.favorable >= 0.5 * risk)
         return false;
      const datetime entryBar = (datetime)((path.openedMsc / 60000) * 60);
      return iBarShift(symbol, PERIOD_M1, entryBar, true) > maxBars;
   }

   bool ShouldExitForBreakout(const string symbol, const datetime currentBar, const double close,
                              const int window, const double bandATR) const
   {
      if(path.id == 0 || path.partial)
         return false;
      const datetime entryBar = (datetime)((path.openedMsc / 60000) * 60);
      return FailedBreakoutExitDue(path.breakout, path.side, entryBar, currentBar, close, window, bandATR) &&
             iBarShift(symbol, PERIOD_M1, entryBar, true) == (currentBar - entryBar) / 60;
   }

   bool TracksSelectedPosition() const
   {
      return path.id != 0 && (ulong)PositionGetInteger(POSITION_IDENTIFIER) == path.id;
   }

   double EntryATR(const string symbol) const
   {
      return PositionSelect(symbol) && TracksSelectedPosition() ? path.entryATR : 0.0;
   }

   void OnDeal(const ulong deal, const string symbol, const ulong magic)
   {
      if(!HistoryDealSelect(deal) || HistoryDealGetString(deal, DEAL_SYMBOL) != symbol)
         return;
      const ulong id = (ulong)HistoryDealGetInteger(deal, DEAL_POSITION_ID);
      const long entry = HistoryDealGetInteger(deal, DEAL_ENTRY);
      const long type = HistoryDealGetInteger(deal, DEAL_TYPE);
      if(id == 0 || (type != DEAL_TYPE_BUY && type != DEAL_TYPE_SELL))
         return;
      if(entry == DEAL_ENTRY_IN && (ulong)HistoryDealGetInteger(deal, DEAL_MAGIC) == magic)
      {
         if(path.id == id)
         {
            path.partial = true;
            return;
         }
         if(path.id != 0 && logResearch)
            PrintFormat("SP500ema PF_WARNING position=%I64u reason=PREVIOUS_POSITION_UNRESOLVED", path.id);
         const bool known = requestOrder != 0 && requestOrder == (ulong)HistoryDealGetInteger(deal, DEAL_ORDER);
         path.id = id;
         path.signalId = known ? requestId : "NA";
         path.side = type == DEAL_TYPE_BUY ? 1 : -1;
         path.openedMsc = HistoryDealGetInteger(deal, DEAL_TIME_MSC);
         path.requestedMsc = known ? requestQuote.time_msc : 0;
         path.requested = known ? requestPrice : 0.0;
         path.entrySpread = known ? requestQuote.ask - requestQuote.bid : -1.0;
         path.fill = HistoryDealGetDouble(deal, DEAL_PRICE);
         path.initialStop = HistoryDealGetDouble(deal, DEAL_SL);
         path.entryATR = known ? requestATR : 0.0;
         path.favorable = 0.0;
         path.adverse = 0.0;
         path.partial = false;
         ZeroMemory(path.breakout);
         if(known)
            path.breakout = requestBreakout;
         expertExit = "";
         MqlTick fillQuote;
         if(SymbolInfoTick(symbol, fillQuote) && fillQuote.time_msc == path.openedMsc &&
            fillQuote.bid > 0.0 && fillQuote.ask >= fillQuote.bid)
            UpdateExcursions(path.side, path.fill, path.side > 0 ? fillQuote.bid : fillQuote.ask,
                              path.favorable, path.adverse);
         return;
      }
      if(id != path.id || (entry != DEAL_ENTRY_OUT && entry != DEAL_ENTRY_OUT_BY))
         return;
      const double filledExit = HistoryDealGetDouble(deal, DEAL_PRICE);
      UpdateExcursions(path.side, path.fill, filledExit, path.favorable, path.adverse);
      if(PositionSelect(symbol) && TracksSelectedPosition())
      {
         path.partial = true;
         return;
      }

      if(logResearch)
      {
         const long exitMsc = HistoryDealGetInteger(deal, DEAL_TIME_MSC);
         const long reason = HistoryDealGetInteger(deal, DEAL_REASON);
         const double lastStop = HistoryDealGetDouble(deal, DEAL_SL);
         const double risk = path.side * (path.fill - path.initialStop);
         string label = EnumToString((ENUM_DEAL_REASON)reason);
         if(reason == DEAL_REASON_SL)
            label = path.side * (lastStop - path.initialStop) > _Point * 0.5 ? "TRAIL" : "INITIAL_SL";
         else if(reason == DEAL_REASON_EXPERT && expertExit != "")
            label = expertExit;
         MqlTick exitQuote;
         const bool exactQuote = SymbolInfoTick(symbol, exitQuote) && exitQuote.time_msc == exitMsc &&
                                 exitQuote.bid > 0.0 && exitQuote.ask >= exitQuote.bid;
         PrintFormat("SP500ema PF_TRADE position=%I64u id=%s side=%d request_msc=%I64d entry_msc=%I64d exit_msc=%I64d request=%.8f fill=%.8f exit=%.8f sl_initial=%.8f sl_exit=%.8f spread_in=%.8f spread_exit=%.8f mfe_r=%.8f mae_r=%.8f partial=%d reason=%s",
                     path.id, path.signalId, path.side, path.requestedMsc, path.openedMsc, exitMsc,
                     path.requested, path.fill, filledExit, path.initialStop, lastStop, path.entrySpread,
                     exactQuote ? exitQuote.ask - exitQuote.bid : -1.0,
                     risk > 0.0 && !path.partial ? path.favorable / risk : -1.0,
                     risk > 0.0 && !path.partial ? path.adverse / risk : -1.0, path.partial, label);
      }
      path.id = 0;
   }
};

#endif
