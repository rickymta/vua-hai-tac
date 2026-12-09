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
   
   public final class FSM__ZL8lcserverPvP8_AS3_Val extends Machine
   {
      
      public static const intRegCount:int = 9;
      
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
      
      public function FSM__ZL8lcserverPvP8_AS3_Val()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZL8lcserverPvP8_AS3_Val = null;
         _loc1_ = new FSM__ZL8lcserverPvP8_AS3_Val();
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
               mstate.esp -= 132;
               this.i0 = cmodule.encrypt.__2E_str8215;
               mstate.esp -= 12;
               this.i1 = li32(mstate.ebp + 12);
               this.i2 = mstate.ebp + -132;
               si32(this.i1,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i2,mstate.esp + 8);
               state = 1;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_ArrayValue]();
               return;
            case 1:
               mstate.esp += 12;
               this.i0 = li32(mstate.ebp + -132);
               mstate.esp -= 8;
               this.i1 = cmodule.encrypt.__2E_str9216;
               si32(this.i0,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               state = 2;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_GetS]();
               return;
            case 2:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 3;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_IntValue]();
               return;
            case 3:
               this.i1 = mstate.eax;
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 4;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 4:
               mstate.esp += 4;
               this.i0 = cmodule.encrypt.__2E_str10217;
               this.i2 = mstate.ebp + -128;
               while(true)
               {
                  this.i3 = li8(this.i0 + 1);
                  this.i0 += 1;
                  this.i4 = this.i0;
                  if(this.i3 == 0)
                  {
                     break;
                  }
                  this.i0 = this.i4;
               }
               this.i3 = cmodule.encrypt.__2E_str10217;
               this.i4 = this.i0;
               if(this.i0 != this.i3)
               {
                  this.i0 = cmodule.encrypt.__2E_str10217;
                  mstate.esp -= 8;
                  this.i3 = 0;
                  this.i4 -= this.i0;
                  si32(this.i4,mstate.esp);
                  si32(this.i3,mstate.esp + 4);
                  state = 5;
                  mstate.esp -= 4;
                  FSM__ZNSs4_Rep9_S_createEjjRKSaIcE.start();
                  return;
               }
               this.i4 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i4 += 12;
               addr03f9:
               this.i0 = this.i4;
               this.i3 = 0;
               si32(this.i0,this.i2);
               this.i0 = this.i1 + -1;
               addr1065:
               if(this.i3 < this.i1)
               {
                  addr041f:
                  if(this.i0 == this.i3)
                  {
                     mstate.esp -= 4;
                     si32(this.i3,mstate.esp);
                     state = 6;
                     mstate.esp -= 4;
                     mstate.funcs[cmodule.encrypt._AS3_Int]();
                     return;
                  }
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 16;
                  mstate.esp -= 4;
                  mstate.funcs[cmodule.encrypt._AS3_Int]();
                  return;
               }
               addr1076:
               this.i0 = 1732584193;
               this.i1 = li32(this.i2);
               this.i3 = li32(this.i1 + -12);
               si32(this.i0,mstate.ebp + -96);
               this.i0 = -271733879;
               si32(this.i0,mstate.ebp + -92);
               this.i0 = -1732584194;
               si32(this.i0,mstate.ebp + -88);
               this.i0 = 271733878;
               si32(this.i0,mstate.ebp + -84);
               this.i0 = 0;
               si32(this.i0,mstate.ebp + -80);
               si32(this.i0,mstate.ebp + -76);
               si32(this.i0,mstate.ebp + -8);
               mstate.esp -= 12;
               this.i0 = mstate.ebp + -96;
               si32(this.i0,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               si32(this.i3,mstate.esp + 8);
               mstate.esp -= 4;
               FSM_MD5_Update.start();
               break;
            case 5:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               this.i3 = cmodule.encrypt.__2E_str10217;
               this.i5 = this.i0 + 12;
               this.i6 = this.i4;
               cmodule.encrypt.memcpy(this.i5,this.i3,this.i6);
               si32(this.i4,this.i0);
               this.i0 = 0;
               this.i4 = this.i5 + this.i4;
               si8(this.i0,this.i4);
               this.i4 = this.i5;
               §§goto(addr03f9);
            case 15:
               mstate.esp += 16;
               this.i6 = li32(this.i2);
               this.i4 = this.i6 + this.i4;
               si8(this.i5,this.i4);
               this.i3 += 1;
               if(this.i3 < this.i1)
               {
                  §§goto(addr041f);
               }
               else
               {
                  §§goto(addr1076);
               }
            case 33:
               mstate.esp += 16;
               this.i6 = li32(this.i2);
               this.i4 = this.i6 + this.i4;
               si8(this.i5,this.i4);
               §§goto(addr1065);
            case 34:
               mstate.esp += 12;
               mstate.esp -= 8;
               this.i1 = mstate.ebp + -112;
               si32(this.i1,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               mstate.esp -= 4;
               FSM_MD5_Final.start();
            case 35:
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i3 = 92;
               si32(this.i0,mstate.esp);
               si32(this.i3,mstate.esp + 4);
               mstate.esp -= 4;
               FSM_OPENSSL_cleanse.start();
               break;
            case 36:
               break;
            case 6:
               this.i4 = mstate.eax;
               mstate.esp += 4;
               this.i5 = cmodule.encrypt.__2E_str1208;
               this.i6 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               state = 7;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_SetS]();
               return;
            case 7:
               this.i5 = mstate.eax;
               mstate.esp += 12;
               this.i5 = cmodule.encrypt.__2E_str45;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 8;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Array]();
               return;
            case 8:
               this.i5 = mstate.eax;
               mstate.esp += 4;
               this.i6 = cmodule.encrypt.__2E_str3210;
               this.i7 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i7,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               state = 9;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_CallS]();
               return;
            case 9:
               this.i6 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 10;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_IntValue]();
               return;
            case 10:
               this.i7 = mstate.eax;
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 11;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 11:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 12;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 12:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 13;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 13:
               mstate.esp += 4;
               this.i4 = li32(this.i2);
               this.i4 = li32(this.i4 + -12);
               this.i5 = this.i7 ^ this.i1;
               if(this.i4 == 1073741820)
               {
                  this.i6 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i6,mstate.esp);
                  state = 14;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr07ec);
            case 14:
               mstate.esp += 4;
               addr07ec:
               this.i6 = 1;
               mstate.esp -= 16;
               this.i7 = 0;
               this.i8 = mstate.ebp + -128;
               si32(this.i8,mstate.esp);
               si32(this.i4,mstate.esp + 4);
               si32(this.i7,mstate.esp + 8);
               si32(this.i6,mstate.esp + 12);
               state = 15;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 16:
               this.i4 = mstate.eax;
               mstate.esp += 4;
               this.i5 = cmodule.encrypt.__2E_str1208;
               this.i6 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               state = 17;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_SetS]();
               return;
            case 17:
               this.i5 = mstate.eax;
               mstate.esp += 12;
               this.i5 = cmodule.encrypt.__2E_str45;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 18;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Array]();
               return;
            case 18:
               this.i5 = mstate.eax;
               mstate.esp += 4;
               this.i6 = cmodule.encrypt.__2E_str3210;
               this.i7 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i7,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               state = 19;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_CallS]();
               return;
            case 19:
               this.i6 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 20;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_IntValue]();
               return;
            case 20:
               this.i7 = mstate.eax;
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 21;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 21:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 22;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 22:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 23;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 23:
               mstate.esp += 4;
               mstate.esp -= 4;
               this.i3 += 1;
               si32(this.i3,mstate.esp);
               state = 24;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Int]();
               return;
            case 24:
               this.i4 = mstate.eax;
               mstate.esp += 4;
               this.i5 = cmodule.encrypt.__2E_str1208;
               this.i6 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i5,mstate.esp + 4);
               si32(this.i4,mstate.esp + 8);
               state = 25;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_SetS]();
               return;
            case 25:
               this.i5 = mstate.eax;
               mstate.esp += 12;
               this.i5 = cmodule.encrypt.__2E_str45;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 26;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Array]();
               return;
            case 26:
               this.i5 = mstate.eax;
               mstate.esp += 4;
               this.i6 = cmodule.encrypt.__2E_str3210;
               this.i8 = li32(mstate.ebp + -132);
               mstate.esp -= 12;
               si32(this.i6,mstate.esp);
               si32(this.i8,mstate.esp + 4);
               si32(this.i5,mstate.esp + 8);
               state = 27;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_CallS]();
               return;
            case 27:
               this.i6 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 28;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_IntValue]();
               return;
            case 28:
               this.i8 = mstate.eax;
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 29;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 29:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i5,mstate.esp);
               state = 30;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 30:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i6,mstate.esp);
               state = 31;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 31:
               mstate.esp += 4;
               this.i4 = li32(this.i2);
               this.i4 = li32(this.i4 + -12);
               this.i5 = this.i8 ^ this.i7;
               if(this.i4 == 1073741820)
               {
                  this.i6 = cmodule.encrypt.__2E_str1033;
                  mstate.esp -= 4;
                  si32(this.i6,mstate.esp);
                  state = 32;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               §§goto(addr0fba);
            case 32:
               mstate.esp += 4;
               addr0fba:
               this.i6 = 1;
               mstate.esp -= 16;
               this.i7 = 0;
               this.i8 = mstate.ebp + -128;
               si32(this.i8,mstate.esp);
               si32(this.i4,mstate.esp + 4);
               si32(this.i7,mstate.esp + 8);
               si32(this.i6,mstate.esp + 12);
               state = 33;
               mstate.esp -= 4;
               FSM__ZNSs9_M_mutateEjjj.start();
               return;
            case 37:
               this.i0 = mstate.eax;
               mstate.esp += 4;
               this.i3 = cmodule.encrypt.__2E_str12219;
               mstate.esp -= 8;
               si32(this.i0,mstate.esp);
               si32(this.i3,mstate.esp + 4);
               state = 38;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_NSGetS]();
               return;
            case 38:
               this.i3 = mstate.eax;
               mstate.esp += 8;
               this.i4 = cmodule.encrypt.__2E_str45;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 39;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Array]();
               return;
            case 39:
               this.i4 = mstate.eax;
               mstate.esp += 4;
               mstate.esp -= 8;
               si32(this.i3,mstate.esp);
               si32(this.i4,mstate.esp + 4);
               state = 40;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_New]();
               return;
            case 40:
               this.i5 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 4;
               si32(this.i3,mstate.esp);
               state = 41;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 41:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 42;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 42:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i4,mstate.esp);
               state = 43;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 43:
               mstate.esp += 4;
               this.i0 = 16;
               mstate.esp -= 12;
               si32(this.i5,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               si32(this.i0,mstate.esp + 8);
               state = 44;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_ByteArray_writeBytes]();
               return;
            case 44:
               this.i0 = mstate.eax;
               mstate.esp += 12;
               this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i1 = li32(this.i2);
               this.i2 = this.i1 + -12;
               while(true)
               {
                  if(this.i2 != this.i0)
                  {
                     this.i3 = -1;
                     this.i0 = this.i1 + -4;
                     this.i1 = this.i3;
                     _loc1_ = mstate._mr32(this.i0);
                     this.i0 = _loc1_;
                     mstate._mw32(this.i0,_loc1_ + this.i1);
                     if(this.i0 <= 0)
                     {
                        this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                        if(this.i2 != this.i0)
                        {
                           if(this.i2 != 0)
                           {
                              this.i0 = 0;
                              mstate.esp -= 8;
                              si32(this.i2,mstate.esp);
                              si32(this.i0,mstate.esp + 4);
                              state = 45;
                              mstate.esp -= 4;
                              FSM_pubrealloc.start();
                              return;
                           }
                           break;
                        }
                     }
                  }
                  break;
               }
               §§goto(addr1643);
            case 45:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               addr1643:
               mstate.eax = this.i5;
               mstate.esp = mstate.ebp;
               mstate.ebp = li32(mstate.esp);
               mstate.esp += 4;
               mstate.esp += 4;
               mstate.gworker = caller;
               return;
            default:
               throw "Invalid state in __ZL8lcserverPvP8_AS3_Val";
         }
         mstate.esp += 8;
         mstate.esp -= 4;
         this.i0 = cmodule.encrypt.__2E_str11218;
         si32(this.i0,mstate.esp);
         state = 37;
         mstate.esp -= 4;
         mstate.funcs[cmodule.encrypt._AS3_String]();
      }
   }
}

