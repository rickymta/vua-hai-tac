package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM__GLOBAL__I_allocator_inst_2E_cc extends Machine
   {
      
      public function FSM__GLOBAL__I_allocator_inst_2E_cc()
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
         _loc1_ = li8(cmodule.encrypt.__ZGVN9__gnu_cxx10__mt_allocIcE10_S_optionsE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVN9__gnu_cxx10__mt_allocIcE10_S_optionsE);
            cmodule.encrypt.mstate.esp -= 4;
            _loc1_ = cmodule.encrypt.__2E_str18192;
            si32(_loc1_,cmodule.encrypt.mstate.esp);
            cmodule.encrypt.mstate.esp -= 4;
            FSM_getenv.start();
            _loc1_ = int(cmodule.encrypt.mstate.eax);
            cmodule.encrypt.mstate.esp += 4;
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVN9__gnu_cxx10__mt_allocIwE10_S_optionsE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVN9__gnu_cxx10__mt_allocIwE10_S_optionsE);
            cmodule.encrypt.mstate.esp -= 4;
            _loc1_ = cmodule.encrypt.__2E_str18192;
            si32(_loc1_,cmodule.encrypt.mstate.esp);
            cmodule.encrypt.mstate.esp -= 4;
            FSM_getenv.start();
            _loc1_ = int(cmodule.encrypt.mstate.eax);
            cmodule.encrypt.mstate.esp += 4;
         }
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

