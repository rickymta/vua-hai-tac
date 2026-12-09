package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   import flash.display.*;
   import flash.events.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.utils.*;
   
   public final class FSM__ZL6hopingPvP8_AS3_Val extends Machine
   {
      
      public static const intRegCount:int = 10;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public var i6:int;
      
      public var i8:int;
      
      public var i7:int;
      
      public var i9:int;
      
      public function FSM__ZL6hopingPvP8_AS3_Val()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZL6hopingPvP8_AS3_Val = null;
         _loc1_ = new FSM__ZL6hopingPvP8_AS3_Val();
         cmodule.encrypt.gstate.gworker = _loc1_;
      }
      
      final override public function work() : void
      {
         var _loc1_:int = 0;
         switch(state)
         {
            case 0:
               mstate.esp -= 4;
               si32(mstate.ebp,mstate.esp);
               mstate.ebp = mstate.esp;
               mstate.esp -= 148;
               this.i0 = 0;
               si32(this.i0,mstate.ebp + -148);
               mstate.esp -= 12;
               this.i0 = li32(mstate.ebp + 12);
               this.i1 = cmodule.encrypt.__2E_str7214;
               this.i2 = mstate.ebp + -148;
               si32(this.i0,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               si32(this.i2,mstate.esp + 8);
               state = 1;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_ArrayValue]();
               return;
            case 1:
               mstate.esp += 12;
               this.i0 = li32(mstate.ebp + -148);
               this.i1 = mstate.ebp + -112;
               if(this.i0 == 0)
               {
                  this.i1 = cmodule.encrypt.__2E_str45;
                  mstate.esp -= 4;
                  si32(this.i1,mstate.esp);
                  state = 2;
                  mstate.esp -= 4;
                  mstate.funcs[cmodule.encrypt._AS3_String]();
                  return;
               }
               this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i0 += 12;
               si32(this.i0,mstate.ebp + -144);
               this.i0 = 0;
               this.i2 = mstate.ebp + -144;
               addr043d:
               this.i3 = li32(mstate.ebp + -148);
               this.i4 = li8(this.i3);
               this.i5 = this.i3;
               if(this.i4 != 0)
               {
                  this.i4 = this.i3;
                  while(true)
                  {
                     this.i6 = li8(this.i4 + 1);
                     this.i4 += 1;
                     this.i7 = this.i4;
                     if(this.i6 == 0)
                     {
                        break;
                     }
                     this.i4 = this.i7;
                  }
               }
               else
               {
                  this.i4 = this.i5;
               }
               this.i3 = this.i4 - this.i3;
               if(uint(this.i3) > uint(this.i0))
               {
                  this.i3 = this.i5;
                  addr023b:
                  this.i4 = li8(this.i3);
                  this.i5 = this.i3;
                  if(this.i4 != 0)
                  {
                     this.i4 = this.i5;
                     while(true)
                     {
                        this.i6 = li8(this.i4 + 1);
                        this.i4 += 1;
                        this.i7 = this.i4;
                        if(this.i6 == 0)
                        {
                           break;
                        }
                        this.i4 = this.i7;
                     }
                  }
                  else
                  {
                     this.i4 = this.i3;
                  }
                  this.i6 = this.i5 + this.i0;
                  this.i6 = li8(this.i6);
                  this.i4 -= this.i5;
                  this.i4 += -1;
                  if(this.i4 == this.i0)
                  {
                     this.i3 = li32(this.i2);
                     this.i3 = li32(this.i3 + -12);
                     this.i6 ^= 59;
                     if(this.i3 == 1073741820)
                     {
                        this.i4 = cmodule.encrypt.__2E_str1033;
                        mstate.esp -= 4;
                        si32(this.i4,mstate.esp);
                        state = 33;
                        mstate.esp -= 4;
                        FSM__ZSt20__throw_length_errorPKc.start();
                        return;
                     }
                     §§goto(addr178d);
                  }
                  else
                  {
                     this.i0 += 1;
                     this.i4 = li32(this.i2);
                     this.i3 += this.i0;
                     this.i3 = li8(this.i3);
                     this.i4 = li32(this.i4 + -12);
                     this.i3 ^= this.i6;
                     if(this.i4 == 1073741820)
                     {
                        this.i5 = cmodule.encrypt.__2E_str1033;
                        mstate.esp -= 4;
                        si32(this.i5,mstate.esp);
                        state = 3;
                        mstate.esp -= 4;
                        FSM__ZSt20__throw_length_errorPKc.start();
                        return;
                     }
                     §§goto(addr038e);
                  }
               }
               else
               {
                  addr04b3:
                  this.i0 = li32(this.i2);
                  this.i0 = li32(this.i0 + -12);
                  if(this.i0 == 1073741820)
                  {
                     this.i3 = cmodule.encrypt.__2E_str1033;
                     mstate.esp -= 4;
                     si32(this.i3,mstate.esp);
                     state = 5;
                     mstate.esp -= 4;
                     FSM__ZSt20__throw_length_errorPKc.start();
                     return;
                  }
                  §§goto(addr0526);
               }
            case 2:
               this.i1 = mstate.eax;
               mstate.esp += 4;
               mstate.eax = this.i1;
               §§goto(addr1676);
            case 3:
               mstate.esp += 4;
               addr038e:
               this.i5 = 1;
               mstate.esp -= 16;
               this.i6 = 0;
               this.i7 = mstate.ebp + -144;
               si32(this.i7,mstate.esp);
               si32(this.i4,mstate.esp + 4);
               si32(this.i6,mstate.esp + 8);
               si32(this.i5,mstate.esp + 12);
               state = 4;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 4:
               mstate.esp += 16;
               this.i5 = li32(this.i2);
               this.i4 = this.i5 + this.i4;
               si8(this.i3,this.i4);
               §§goto(addr043d);
            case 5:
               mstate.esp += 4;
               addr0526:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 6;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 6:
               mstate.esp += 16;
               this.i3 = 66;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 7;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr064e);
            case 7:
               mstate.esp += 4;
               addr064e:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 8;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 8:
               mstate.esp += 16;
               this.i3 = 97;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 9;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0776);
            case 9:
               mstate.esp += 4;
               addr0776:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 10;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 10:
               mstate.esp += 16;
               this.i3 = 98;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 11;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr089e);
            case 11:
               mstate.esp += 4;
               addr089e:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 12;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 12:
               mstate.esp += 16;
               this.i3 = 101;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 13;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr09c6);
            case 13:
               mstate.esp += 4;
               addr09c6:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 14;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 14:
               mstate.esp += 16;
               this.i3 = 108;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 15;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0aee);
            case 15:
               mstate.esp += 4;
               addr0aee:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 16;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 16:
               mstate.esp += 16;
               this.i3 = 84;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 17;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0c16);
            case 17:
               mstate.esp += 4;
               addr0c16:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 18;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 18:
               mstate.esp += 16;
               this.i3 = 105;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 19;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0d3e);
            case 19:
               mstate.esp += 4;
               addr0d3e:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 20;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 20:
               mstate.esp += 16;
               this.i3 = 109;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i0 = li32(this.i0 + -12);
               if(this.i0 == 1073741820)
               {
                  this.i3 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 21;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0e66);
            case 21:
               mstate.esp += 4;
               addr0e66:
               this.i3 = 1;
               mstate.esp -= 16;
               this.i4 = 0;
               this.i5 = mstate.ebp + -144;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               si32(this.i3,mstate.esp + 12);
               state = 22;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 22:
               mstate.esp += 16;
               this.i3 = 101;
               this.i4 = li32(this.i2);
               this.i0 = this.i4 + this.i0;
               si8(this.i3,this.i0);
               this.i0 = li32(this.i2);
               this.i3 = li32(this.i0 + -12);
               this.i4 = 1732584193;
               si32(this.i4,mstate.ebp + -96);
               this.i4 = -271733879;
               si32(this.i4,mstate.ebp + -92);
               this.i4 = -1732584194;
               si32(this.i4,mstate.ebp + -88);
               this.i4 = 271733878;
               si32(this.i4,mstate.ebp + -84);
               this.i4 = 0;
               si32(this.i4,mstate.ebp + -80);
               si32(this.i4,mstate.ebp + -76);
               si32(this.i4,mstate.ebp + -8);
               mstate.esp -= 12;
               this.i5 = mstate.ebp + -96;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i3,mstate.esp + 8);
               mstate.esp -= 4;
               FSM_MD5_Update.start();
            case 23:
               mstate.esp += 12;
               mstate.esp -= 8;
               this.i0 = mstate.ebp + -112;
               si32(this.i0,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               mstate.esp -= 4;
               FSM_MD5_Final.start();
            case 24:
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i0 = 92;
               si32(this.i5,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               mstate.esp -= 4;
               FSM_OPENSSL_cleanse.start();
            case 25:
               this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               mstate.esp += 8;
               this.i0 += 12;
               si32(this.i0,mstate.ebp + -128);
               this.i0 = mstate.ebp + -128;
               this.i3 = this.i4;
               addr1107:
               this.i4 = cmodule.encrypt.__ZZ7bin2hexPKciE8hexArray;
               this.i5 = this.i1 + this.i3;
               this.i6 = li8(this.i5);
               this.i6 >>>= 4;
               this.i7 = li32(this.i0);
               this.i4 += this.i6;
               this.i4 = li8(this.i4);
               this.i6 = li32(this.i7 + -12);
               if(this.i6 == 1073741820)
               {
                  this.i7 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i7,mstate.esp);
                  state = 26;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               break;
            case 26:
               mstate.esp += 4;
               break;
            case 27:
               mstate.esp += 16;
               this.i7 = cmodule.encrypt.__ZZ7bin2hexPKciE8hexArray;
               this.i8 = li32(this.i0);
               this.i6 = this.i8 + this.i6;
               si8(this.i4,this.i6);
               this.i4 = li8(this.i5);
               this.i4 &= 15;
               this.i5 = li32(this.i0);
               this.i4 = this.i7 + this.i4;
               this.i4 = li8(this.i4);
               this.i5 = li32(this.i5 + -12);
               if(this.i5 == 1073741820)
               {
                  this.i6 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i6,mstate.esp);
                  state = 28;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr1309);
            case 28:
               mstate.esp += 4;
               addr1309:
               this.i6 = 1;
               mstate.esp -= 16;
               this.i7 = 0;
               this.i8 = mstate.ebp + -128;
               si32(this.i8,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               si32(this.i7,mstate.esp + 8);
               si32(this.i6,mstate.esp + 12);
               state = 29;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 29:
               mstate.esp += 16;
               this.i6 = li32(this.i0);
               this.i5 = this.i6 + this.i5;
               si8(this.i4,this.i5);
               this.i3 += 1;
               if(this.i3 > 15)
               {
                  this.i1 = li32(this.i0);
                  mstate.esp -= 4;
                  si32(this.i1,mstate.esp);
                  state = 30;
                  mstate.esp -= 4;
                  mstate.funcs[cmodule.encrypt._AS3_String]();
                  return;
               }
               §§goto(addr1107);
            case 30:
               this.i3 = mstate.eax;
               mstate.esp += 4;
               this.i1 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i0 = li32(this.i0);
               this.i4 = this.i0 + -12;
               loop4:
               while(true)
               {
                  while(true)
                  {
                     if(this.i4 != this.i1)
                     {
                        this.i1 = -1;
                        this.i0 += -4;
                        _loc1_ = mstate._mr32(this.i0);
                        this.i0 = _loc1_;
                        mstate._mw32(this.i0,_loc1_ + this.i1);
                        if(this.i0 <= 0)
                        {
                           this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                           if(this.i4 != this.i0)
                           {
                              if(this.i4 != 0)
                              {
                                 this.i0 = 0;
                                 mstate.esp -= 8;
                                 si32(this.i4,mstate.esp);
                                 si32(this.i0,mstate.esp + 4);
                                 state = 31;
                                 mstate.esp -= 4;
                                 FSM_pubrealloc.start();
                                 return;
                              }
                              addr1523:
                              this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                              this.i2 = li32(this.i2);
                              this.i1 = this.i2 + -12;
                              if(this.i1 != this.i0)
                              {
                                 this.i0 = this.i1;
                                 break;
                              }
                              break loop4;
                           }
                        }
                     }
                     this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                     this.i2 = li32(this.i2);
                     this.i1 = this.i2 + -12;
                     if(this.i1 != this.i0)
                     {
                        this.i0 = this.i1;
                        break;
                     }
                     break loop4;
                  }
                  this.i1 = this.i2;
                  this.i2 = this.i0;
                  this.i4 = -1;
                  this.i0 = this.i1 + -4;
                  this.i1 = this.i4;
                  _loc1_ = mstate._mr32(this.i0);
                  this.i0 = _loc1_;
                  mstate._mw32(this.i0,_loc1_ + this.i1);
                  if(this.i0 > 0)
                  {
                     break;
                  }
                  this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                  if(this.i2 == this.i0)
                  {
                     break;
                  }
                  if(this.i2 != 0)
                  {
                     this.i0 = 0;
                     mstate.esp -= 8;
                     si32(this.i2,mstate.esp);
                     si32(this.i0,mstate.esp + 4);
                     state = 32;
                     mstate.esp -= 4;
                     FSM_pubrealloc.start();
                     return;
                  }
                  §§goto(addr166c);
               }
               §§goto(addr166c);
            case 31:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr1523);
            case 32:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               addr166c:
               mstate.eax = this.i3;
               addr1676:
               mstate.esp = mstate.ebp;
               mstate.ebp = li32(mstate.esp);
               mstate.esp += 4;
               mstate.esp += 4;
               mstate.gworker = caller;
               return;
            case 33:
               mstate.esp += 4;
               addr178d:
               this.i4 = 1;
               mstate.esp -= 16;
               this.i5 = 0;
               this.i7 = mstate.ebp + -144;
               si32(this.i7,mstate.esp);
               si32(this.i3,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               si32(this.i4,mstate.esp + 12);
               state = 34;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 34:
               mstate.esp += 16;
               this.i4 = li32(this.i2);
               this.i3 = this.i4 + this.i3;
               si8(this.i6,this.i3);
               this.i3 = li32(mstate.ebp + -148);
               this.i6 = li8(this.i3);
               this.i4 = this.i3;
               if(this.i6 != 0)
               {
                  this.i6 = this.i3;
                  while(true)
                  {
                     this.i5 = li8(this.i6 + 1);
                     this.i6 += 1;
                     this.i7 = this.i6;
                     if(this.i5 == 0)
                     {
                        break;
                     }
                     this.i6 = this.i7;
                  }
               }
               else
               {
                  this.i6 = this.i4;
               }
               this.i0 += 1;
               this.i3 = this.i6 - this.i3;
               if(uint(this.i3) > uint(this.i0))
               {
                  this.i3 = this.i4;
                  §§goto(addr023b);
               }
               else
               {
                  §§goto(addr04b3);
               }
            default:
               throw "Invalid state in __ZL6hopingPvP8_AS3_Val";
         }
         this.i7 = 1;
         mstate.esp -= 16;
         this.i8 = 0;
         this.i9 = mstate.ebp + -128;
         si32(this.i9,mstate.esp);
         si32(this.i6,mstate.esp + 4);
         si32(this.i8,mstate.esp + 8);
         si32(this.i7,mstate.esp + 12);
         state = 27;
         mstate.esp -= 4;
         FSM__ZNSs9_M_mutateEjjj.start();
      }
   }
}

