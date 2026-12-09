package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM__ZNKSt9type_info10__do_catchEPKS_PPvj extends Machine
   {
      
      public function FSM__ZNKSt9type_info10__do_catchEPKS_PPvj()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 0;
         _loc1_ = li32(cmodule.encrypt.mstate.ebp + 8);
         _loc2_ = li32(cmodule.encrypt.mstate.ebp + 12);
         _loc1_ = li32(_loc1_ + 4);
         _loc2_ = li32(_loc2_ + 4);
         _loc1_ = _loc1_ == _loc2_ ? 1 : 0;
         _loc1_ &= 1;
         cmodule.encrypt.mstate.eax = _loc1_;
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

