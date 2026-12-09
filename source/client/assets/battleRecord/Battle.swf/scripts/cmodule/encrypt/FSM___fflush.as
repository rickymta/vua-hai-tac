package cmodule.encrypt
{
   import avm2.intrinsics.memory.li16;
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM___fflush extends Machine
   {
      
      public static const intRegCount:int = 6;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public var i2:int;
      
      public var i3:int;
      
      public var i4:int;
      
      public var i5:int;
      
      public function FSM___fflush()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM___fflush = null;
         _loc1_ = new FSM___fflush();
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
               if(this.i0 == 0)
               {
                  this.i0 = cmodule.encrypt.___sglue;
                  this.i1 = 0;
                  addr0078:
                  this.i2 = li32(this.i0 + 4);
                  this.i3 = li32(this.i0 + 8);
                  this.i4 = this.i2 + -1;
                  if(this.i4 <= -1)
                  {
                     while(true)
                     {
                        this.i0 = li32(this.i0);
                        if(this.i0 == 0)
                        {
                           break;
                        }
                        §§goto(addr0078);
                     }
                     mstate.eax = this.i1;
                     break;
                     addr0178:
                  }
                  this.i2 += -1;
                  addr00ba:
                  this.i4 = li16(this.i3 + 12);
                  this.i4 <<= 16;
                  this.i4 >>= 16;
                  this.i5 = this.i3;
                  if(this.i4 <= 0)
                  {
                     while(true)
                     {
                        this.i3 += 88;
                        this.i2 += -1;
                        if(this.i2 <= -1)
                        {
                           §§goto(addr0178);
                        }
                        §§goto(addr00ba);
                     }
                     break;
                     addr0153:
                  }
                  mstate.esp -= 4;
                  si32(this.i5,mstate.esp);
                  state = 1;
                  mstate.esp -= 4;
                  FSM___sflush.start();
                  return;
               }
               this.i1 = li16(this.i0 + 12);
               this.i1 &= 24;
               if(this.i1 == 0)
               {
                  this.i0 = 9;
                  si32(this.i0,cmodule.encrypt._val_2E_1088);
                  this.i0 = -1;
                  addr021d:
                  mstate.eax = this.i0;
                  break;
               }
               mstate.esp -= 4;
               si32(this.i0,mstate.esp);
               state = 2;
               mstate.esp -= 4;
               FSM___sflush.start();
               return;
            case 1:
               this.i4 = mstate.eax;
               mstate.esp += 4;
               this.i1 = this.i4 | this.i1;
               §§goto(addr0153);
            case 2:
               this.i0 = mstate.eax;
               mstate.esp += 4;
               §§goto(addr021d);
            default:
               throw "Invalid state in ___fflush";
         }
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

