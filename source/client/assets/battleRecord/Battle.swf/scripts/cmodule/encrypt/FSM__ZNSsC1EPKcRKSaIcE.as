package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM__ZNSsC1EPKcRKSaIcE extends Machine
   {
      
      public static const intRegCount:int = 6;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public function FSM__ZNSsC1EPKcRKSaIcE()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSsC1EPKcRKSaIcE = null;
         _loc1_ = new FSM__ZNSsC1EPKcRKSaIcE();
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
               this.i0 = li32(mstate.ebp + 12);
               this.i1 = li32(mstate.ebp + 8);
               this.i2 = this.i0;
               if(this.i0 == 0)
               {
                  this.i3 = cmodule.encrypt.__2E_str220;
                  mstate.esp -= 4;
                  si32(this.i3,mstate.esp);
                  state = 3;
                  mstate.esp -= 4;
                  FSM__ZSt19__throw_logic_errorPKc.start();
                  return;
               }
               this.i3 = li8(this.i0);
               if(this.i3 != 0)
               {
                  while(true)
                  {
                     this.i3 = li8(this.i2 + 1);
                     this.i2 += 1;
                     this.i4 = this.i2;
                     if(this.i3 == 0)
                     {
                        break;
                     }
                     this.i2 = this.i4;
                  }
               }
               else
               {
                  this.i2 = this.i0;
               }
               this.i3 = this.i2;
               this.i4 = this.i0;
               if(this.i2 == this.i0)
               {
                  this.i2 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                  this.i2 += 12;
                  addr01fe:
                  this.i0 = this.i2;
                  si32(this.i0,this.i1);
                  break;
               }
               while(true)
               {
                  if(this.i2 != this.i0)
                  {
                     if(this.i0 == 0)
                     {
                        this.i2 = cmodule.encrypt.__2E_str220;
                        mstate.esp -= 4;
                        si32(this.i2,mstate.esp);
                        state = 1;
                        mstate.esp -= 4;
                        FSM__ZSt19__throw_logic_errorPKc.start();
                        return;
                     }
                  }
                  break;
               }
               §§goto(addr013e);
            case 1:
               mstate.esp += 4;
               addr013e:
               this.i2 = 0;
               mstate.esp -= 8;
               this.i3 -= this.i4;
               si32(this.i3,mstate.esp);
               si32(this.i2,mstate.esp + 4);
               state = 2;
               mstate.esp -= 4;
               FSM__ZNSs4_Rep9_S_createEjjRKSaIcE.start();
               return;
            case 2:
               this.i4 = mstate.eax;
               this.i5 = this.i4 + 12;
               mstate.esp += 8;
               cmodule.encrypt.memcpy(this.i5,this.i0,this.i3);
               si32(this.i3,this.i4);
               this.i0 = this.i5 + this.i3;
               si8(this.i2,this.i0);
               this.i2 = this.i5;
               §§goto(addr01fe);
            case 3:
               mstate.esp += 4;
               this.i3 = this.i0 + -1;
               mstate.esp -= 8;
               this.i2 = this.i3 - this.i2;
               this.i3 = 0;
               si32(this.i2,mstate.esp);
               si32(this.i3,mstate.esp + 4);
               state = 4;
               mstate.esp -= 4;
               FSM__ZNSs4_Rep9_S_createEjjRKSaIcE.start();
               return;
            case 4:
               this.i4 = mstate.eax;
               this.i5 = this.i4 + 12;
               mstate.esp += 8;
               cmodule.encrypt.memcpy(this.i5,this.i0,this.i2);
               si32(this.i2,this.i4);
               this.i0 = this.i5 + this.i2;
               si8(this.i3,this.i0);
               si32(this.i5,this.i1);
               break;
            default:
               throw "Invalid state in __ZNSsC1EPKcRKSaIcE";
         }
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

