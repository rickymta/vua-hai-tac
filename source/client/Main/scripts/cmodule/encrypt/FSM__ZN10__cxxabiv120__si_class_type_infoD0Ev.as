package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZN10__cxxabiv120__si_class_type_infoD0Ev extends Machine
   {
      
      public static const intRegCount:int = 2;
      
      public static const NumberRegCount:int = 0;
      
      public var i0:int;
      
      public var i1:int;
      
      public function FSM__ZN10__cxxabiv120__si_class_type_infoD0Ev()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:FSM__ZN10__cxxabiv120__si_class_type_infoD0Ev = null;
         _loc1_ = new FSM__ZN10__cxxabiv120__si_class_type_infoD0Ev();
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
               this.i0 = cmodule.encrypt.__ZTVSt9type_info;
               this.i1 = li32(mstate.ebp + 8);
               this.i0 += 8;
               si32(this.i0,this.i1);
               if(this.i1 != 0)
               {
                  this.i0 = 0;
                  mstate.esp -= 8;
                  si32(this.i1,mstate.esp);
                  si32(this.i0,mstate.esp + 4);
                  state = 1;
                  mstate.esp -= 4;
                  FSM_pubrealloc.start();
                  return;
               }
               break;
            case 1:
               this.i0 = mstate.eax;
               mstate.esp += 8;
               break;
            default:
               throw "Invalid state in __ZN10__cxxabiv120__si_class_type_infoD0Ev";
         }
         mstate.esp = mstate.ebp;
         mstate.ebp = li32(mstate.esp);
         mstate.esp += 4;
         mstate.esp += 4;
         mstate.gworker = caller;
      }
   }
}

