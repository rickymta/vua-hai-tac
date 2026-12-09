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
   
   public final class FSM__start extends Machine
   {
      
      public static const intRegCount:int = 5;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public function FSM__start()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__start = null;
         _loc1_ = new FSM__start();
         cmodule.encrypt.gstate.gworker = _loc1_;
      }
      
      final override public function work() : void
      {
         switch(state)
         {
            case 0:
               mstate.esp -= 4;
               si32(mstate.ebp,mstate.esp);
               mstate.ebp = mstate.esp;
               mstate.esp -= 0;
               this.i0 = li32(mstate.ebp + 8);
               this.i1 = li32(this.i0);
               this.i2 = this.i1 << 2;
               this.i2 += this.i0;
               this.i2 += 8;
               si32(this.i2,cmodule.encrypt._environ);
               if(this.i1 >= 1)
               {
                  this.i0 = li32(this.i0 + 4);
                  this.i1 = this.i0;
                  if(this.i0 != 0)
                  {
                     si32(this.i1,cmodule.encrypt.___progname);
                     this.i2 = li8(this.i1);
                     if(this.i2 != 0)
                     {
                        do
                        {
                           this.i2 = li8(this.i0);
                           if(this.i2 == 47)
                           {
                              this.i1 = this.i0 + 1;
                           }
                           this.i2 = li8(this.i0 + 1);
                           this.i0 += 1;
                        }
                        while(this.i2 != 0);
                        si32(this.i1,cmodule.encrypt.___progname);
                     }
                  }
               }
               this.i2 = 0;
               mstate.esp -= 4;
               si32(this.i2,mstate.esp);
               state = 1;
               mstate.esp -= 4;
               FSM_atexit.start();
               return;
            case 1:
               mstate.esp += 4;
               mstate.esp -= 4;
               this.i0 = cmodule.encrypt.__fini;
               si32(this.i0,mstate.esp);
               state = 2;
               mstate.esp -= 4;
               FSM_atexit.start();
               return;
            case 2:
               mstate.esp += 4;
               this.i0 = cmodule.encrypt.__2E_str1;
               this.i1 = 4;
               this.i3 = 1;
               cmodule.encrypt.log(this.i1,mstate.gworker.stringFromPtr(this.i0));
               si8(this.i3,cmodule.encrypt.___mb_cur_max_2E_b);
               mstate.esp -= 8;
               this.i0 = cmodule.encrypt.__ZL6hopingPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               state = 3;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Function]();
               return;
            case 3:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 8;
               this.i1 = cmodule.encrypt.__ZL8lcserverPvP8_AS3_Val;
               si32(this.i2,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               state = 4;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Function]();
               return;
            case 4:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               mstate.esp -= 12;
               this.i4 = cmodule.encrypt.__2E_str207;
               si32(this.i4,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               si32(this.i1,mstate.esp + 8);
               state = 5;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Object]();
               return;
            case 5:
               this.i4 = mstate.eax;
               mstate.esp += 12;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 6;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 6:
               mstate.esp += 4;
               mstate.esp -= 4;
               si32(this.i1,mstate.esp);
               state = 7;
               mstate.esp -= 4;
               mstate.funcs[cmodule.encrypt._AS3_Release]();
               return;
            case 7:
               mstate.esp += 4;
               this.i0 = this.i3;
               this.i1 = this.i4;
               state = 8;
               break;
            case 8:
               break;
            case 9:
               mstate.esp += 4;
            default:
               throw "Invalid state in __start";
         }
         if(this.i0)
         {
            this.i0 = 0;
            throw new AlchemyLibInit(this.i1);
         }
         mstate.esp -= 4;
         si32(this.i2,mstate.esp);
         state = 9;
         mstate.esp -= 4;
         FSM_exit.start();
      }
   }
}

