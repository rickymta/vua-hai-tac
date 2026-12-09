package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM_localeconv extends Machine
   {
      
      public function FSM_localeconv()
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
         _loc1_ = li8(cmodule.encrypt.___mlocale_changed_2E_b);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.___mlocale_changed_2E_b);
         }
         _loc1_ = li8(cmodule.encrypt.___nlocale_changed_2E_b);
         if(_loc1_ == 0)
         {
            _loc1_ = cmodule.encrypt.__2E_str20159;
            si32(_loc1_,cmodule.encrypt._ret_2E_1142_2E_0);
            _loc1_ = cmodule.encrypt.__2E_str45;
            si32(_loc1_,cmodule.encrypt._ret_2E_1142_2E_1);
            _loc1_ = cmodule.encrypt._numempty22;
            si32(_loc1_,cmodule.encrypt._ret_2E_1142_2E_2);
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.___nlocale_changed_2E_b);
         }
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

