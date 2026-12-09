package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNSs4_Rep9_S_createEjjRKSaIcE extends Machine
   {
      
      public static const intRegCount:int = 3;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public function FSM__ZNSs4_Rep9_S_createEjjRKSaIcE()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSs4_Rep9_S_createEjjRKSaIcE = null;
         _loc1_ = new FSM__ZNSs4_Rep9_S_createEjjRKSaIcE();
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
               this.i1 = li32(mstate.ebp + 12);
               if(uint(this.i0) >= uint(1073741821))
               {
                  this.i2 = cmodule.encrypt.__2E_str17122;
                  mstate.esp -= 4;
                  si32(this.i2,mstate.esp);
                  state = 1;
                  mstate.esp -= 4;
                  FSM__ZSt20__throw_length_errorPKc.start();
                  return;
               }
               break;
            case 1:
               mstate.esp += 4;
               break;
            case 2:
               this.i1 = mstate.eax;
               mstate.esp += 4;
               this.i2 = 0;
               si32(this.i0,this.i1 + 4);
               si32(this.i2,this.i1 + 8);
               si32(this.i2,this.i1);
               mstate.eax = this.i1;
               mstate.esp = mstate.ebp;
               mstate.ebp = li32(mstate.esp);
               mstate.esp += 4;
               mstate.esp += 4;
               mstate.gworker = caller;
               return;
            default:
               throw "Invalid state in __ZNSs4_Rep9_S_createEjjRKSaIcE";
         }
         while(true)
         {
            if(uint(this.i0) > uint(this.i1))
            {
               this.i1 <<= 1;
               if(uint(this.i1) > uint(this.i0))
               {
                  if(uint(this.i0) >= uint(4068))
                  {
                     this.i0 = this.i1;
                     break;
                  }
               }
            }
            break;
         }
         this.i1 = this.i0 + 29;
         this.i2 = this.i0 + 13;
         if(uint(this.i1) >= uint(4097))
         {
            this.i1 &= 4095;
            this.i1 = 4096 - this.i1;
            this.i0 = this.i1 + this.i0;
            this.i0 = uint(this.i0) > uint(1073741820) ? 1073741820 : this.i0;
            this.i1 = this.i0 + 13;
         }
         else if(uint(this.i2) <= uint(128))
         {
            this.i1 = this.i2;
         }
         else
         {
            this.i1 &= 127;
            this.i1 = 128 - this.i1;
            this.i0 = this.i1 + this.i0;
            this.i1 = this.i0 + 13;
         }
         mstate.esp -= 4;
         si32(this.i1,mstate.esp);
         state = 2;
         mstate.esp -= 4;
         FSM__Znwj.start();
      }
   }
}

