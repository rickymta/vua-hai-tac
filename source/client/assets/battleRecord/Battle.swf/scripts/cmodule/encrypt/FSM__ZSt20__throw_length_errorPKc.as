package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZSt20__throw_length_errorPKc extends Machine
   {
      
      public static const intRegCount:int = 4;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public function FSM__ZSt20__throw_length_errorPKc()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZSt20__throw_length_errorPKc = null;
         _loc1_ = new FSM__ZSt20__throw_length_errorPKc();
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
               mstate.esp -= 16;
               this.i0 = mstate.ebp + -16;
               mstate.esp -= 8;
               this.i1 = li32(mstate.ebp + 8);
               si32(this.i0,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               state = 1;
               mstate.esp -= 4;
               FSM__ZNSsC1EPKcRKSaIcE.start();
               return;
            case 1:
               mstate.esp += 8;
               this.i0 = 8;
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 2;
               mstate.esp -= 4;
               FSM___cxa_allocate_exception.start();
               return;
            case 2:
               this.i0 = mstate.eax;
               this.i1 = cmodule.encrypt.__ZTVSt11logic_error;
               mstate.esp += 4;
               this.i1 += 8;
               si32(this.i1,this.i0);
               this.i1 = li32(mstate.ebp + -16);
               mstate.esp -= 8;
               this.i2 = this.i0 + 4;
               si32(this.i2,mstate.esp);
               si32(this.i1,mstate.esp + 4);
               state = 3;
               mstate.esp -= 4;
               FSM__ZNSsC1ERKSs603.start();
               return;
            case 3:
               mstate.esp += 8;
               this.i1 = mstate.ebp + -16;
               this.i2 = this.i0;
               this.i3 = cmodule.encrypt.__ZTVSt12length_error;
               this.i3 += 8;
               si32(this.i3,this.i0);
               this.i0 = li32(this.i1);
               this.i3 = this.i0 + -12;
               this.i1 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               if(this.i3 != this.i1)
               {
                  this.i1 = -1;
                  this.i0 += -4;
                  _loc1_ = mstate._mr32(this.i0);
                  this.i0 = _loc1_;
                  mstate._mw32(this.i0,_loc1_ + this.i1);
                  if(this.i0 <= 0)
                  {
                     this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                     if(this.i3 != this.i0)
                     {
                        if(this.i3 != 0)
                        {
                           this.i0 = 0;
                           mstate.esp -= 8;
                           si32(this.i3,mstate.esp);
                           si32(this.i0,mstate.esp + 4);
                           state = 4;
                           mstate.esp -= 4;
                           FSM_pubrealloc.start();
                           return;
                        }
                     }
                     break;
                  }
               }
               break;
               addr0348:
            case 4:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               break;
            case 5:
               mstate.esp += 12;
               §§goto(addr0348);
            default:
               throw "Invalid state in __ZSt20__throw_length_errorPKc";
         }
         this.i0 = cmodule.encrypt.__ZTISt12length_error;
         mstate.esp -= 12;
         this.i1 = cmodule.encrypt.__ZNSt12length_errorD1Ev;
         si32(this.i2,mstate.esp);
         si32(this.i0,mstate.esp + 4);
         si32(this.i1,mstate.esp + 8);
         state = 5;
         mstate.esp -= 4;
         FSM___cxa_throw.start();
      }
   }
}

