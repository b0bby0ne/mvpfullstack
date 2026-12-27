#ifndef SP500EMA_RC2_MQH
#define SP500EMA_RC2_MQH
// Only the research build includes these switches.
#define RC_A1 1
#define RC_B1 2
#define RC_B2 4
#define RC_C2 8
#define RC_BE_PB 16
#define RC_BE_E02 32
#define RC_BE_E01 64
input uint InpRC2Rules = 0;

bool RC2EntryOK(const uint rules,const uint setup,const int side,const double close,const double low)
{
   return (rules & RC_A1)==0 || side!=-1 || setup!=SETUP_E01 || close<low;
}

bool RC2Confirm(const datetime armed,const datetime now,const SignalBar &last,
                const uint buy,const uint sell)
{
   return armed>0 && now==armed+60 && last.time==armed && last.close<last.ema23 &&
          buy==0 && (sell==0 || sell==SETUP_E02);
}

bool RC2Exit(const uint rules,const uint setup,const int side,const datetime opened,
             const double entry,const double ask,const SignalBar &last,const SignalBar &prev)
{
   const long age=last.time+60-opened;
   if(side!=-1 || age<=0 || ask<=entry || last.close<=last.ema23) return false;
   if(setup==SETUP_E02 && (rules & RC_B2)!=0) return age<=180;
   return setup==SETUP_PB23 && (rules & RC_C2)!=0 && prev.time+60==last.time &&
          prev.time+60>opened && prev.close>prev.ema23;
}

bool RC2Protect(const uint rules,const uint setup,const int side)
{
   return side==-1 && ((setup==SETUP_PB23 && (rules & RC_BE_PB)!=0) ||
                       (setup==SETUP_E02 && (rules & RC_BE_E02)!=0) ||
                       (setup==SETUP_E01 && (rules & RC_BE_E01)!=0));
}
#endif
