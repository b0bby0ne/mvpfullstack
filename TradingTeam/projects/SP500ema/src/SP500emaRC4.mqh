#ifndef SP500EMA_RC4_MQH
#define SP500EMA_RC4_MQH
#define RC4_LOCK     8192
#define RC4_REJECT   16384
#define RC4_FAIL     32768
#define RC4_FADE     65536
#define RC4_SHALLOW  131072
#define RC4_LATELOCK 262144

double RC4Protect(uint rules,uint setup,int side,double base)
{
   if(setup!=SETUP_SWEEP || side!=-1) return base;
   if((rules & RC4_LOCK)!=0) return 0.5;
   if((rules & RC4_LATELOCK)!=0) return 0.9;
   return base;
}

bool RC4Entry(uint rules,uint setup,int side,double atr,double bid,double ema23)
{
   if((rules & RC4_SHALLOW)==0 || setup!=SETUP_E02 || side!=-1) return true;
   return atr>0 && ema23-bid>=0.25*atr;
}

// On a completed M1 bar only. Loss and MFE are price distances at executable quotes.
bool RC4Exit(uint rules,uint setup,int side,long age,double atr,double loss,double mfe)
{
   if(age<60 || atr<=0 || loss<=0) return false;
   if((rules & RC4_REJECT)!=0 && setup==SETUP_SWEEP && side==-1)
      return age<180 && mfe<0.1*atr && loss>=0.75*atr;
   if((rules & RC4_FAIL)!=0 && setup==(SETUP_E01|SETUP_E04) && side==1)
      return age<120 && loss>=1.5*atr;
   if((rules & RC4_FADE)!=0 && setup==SETUP_E01 && side==-1)
      return age>=180 && age<300 && mfe<0.5*atr && loss>=1.5*atr;
   return false;
}
#endif
