#ifndef SP500EMA_DEMO_MQH
#define SP500EMA_DEMO_MQH

// Admission is deliberately separate from signal evaluation. No live mode.
input bool InpEnableDemo = false;
input long InpDemoLogin = 0;
input string InpDemoServer = "Exness-MT5Trial7";
input bool InpPauseEntries = false;

bool DemoIdentity(const bool enabled, const long expected, const long actual,
                  const string server, const long mode, const long margin,
                  const string symbol, const ENUM_TIMEFRAMES period)
{
   return enabled && expected > 0 && actual == expected &&
          server == "Exness-MT5Trial7" && mode == ACCOUNT_TRADE_MODE_DEMO &&
          margin == ACCOUNT_MARGIN_MODE_RETAIL_HEDGING && symbol == "US500m" && period == PERIOD_M1;
}

bool DemoAccount()
{
   return !MQLInfoInteger(MQL_TESTER) && AccountInfoString(ACCOUNT_SERVER) == InpDemoServer &&
          DemoIdentity(InpEnableDemo, InpDemoLogin, AccountInfoInteger(ACCOUNT_LOGIN),
                       InpDemoServer, AccountInfoInteger(ACCOUNT_TRADE_MODE),
                       AccountInfoInteger(ACCOUNT_MARGIN_MODE), _Symbol, _Period);
}

int demoLock = INVALID_HANDLE;
string demoKey = "";
bool demoReady = false;
bool demoConnected = false;
bool demoHistoryReady = false;
bool demoReconcile = true;
datetime demoHeartbeat = 0;
datetime demoStart = 0;
datetime demoLastBar = 0;

bool DemoPermissions()
{
   return TerminalInfoInteger(TERMINAL_CONNECTED) && TerminalInfoInteger(TERMINAL_TRADE_ALLOWED) &&
          MQLInfoInteger(MQL_TRADE_ALLOWED) && AccountInfoInteger(ACCOUNT_TRADE_ALLOWED) &&
          AccountInfoInteger(ACCOUNT_TRADE_EXPERT);
}

bool ExecutionAllowed()
{
   if(MQLInfoInteger(MQL_TESTER))
      return true;
   return demoReady && demoLock != INVALID_HANDLE && DemoAccount() && DemoPermissions();
}

bool DemoNote(const string note)
{
   return StringFind(note, "SP500ema 1.096 ") == 0 && StringFind(note, " p ") >= 0;
}

bool OwnedSelection(const ulong magic, const string symbol)
{
   return PositionGetString(POSITION_SYMBOL) == symbol &&
          (ulong)PositionGetInteger(POSITION_MAGIC) == magic &&
          (MQLInfoInteger(MQL_TESTER) || DemoNote(PositionGetString(POSITION_COMMENT)));
}

bool DemoLimits(const int count, const int limit, const double equity, const double peak,
                const bool paused, const bool ready)
{
   return ready && !paused && limit > 0 && limit <= 10 && count >= 0 && count < limit &&
          equity > 0.0 && peak > 0.0 && equity > 0.97 * peak;
}

bool DemoInventory(int &count)
{
   count = 0;
   for(int i = PositionsTotal()-1; i >= 0; --i)
   {
      if(PositionGetTicket(i) == 0) return false;
      if(PositionGetInteger(POSITION_MAGIC) != 5023200) continue;
      if(!OwnedSelection(5023200, _Symbol) || PositionGetDouble(POSITION_SL) <= 0.0 ||
         PositionGetDouble(POSITION_TP) <= 0.0) return false;
      ++count;
   }
   for(int i = OrdersTotal()-1; i >= 0; --i)
      if(OrderGetTicket(i) == 0 || OrderGetInteger(ORDER_MAGIC) == 5023200) return false;
   return true;
}

bool DemoCanEnter(const int limit)
{
   if(MQLInfoInteger(MQL_TESTER)) return true;
   int count = 0;
   double pause = 1.0, peak = 0.0;
   if(!ExecutionAllowed() || !DemoInventory(count) ||
      !GlobalVariableGet(demoKey+"pause",pause) || !GlobalVariableGet(demoKey+"peak",peak)) return false;
   return DemoLimits(count,limit,AccountInfoDouble(ACCOUNT_EQUITY),peak,
                     InpPauseEntries || pause != 0.0, demoHistoryReady && !demoReconcile);
}

bool StartDemo()
{
   if(!DemoAccount() || !DemoPermissions() || AccountInfoString(ACCOUNT_CURRENCY) != "USD" ||
      SymbolInfoInteger(_Symbol,SYMBOL_TRADE_MODE) != SYMBOL_TRADE_MODE_FULL ||
      SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_MIN) <= 0 || SymbolInfoDouble(_Symbol,SYMBOL_VOLUME_STEP) <= 0 ||
      SymbolInfoDouble(_Symbol,SYMBOL_TRADE_CONTRACT_SIZE) <= 0) return false;
   const long flags = SymbolInfoInteger(_Symbol,SYMBOL_ORDER_MODE);
   const long required = SYMBOL_ORDER_MARKET | SYMBOL_ORDER_SL | SYMBOL_ORDER_TP;
   if((flags & required) != required) return false;
   demoKey = StringFormat("SP500ema.1096.%I64d.",InpDemoLogin);
   demoLock = FileOpen(demoKey+"lock",FILE_WRITE|FILE_BIN);
   if(demoLock == INVALID_HANDLE) return false;
   int count = 0;
   if(!DemoInventory(count) || count > 10) return false;
   if(!GlobalVariableCheck(demoKey+"pause") && !GlobalVariableSet(demoKey+"pause",0)) return false;
   if(!GlobalVariableCheck(demoKey+"peak") &&
      !GlobalVariableSet(demoKey+"peak",AccountInfoDouble(ACCOUNT_EQUITY))) return false;
   if(!GlobalVariableCheck(demoKey+"start") && !GlobalVariableSet(demoKey+"start",(double)TimeCurrent())) return false;
   demoStart = (datetime)GlobalVariableGet(demoKey+"start");
   GlobalVariablesFlush();
   if(demoStart <= 0 || !EventSetTimer(5)) return false;
   demoConnected = true;
   demoReady = true;
   return true;
}

void StopDemo()
{
   if(demoLock == INVALID_HANDLE) return;
   demoReady = false;
   EventKillTimer();
   FileClose(demoLock);
   demoLock = INVALID_HANDLE;
   GlobalVariablesFlush();
}

void DemoHealth()
{
   if(!demoReady || !DemoAccount()) return;
   if(!DemoPermissions())
   {
      if(demoConnected) Print("SP500ema DEMO suspended, waiting for connection or permissions");
      demoConnected = false;
      demoHistoryReady = false;
      demoReconcile = true;
      return;
   }
   demoConnected = true;
   double peak = 0;
   const double equity = AccountInfoDouble(ACCOUNT_EQUITY);
   if(!GlobalVariableGet(demoKey+"peak",peak) || peak <= 0 || equity <= 0) return;
   if(equity > peak) GlobalVariableSet(demoKey+"peak",equity);
   if(equity <= 0.97*peak && GlobalVariableGet(demoKey+"pause") == 0)
   {
      GlobalVariableSet(demoKey+"pause",1);
      GlobalVariablesFlush();
      Print("SP500ema DEMO entry halt: account equity drawdown >= 3%");
   }
   if(TimeLocal()-demoHeartbeat >= 300)
   {
      int count = 0;
      const bool clean = DemoInventory(count);
      PrintFormat("SP500ema DEMO heartbeat own=%d protected=%d history=%d entries=%d ping_us=%I64d",
                  count,clean,demoHistoryReady,DemoCanEnter(10),TerminalInfoInteger(TERMINAL_PING_LAST));
      demoHeartbeat = TimeLocal();
   }
}
#endif
