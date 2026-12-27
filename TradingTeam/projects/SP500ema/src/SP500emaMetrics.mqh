#ifndef SP500EMA_METRICS_MQH
#define SP500EMA_METRICS_MQH

struct PositionResult
{
   double net;
   double gross;
   double commission;
   double swap;
   double fee;
   double openVolume;
   datetime openedAt;
   datetime closedAt;
   long closeReason;
   long entryType;
   bool closedByDeal;
   bool addOn;
   uint setupMask;
};

void ReportTesterMetrics(const string symbol, const ulong magic, const int assessedDays, const bool logPositions,
                         const bool logCosts = false, const bool logAddOns = false, const bool logIndependentExit = false)
{
   if(!HistorySelect(0, TimeCurrent()))
   {
      Print("SP500ema METRICS unavailable=HISTORY_SELECT_FAILED");
      return;
   }
   const int dealCount = HistoryDealsTotal();
   ulong positionIds[];
   if(ArrayResize(positionIds, dealCount) != dealCount)
   {
      Print("SP500ema METRICS unavailable=ALLOCATION_FAILED");
      return;
   }

   int positionCount = 0;
   for(int i = 0; i < dealCount; ++i)
   {
      const ulong deal = HistoryDealGetTicket(i);
      if(deal == 0)
      {
         Print("SP500ema METRICS unavailable=DEAL_READ_FAILED");
         return;
      }
      if(HistoryDealGetString(deal, DEAL_SYMBOL) != symbol ||
         (ulong)HistoryDealGetInteger(deal, DEAL_MAGIC) != magic ||
         HistoryDealGetInteger(deal, DEAL_ENTRY) != DEAL_ENTRY_IN)
         continue;
      const ulong id = (ulong)HistoryDealGetInteger(deal, DEAL_POSITION_ID);
      if(id != 0)
         positionIds[positionCount++] = id;
   }

   ArrayResize(positionIds, positionCount);
   ArraySort(positionIds);
   int unique = 0;
   for(int i = 0; i < positionCount; ++i)
      if(unique == 0 || positionIds[i] != positionIds[unique - 1])
         positionIds[unique++] = positionIds[i];
   ArrayResize(positionIds, unique);

   PositionResult results[];
   if(ArrayResize(results, unique) != unique)
   {
      Print("SP500ema METRICS unavailable=ALLOCATION_FAILED");
      return;
   }
   for(int i = 0; i < unique; ++i)
      ZeroMemory(results[i]);

   for(int i = 0; i < dealCount && unique > 0; ++i)
   {
      const ulong deal = HistoryDealGetTicket(i);
      const ulong id = (ulong)HistoryDealGetInteger(deal, DEAL_POSITION_ID);
      if(id == 0)
         continue;
      const int index = ArrayBsearch(positionIds, id);
      if(index < 0 || positionIds[index] != id)
         continue;

      const long type = HistoryDealGetInteger(deal, DEAL_TYPE);
      const long entry = HistoryDealGetInteger(deal, DEAL_ENTRY);
      const double volume = HistoryDealGetDouble(deal, DEAL_VOLUME);
      if(type == DEAL_TYPE_BUY || type == DEAL_TYPE_SELL)
      {
         results[index].openVolume += type == DEAL_TYPE_BUY ? volume : -volume;
         if(entry == DEAL_ENTRY_IN && results[index].openedAt == 0)
         {
            results[index].openedAt = (datetime)HistoryDealGetInteger(deal, DEAL_TIME);
            results[index].entryType = type;
            if(logAddOns || logPositions)
            {
               const string entryComment = HistoryDealGetString(deal, DEAL_COMMENT);
               results[index].addOn = logAddOns && StringFind(entryComment, " addon ") >= 0;
               const string marker = results[index].addOn ? " addon " : " p ";
               const int start = StringFind(entryComment, marker);
               if(start >= 0)
                  results[index].setupMask = (uint)StringToInteger(StringSubstr(entryComment, start + StringLen(marker)));
            }
         }
         if(entry == DEAL_ENTRY_OUT || entry == DEAL_ENTRY_OUT_BY)
         {
            results[index].closedByDeal = true;
            if(logIndependentExit)
            {
               results[index].closedAt = (datetime)HistoryDealGetInteger(deal, DEAL_TIME);
               results[index].closeReason = HistoryDealGetInteger(deal, DEAL_REASON);
            }
         }
      }
      const double profit = HistoryDealGetDouble(deal, DEAL_PROFIT);
      const double commission = HistoryDealGetDouble(deal, DEAL_COMMISSION);
      const double swap = HistoryDealGetDouble(deal, DEAL_SWAP);
      const double fee = HistoryDealGetDouble(deal, DEAL_FEE);
      results[index].net += profit + commission + swap + fee;
      results[index].gross += profit;
      results[index].commission += commission;
      results[index].swap += swap;
      results[index].fee += fee;
   }

   int closed = 0;
   int winners = 0;
   int addOns = 0;
   double addOnNet = 0.0;
   double positiveNet = 0.0, negativeNet = 0.0;
   for(int i = 0; i < unique; ++i)
   {
      if(!results[i].closedByDeal || MathAbs(results[i].openVolume) > 1e-8)
         continue;
      ++closed;
      if(results[i].addOn)
      {
         ++addOns;
         addOnNet += results[i].net;
         if(logPositions)
            PrintFormat("SP500ema ADD_ON_POSITION id=%I64u setups=%u opened_at=%I64d side=%s net=%.8f",
                        positionIds[i], results[i].setupMask, (long)results[i].openedAt,
                        results[i].entryType == DEAL_TYPE_BUY ? "BUY" : "SELL", results[i].net);
      }
      else if(logPositions)
         PrintFormat("SP500ema PRIMARY_POSITION id=%I64u setups=%u opened_at=%I64d side=%s net=%.8f",
                     positionIds[i], results[i].setupMask, (long)results[i].openedAt,
                     results[i].entryType == DEAL_TYPE_BUY ? "BUY" : "SELL", results[i].net);
      if(logPositions || logCosts)
         PrintFormat("SP500ema POSITION id=%I64u opened_at=%I64d side=%s net=%.8f",
                     positionIds[i], (long)results[i].openedAt,
                     results[i].entryType == DEAL_TYPE_BUY ? "BUY" : "SELL", results[i].net);
      if(logCosts)
         PrintFormat("SP500ema PF_COST position=%I64u gross=%.8f commission=%.8f swap=%.8f fee=%.8f",
                     positionIds[i], results[i].gross, results[i].commission, results[i].swap, results[i].fee);
      if(logIndependentExit)
         PrintFormat("SP500ema INDEPENDENT_EXIT id=%I64u closed_at=%I64d reason=%s",
                     positionIds[i], (long)results[i].closedAt, EnumToString((ENUM_DEAL_REASON)results[i].closeReason));
      if(results[i].net > 1e-8)
      {
         ++winners;
         positiveNet += results[i].net;
      }
      else if(results[i].net < -1e-8)
         negativeNet -= results[i].net;
   }

   const string frequency = assessedDays > 0 ? DoubleToString((double)unique / assessedDays, 4) : "NA";
   const string winRate = closed > 0 ? DoubleToString(100.0 * winners / closed, 4) : "NA";
   const string profitFactor = negativeNet > 0.0 ? DoubleToString(positiveNet / negativeNet, 4) : "NA";
   if(logAddOns)
      PrintFormat("SP500ema ADD_ON closed=%d net_profit=%.8f", addOns, addOnNet);
   PrintFormat("SP500ema METRICS symbol=%s valid_days=%d opened=%d closed=%d winners=%d trades_per_day=%s win_rate_pct=%s profit_factor=%s equity_dd_pct=%.4f net_profit=%.8f",
               symbol, assessedDays, unique, closed, winners, frequency, winRate, profitFactor,
               TesterStatistics(STAT_EQUITY_DDREL_PERCENT), positiveNet - negativeNet);
}

#endif
