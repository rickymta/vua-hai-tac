package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM_MD5_Final extends Machine
   {
      
      public function FSM_MD5_Final()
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
         var _loc8_:int = 0;
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 0;
         _loc1_ = li32(cmodule.encrypt.mstate.ebp + 12);
         _loc2_ = li32(_loc1_ + 88);
         _loc3_ = _loc2_ & 3;
         _loc2_ >>>= 2;
         _loc4_ = _loc1_ + 88;
         _loc5_ = _loc1_ + 24;
         _loc6_ = li32(cmodule.encrypt.mstate.ebp + 8);
         if(_loc3_ == 0)
         {
            _loc7_ = 0;
         }
         else
         {
            _loc7_ = _loc2_ << 2;
            _loc7_ = _loc1_ + _loc7_;
            _loc7_ = li32(_loc7_ + 24);
         }
         while(true)
         {
            if(_loc3_ <= 1)
            {
               if(_loc3_ != 0)
               {
                  if(_loc3_ != 1)
                  {
                     §§goto(addr0101);
                  }
                  _loc3_ = cmodule.encrypt._end_2E_2092;
               }
               else
               {
                  _loc3_ = cmodule.encrypt._end_2E_2092;
                  _loc7_ = 128;
                  _loc3_ += 1;
               }
               _loc8_ = li8(_loc3_);
               _loc8_ = _loc8_ << 8;
               _loc3_ += 1;
               _loc7_ = _loc8_ | _loc7_;
            }
            else if(_loc3_ != 2)
            {
               if(_loc3_ == 3)
               {
                  _loc3_ = cmodule.encrypt._end_2E_2092;
                  break;
               }
               addr0101:
               _loc3_ = _loc7_;
               §§goto(addr0158);
            }
            else
            {
               _loc3_ = cmodule.encrypt._end_2E_2092;
            }
            _loc8_ = li8(_loc3_);
            _loc8_ = _loc8_ << 16;
            _loc3_ += 1;
            _loc7_ = _loc8_ | _loc7_;
            break;
         }
         _loc3_ = li8(_loc3_);
         _loc3_ <<= 24;
         _loc3_ |= _loc7_;
         addr0158:
         _loc7_ = _loc2_ << 2;
         _loc7_ = _loc1_ + _loc7_;
         si32(_loc3_,_loc7_ + 24);
         _loc2_ += 1;
         loop2:
         while(true)
         {
            if(_loc2_ <= 14)
            {
               while(true)
               {
                  if(_loc2_ > 13)
                  {
                     break loop2;
                  }
               }
               break;
               addr0278:
            }
            else
            {
               _loc3_ = _loc5_;
               if(_loc2_ <= 15)
               {
                  _loc7_ = 0;
                  _loc2_ <<= 2;
                  _loc2_ = _loc1_ + _loc2_;
                  si32(_loc7_,_loc2_ + 24);
                  cmodule.encrypt.mstate.esp -= 12;
                  _loc2_ = 1;
                  si32(_loc1_,cmodule.encrypt.mstate.esp);
                  si32(_loc3_,cmodule.encrypt.mstate.esp + 4);
                  si32(_loc2_,cmodule.encrypt.mstate.esp + 8);
                  cmodule.encrypt.mstate.esp -= 4;
                  FSM_md5_block_host_order.start();
                  cmodule.encrypt.mstate.esp += 12;
                  _loc2_ = _loc7_;
               }
               else
               {
                  _loc2_ = 1;
                  cmodule.encrypt.mstate.esp -= 12;
                  si32(_loc1_,cmodule.encrypt.mstate.esp);
                  si32(_loc3_,cmodule.encrypt.mstate.esp + 4);
                  si32(_loc2_,cmodule.encrypt.mstate.esp + 8);
                  cmodule.encrypt.mstate.esp -= 4;
                  FSM_md5_block_host_order.start();
                  cmodule.encrypt.mstate.esp += 12;
                  _loc2_ = 0;
               }
            }
            _loc3_ = 0;
            _loc7_ = _loc2_ << 2;
            _loc7_ = _loc1_ + _loc7_;
            si32(_loc3_,_loc7_ + 24);
            _loc2_ += 1;
            §§goto(addr0278);
         }
         _loc2_ = 1;
         _loc3_ = li32(_loc1_ + 16);
         si32(_loc3_,_loc1_ + 80);
         _loc3_ = li32(_loc1_ + 20);
         si32(_loc3_,_loc1_ + 84);
         cmodule.encrypt.mstate.esp -= 12;
         si32(_loc1_,cmodule.encrypt.mstate.esp);
         si32(_loc5_,cmodule.encrypt.mstate.esp + 4);
         si32(_loc2_,cmodule.encrypt.mstate.esp + 8);
         cmodule.encrypt.mstate.esp -= 4;
         FSM_md5_block_host_order.start();
         cmodule.encrypt.mstate.esp += 12;
         _loc2_ = li32(_loc1_);
         si32(_loc2_,_loc6_);
         _loc2_ = li32(_loc1_ + 4);
         si32(_loc2_,_loc6_ + 4);
         _loc2_ = li32(_loc1_ + 8);
         si32(_loc2_,_loc6_ + 8);
         _loc1_ = li32(_loc1_ + 12);
         si32(_loc1_,_loc6_ + 12);
         _loc1_ = 0;
         si32(_loc1_,_loc4_);
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

