package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNSt11logic_errorD0Ev extends Machine
   {
      
      public static const intRegCount:int = 5;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public function FSM__ZNSt11logic_errorD0Ev()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSt11logic_errorD0Ev = null;
         _loc1_ = new FSM__ZNSt11logic_errorD0Ev();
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
               mstate.esp -= 0;
               this.i0 = cmodule.encrypt.__ZTVSt11logic_error;
               this.i2 = li32(mstate.ebp + 8);
               this.i0 += 8;
               si32(this.i0,this.i2);
               this.i0 = li32(this.i2 + 4);
               this.i3 = this.i0 + -12;
               this.i4 = this.i2;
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
                     while(true)
                     {
                        if(this.i3 != this.i0)
                        {
                           if(this.i3 != 0)
                           {
                              this.i0 = 0;
                              mstate.esp -= 8;
                              si32(this.i3,mstate.esp);
                              si32(this.i0,mstate.esp + 4);
                              state = 1;
                              mstate.esp -= 4;
                              FSM_pubrealloc.start();
                              return;
                           }
                        }
                        break;
                     }
                     addr0175:
                     this.i0 = cmodule.encrypt.__ZTVSt9exception;
                     this.i0 += 8;
                     si32(this.i0,this.i4);
                     if(this.i2 != 0)
                     {
                        this.i4 = 0;
                        mstate.esp -= 8;
                        si32(this.i2,mstate.esp);
                        si32(this.i4,mstate.esp + 4);
                        state = 2;
                        mstate.esp -= 4;
                        FSM_pubrealloc.start();
                        return;
                     }
                     break;
                  }
               }
               this.i0 = cmodule.encrypt.__ZTVSt9exception;
               this.i0 += 8;
               si32(this.i0,this.i4);
               if(this.i2 != 0)
               {
                  this.i0 = 0;
                  mstate.esp -= 8;
                  si32(this.i2,mstate.esp);
                  si32(this.i0,mstate.esp + 4);
                  state = 3;
                  mstate.esp -= 4;
                  FSM_pubrealloc.start();
                  return;
               }
               §§goto(addr0211);
            case 1:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0175);
            case 2:
               this.i2 = mstate.eax;
               addr01f9:
               mstate.esp += 8;
               break;
            case 3:
               this.i0 = mstate.eax;
               §§goto(addr01f9);
            default:
               throw "Invalid state in __ZNSt11logic_errorD0Ev";
         }
         addr0211:
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

