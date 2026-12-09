package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM__GLOBAL__I__ZN14__gnu_internal12locale_mutexE extends Machine
   {
      
      public function FSM__GLOBAL__I__ZN14__gnu_internal12locale_mutexE()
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
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7num_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7num_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7num_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7num_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8numpunctIcE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8numpunctIcE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7num_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7num_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7num_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7num_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8numpunctIwE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8numpunctIwE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7collateIcE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7collateIcE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt7collateIwE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt7collateIwE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt11__timepunctIcE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt11__timepunctIcE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8time_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8time_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt11__timepunctIwE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt11__timepunctIwE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8time_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8time_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8time_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt9money_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt9money_getIcSt19istreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt9money_putIcSt19ostreambuf_iteratorIcSt11char_traitsIcEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt10moneypunctIcLb0EE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt10moneypunctIcLb0EE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt10moneypunctIcLb1EE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt10moneypunctIcLb1EE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt9money_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt9money_getIwSt19istreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt9money_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt9money_putIwSt19ostreambuf_iteratorIwSt11char_traitsIwEEE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt10moneypunctIwLb0EE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt10moneypunctIwLb0EE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt10moneypunctIwLb1EE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt10moneypunctIwLb1EE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8messagesIcE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8messagesIcE2idE);
         }
         _loc1_ = li8(cmodule.encrypt.__ZGVNSt8messagesIwE2idE);
         if(_loc1_ == 0)
         {
            _loc1_ = 1;
            si8(_loc1_,cmodule.encrypt.__ZGVNSt8messagesIwE2idE);
         }
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

