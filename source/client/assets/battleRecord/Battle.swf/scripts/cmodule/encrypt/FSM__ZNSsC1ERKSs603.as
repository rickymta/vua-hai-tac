package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM__ZNSsC1ERKSs603 extends Machine
   {
      
      public static const intRegCount:int = 6;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public function FSM__ZNSsC1ERKSs603()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSsC1ERKSs603 = null;
         _loc1_ = new FSM__ZNSsC1ERKSs603();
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
               this.i2 = li32(mstate.ebp + 12);
               this.i0 = li32(this.i2 + -4);
               this.i1 = this.i2 + -4;
               this.i3 = li32(mstate.ebp + 8);
               this.i4 = this.i2;
               if(this.i0 >= 0)
               {
                  this.i0 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                  this.i4 += -12;
                  if(this.i4 == this.i0)
                  {
                     this.i1 = this.i2;
                     break;
                  }
                  this.i4 = 1;
                  this.i0 = this.i1;
                  this.i1 = this.i4;
                  _loc1_ = mstate._mr32(this.i0);
                  this.i0 = _loc1_;
                  mstate._mw32(this.i0,_loc1_ + this.i1);
                  this.i1 = this.i0;
                  this.i1 = this.i2;
                  break;
               }
               this.i1 = li32(this.i4 + -12);
               this.i0 = li32(this.i4 + -8);
               mstate.esp -= 8;
               si32(this.i1,mstate.esp);
               si32(this.i0,mstate.esp + 4);
               state = 1;
               mstate.esp -= 4;
               FSM__ZNSs4_Rep9_S_createEjjRKSaIcE.start();
               return;
            case 1:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               this.i0 = this.i4 + -12;
               this.i4 = li32(this.i0);
               if(this.i4 != 0)
               {
                  this.i5 = this.i1 + 12;
                  cmodule.encrypt.memcpy(this.i5,this.i2,this.i4);
               }
               this.i2 = 0;
               this.i4 = li32(this.i0);
               si32(this.i4,this.i1);
               this.i0 = li32(this.i0);
               this.i1 += 12;
               this.i0 = this.i1 + this.i0;
               si8(this.i2,this.i0);
               break;
            default:
               throw "Invalid state in __ZNSsC1ERKSs603";
         }
         this.i0 = this.i1;
         si32(this.i0,this.i3);
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

