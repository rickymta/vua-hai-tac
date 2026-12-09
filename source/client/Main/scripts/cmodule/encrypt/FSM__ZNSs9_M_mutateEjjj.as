package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM__ZNSs9_M_mutateEjjj extends Machine
   {
      
      public static const intRegCount:int = 11;
      
      public static const NumberRegCount:int = 0;
      
      public var i10:int;
      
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
      
      public function FSM__ZNSs9_M_mutateEjjj()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZNSs9_M_mutateEjjj = null;
         _loc1_ = new FSM__ZNSs9_M_mutateEjjj();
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
               this.i2 = li32(mstate.ebp + 8);
               this.i0 = li32(this.i2);
               this.i1 = li32(mstate.ebp + 12);
               this.i3 = li32(this.i0 + -12);
               this.i4 = li32(mstate.ebp + 16);
               this.i5 = li32(mstate.ebp + 20);
               this.i6 = li32(this.i0 + -8);
               this.i7 = this.i3 - this.i1;
               this.i8 = this.i5 - this.i4;
               this.i9 = this.i7 - this.i4;
               this.i3 = this.i8 + this.i3;
               this.i8 = this.i0;
               if(uint(this.i6) >= uint(this.i3))
               {
                  this.i0 = li32(this.i0 + -4);
                  if(this.i0 <= 0)
                  {
                     if(this.i7 != this.i4)
                     {
                        if(this.i4 == this.i5)
                        {
                           break;
                        }
                        this.i0 = this.i5 + this.i1;
                        this.i1 = this.i4 + this.i1;
                        this.i0 = this.i8 + this.i0;
                        this.i1 = this.i8 + this.i1;
                        this.i4 = this.i9;
                        cmodule.encrypt.memmove(this.i0,this.i1,this.i4);
                     }
                     break;
                  }
               }
               mstate.esp -= 8;
               si32(this.i3,mstate.esp);
               si32(this.i6,mstate.esp + 4);
               state = 1;
               mstate.esp -= 4;
               FSM__ZNSs4_Rep9_S_createEjjRKSaIcE.start();
               return;
            case 1:
               this.i8 = mstate.eax;
               mstate.esp += 8;
               if(this.i1 != 0)
               {
                  this.i0 = li32(this.i2);
                  this.i6 = this.i8 + 12;
                  this.i10 = this.i1;
                  cmodule.encrypt.memcpy(this.i6,this.i0,this.i10);
               }
               if(this.i7 != this.i4)
               {
                  this.i5 += this.i1;
                  this.i5 = this.i8 + this.i5;
                  this.i0 = li32(this.i2);
                  this.i5 += 12;
                  this.i1 = this.i4 + this.i1;
                  this.i1 = this.i0 + this.i1;
                  this.i4 = this.i9;
                  cmodule.encrypt.memcpy(this.i5,this.i1,this.i4);
               }
               this.i1 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
               this.i4 = li32(this.i2);
               this.i5 = this.i4 + -12;
               if(this.i5 != this.i1)
               {
                  this.i1 = -1;
                  this.i4 += -4;
                  this.i0 = this.i4;
                  _loc1_ = mstate._mr32(this.i0);
                  this.i0 = _loc1_;
                  mstate._mw32(this.i0,_loc1_ + this.i1);
                  this.i1 = this.i0;
                  if(this.i1 <= 0)
                  {
                     this.i1 = cmodule.encrypt.__ZNSs4_Rep20_S_empty_rep_storageE;
                     while(true)
                     {
                        if(this.i5 != this.i1)
                        {
                           if(this.i5 != 0)
                           {
                              this.i1 = 0;
                              mstate.esp -= 8;
                              si32(this.i5,mstate.esp);
                              si32(this.i1,mstate.esp + 4);
                              state = 2;
                              mstate.esp -= 4;
                              FSM_pubrealloc.start();
                              return;
                           }
                        }
                        break;
                     }
                     addr0393:
                     this.i8 += 12;
                     si32(this.i8,this.i2);
                     break;
                  }
               }
               this.i1 = this.i8 + 12;
               si32(this.i1,this.i2);
               break;
            case 2:
               this.i1 = mstate.eax;
               mstate.esp += 8;
               §§goto(addr0393);
            default:
               throw "Invalid state in __ZNSs9_M_mutateEjjj";
         }
         this.i0 = 0;
         this.i1 = li32(this.i2);
         si32(this.i0,this.i1 + -4);
         this.i1 = li32(this.i2);
         si32(this.i3,this.i1 + -12);
         this.i1 = li32(this.i2);
         this.i1 += this.i3;
         si8(this.i0,this.i1);
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

