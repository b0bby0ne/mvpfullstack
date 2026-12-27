#ifndef SP500EMA_RC10_PAUSE_MQH
#define SP500EMA_RC10_PAUSE_MQH
#define RC10_PAUSE 32
datetime rc10LastLoss=0;

bool RC10Wait(uint rules,uint setup,int side,datetime now,datetime lastLoss)
{
   return (rules & RC10_PAUSE)!=0 && setup==SETUP_E07 && side==1 &&
          lastLoss>0 && now>=lastLoss && now-lastLoss<1800;
}

bool RC10Loss(uint setup,int side,double opened,double closed,double net)
{
   return setup==SETUP_E07 && side==1 && opened>0 && MathAbs(opened-closed)<1e-8 && net<0;
}

// Process only fully closed E07 BUY tickets on the tested symbol.
void RC10Observe(ulong deal,string symbol,ulong magic)
{
   if(!HistoryDealSelect(deal) || HistoryDealGetString(deal,DEAL_SYMBOL)!=symbol) return;
   const long entry=HistoryDealGetInteger(deal,DEAL_ENTRY);
   if(entry!=DEAL_ENTRY_OUT && entry!=DEAL_ENTRY_OUT_BY) return;
   const ulong id=(ulong)HistoryDealGetInteger(deal,DEAL_POSITION_ID);
   const datetime when=(datetime)HistoryDealGetInteger(deal,DEAL_TIME);
   if(id==0 || !HistorySelectByPosition(id)) return;
   double opened=0,closed=0,net=0;
   uint setup=0;
   for(int i=0;i<HistoryDealsTotal();i++)
   {
      const ulong part=HistoryDealGetTicket(i);
      if(part==0) return;
      const long dir=HistoryDealGetInteger(part,DEAL_ENTRY);
      const long type=HistoryDealGetInteger(part,DEAL_TYPE);
      if(type==DEAL_TYPE_BUY || type==DEAL_TYPE_SELL)
      {
         if(dir==DEAL_ENTRY_IN)
         {
            if(type!=DEAL_TYPE_BUY || (ulong)HistoryDealGetInteger(part,DEAL_MAGIC)!=magic) return;
            const string comment=HistoryDealGetString(part,DEAL_COMMENT);
            const int pos=StringFind(comment," p ");
            if(pos<0) return;
            setup=(uint)StringToInteger(StringSubstr(comment,pos+3));
            if(setup!=SETUP_E07) return;
            opened+=HistoryDealGetDouble(part,DEAL_VOLUME);
         }
         else if(dir==DEAL_ENTRY_OUT || dir==DEAL_ENTRY_OUT_BY)
            closed+=HistoryDealGetDouble(part,DEAL_VOLUME);
         else return;
      }
      net+=HistoryDealGetDouble(part,DEAL_PROFIT)+HistoryDealGetDouble(part,DEAL_COMMISSION)+
           HistoryDealGetDouble(part,DEAL_SWAP)+HistoryDealGetDouble(part,DEAL_FEE);
   }
   if(when>rc10LastLoss && RC10Loss(setup,1,opened,closed,net)) rc10LastLoss=when;
}
#endif
