package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNKSt9type_info15__is_function_pEv extends Machine
   {
      
      public function FSM__ZNKSt9type_info15__is_function_pEv()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:int = 0;
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 0;
         _loc1_ = 0;
         cmodule.encrypt.mstate.eax = _loc1_;
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

