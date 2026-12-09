package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   import avm2.intrinsics.memory.si8;
   
   public final class FSM_OPENSSL_cleanse extends Machine
   {
      
      public function FSM_OPENSSL_cleanse()
      {
         super();
      }
      
      public static function start() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 0;
         _loc1_ = li8(cmodule.encrypt._cleanse_ctr);
         _loc2_ = li32(cmodule.encrypt.mstate.ebp + 8);
         _loc3_ = li32(cmodule.encrypt.mstate.ebp + 12);
         if(_loc3_ != 0)
         {
            _loc4_ = 0;
            _loc5_ = _loc2_ + 1;
            do
            {
               _loc6_ = _loc5_ + _loc4_;
               _loc6_ = _loc6_ & 0x0F;
               _loc6_ = _loc1_ + _loc6_;
               _loc7_ = _loc2_ + _loc4_;
               si8(_loc1_,_loc7_);
               _loc1_ = _loc6_ + 17;
            }
            while(_loc4_ += 1, _loc4_ != _loc3_);
         }
         _loc4_ = _loc1_;
         loop2:
         while(true)
         {
            if(_loc3_ != 0)
            {
               _loc3_ += 1;
               while(true)
               {
                  _loc5_ = li8(_loc2_);
                  _loc6_ = _loc4_ & 0xFF;
                  _loc7_ = _loc2_;
                  if(_loc5_ == _loc6_)
                  {
                     _loc2_ = _loc7_;
                     break loop2;
                  }
                  _loc3_ += -1;
                  _loc2_ += 1;
                  if(_loc3_ != 1)
                  {
                     continue;
                  }
               }
               break;
            }
            _loc2_ = 0;
            break;
         }
         if(_loc2_ != 0)
         {
            _loc4_ = _loc1_ + _loc2_;
            _loc4_ = _loc4_ + 63;
         }
         si8(_loc4_,cmodule.encrypt._cleanse_ctr);
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

