package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZSt19__throw_logic_errorPKc extends Machine
   {
      
      public static const intRegCount:int = 4;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public function FSM__ZSt19__throw_logic_errorPKc()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZSt19__throw_logic_errorPKc = null;
         _loc1_ = new FSM__ZSt19__throw_logic_errorPKc();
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
               this.i2 = mstate.eax;
               this.i0 = cmodule.encrypt.__ZTVSt11logic_error;
               mstate.esp += 4;
               this.i0 += 8;
               si32(this.i0,this.i2);
               this.i0 = li32(mstate.ebp + -16);
               mstate.esp -= 8;
               this.i1 = this.i2 + 4;
               si32(this.i1,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               state = 3;
               mstate.esp -= 4;
               FSM__ZNSsC1ERKSs603.start();
               return;
            case 3:
               mstate.esp += 8;
               this.i0 = mstate.ebp + -16;
               this.i1 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i0 = li32(this.i0);
               this.i3 = this.i0 + -12;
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
               addr0324:
            case 4:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               break;
            case 5:
               mstate.esp += 12;
               §§goto(addr0324);
            default:
               throw "Invalid state in __ZSt19__throw_logic_errorPKc";
         }
         this.i0 = cmodule.encrypt.__ZTISt11logic_error;
         mstate.esp -= 12;
         this.i1 = cmodule.encrypt.__ZNSt11logic_errorD1Ev;
         si32(this.i2,mstate.esp);
         si32(this.i0,mstate.esp + 4);
         si32(this.i1,mstate.esp + 8);
         state = 5;
         mstate.esp -= 4;
         FSM___cxa_throw.start();
      }
   }
}

