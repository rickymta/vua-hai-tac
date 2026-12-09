package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.li8;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM_MD5_Update extends Machine
   {
      
      public function FSM_MD5_Update()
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
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 0;
         _loc1_ = li32(cmodule.encrypt.mstate.ebp + 8);
         _loc2_ = li32(cmodule.encrypt.mstate.ebp + 12);
         _loc3_ = li32(cmodule.encrypt.mstate.ebp + 16);
         _loc4_ = _loc1_;
         if(_loc3_ != 0)
         {
            _loc5_ = li32(_loc1_ + 16);
            _loc6_ = _loc3_ << 3;
            _loc6_ = _loc5_ + _loc6_;
            _loc7_ = _loc1_ + 16;
            if(uint(_loc5_) > uint(_loc6_))
            {
               _loc5_ = li32(_loc1_ + 20);
               _loc5_ = _loc5_ + 1;
               si32(_loc5_,_loc1_ + 20);
            }
            _loc5_ = li32(_loc1_ + 20);
            _loc8_ = _loc3_ >>> 29;
            _loc5_ += _loc8_;
            si32(_loc5_,_loc1_ + 20);
            si32(_loc6_,_loc7_);
            _loc5_ = li32(_loc1_ + 88);
            _loc7_ = _loc1_ + 88;
            loop3:
            while(true)
            {
               if(_loc5_ != 0)
               {
                  _loc8_ = _loc5_ + _loc3_;
                  _loc9_ = _loc5_ & 3;
                  _loc5_ >>>= 2;
                  _loc10_ = _loc1_ + 24;
                  if(uint(_loc8_) >= uint(64))
                  {
                     _loc6_ = _loc5_ << 2;
                     _loc6_ = _loc1_ + _loc6_;
                     _loc8_ = li32(_loc6_ + 24);
                     _loc6_ += 24;
                     while(true)
                     {
                        if(_loc9_ <= 1)
                        {
                           if(_loc9_ != 0)
                           {
                              if(_loc9_ != 1)
                              {
                                 addr0221:
                                 si32(_loc8_,_loc6_);
                                 _loc6_ = _loc5_ + 1;
                                 if(uint(_loc6_) >= uint(16))
                                 {
                                    _loc6_ = _loc2_;
                                 }
                                 else
                                 {
                                    _loc8_ = _loc2_;
                                    addr024d:
                                    _loc2_ = _loc8_;
                                    _loc5_ = 0;
                                    _loc8_ = _loc6_ << 2;
                                    _loc8_ = _loc4_ + _loc8_;
                                    _loc9_ = _loc2_;
                                    do
                                    {
                                       _loc11_ = _loc9_ + _loc5_;
                                       _loc11_ = li32(_loc11_);
                                       _loc12_ = _loc8_ + _loc5_;
                                       si32(_loc11_,_loc12_ + 24);
                                       _loc5_ += 4;
                                       _loc6_ += 1;
                                    }
                                    while(uint(_loc6_) <= uint(15));
                                    _loc6_ = _loc5_ << 0;
                                    _loc6_ = _loc6_ + _loc2_;
                                 }
                                 addr02be:
                                 _loc2_ = _loc6_;
                                 _loc5_ = 1;
                                 cmodule.encrypt.mstate.esp -= 12;
                                 si32(_loc1_,cmodule.encrypt.mstate.esp);
                                 si32(_loc10_,cmodule.encrypt.mstate.esp + 4);
                                 si32(_loc5_,cmodule.encrypt.mstate.esp + 8);
                                 cmodule.encrypt.mstate.esp -= 4;
                                 FSM_md5_block_host_order.start();
                                 cmodule.encrypt.mstate.esp += 12;
                                 _loc5_ = li32(_loc7_);
                                 _loc3_ += _loc5_;
                                 _loc5_ = 0;
                                 si32(_loc5_,_loc7_);
                                 _loc3_ += -64;
                                 if(uint(_loc3_) <= uint(63))
                                 {
                                    break loop3;
                                 }
                                 addr0354:
                                 cmodule.encrypt.mstate.esp -= 12;
                                 _loc5_ = _loc3_ >>> 6;
                                 si32(_loc1_,cmodule.encrypt.mstate.esp);
                                 si32(_loc2_,cmodule.encrypt.mstate.esp + 4);
                                 si32(_loc5_,cmodule.encrypt.mstate.esp + 8);
                                 _loc5_ = _loc3_ & -64;
                                 cmodule.encrypt.mstate.esp -= 4;
                                 FSM_md5_block_host_order.start();
                                 cmodule.encrypt.mstate.esp += 12;
                                 _loc3_ -= _loc5_;
                                 _loc2_ += _loc5_;
                                 break loop3;
                              }
                           }
                           else
                           {
                              _loc8_ = li8(_loc2_);
                              _loc2_ += 1;
                           }
                           _loc9_ = li8(_loc2_);
                           _loc9_ = _loc9_ << 8;
                           _loc2_ += 1;
                           _loc8_ = _loc9_ | _loc8_;
                        }
                        else if(_loc9_ != 2)
                        {
                           if(_loc9_ == 3)
                           {
                              break;
                           }
                           §§goto(addr0221);
                        }
                        _loc9_ = li8(_loc2_);
                        _loc9_ = _loc9_ << 16;
                        _loc2_ += 1;
                        _loc8_ = _loc9_ | _loc8_;
                        break;
                     }
                     _loc9_ = li8(_loc2_);
                     _loc9_ = _loc9_ << 24;
                     _loc8_ = _loc9_ | _loc8_;
                     si32(_loc8_,_loc6_);
                     _loc6_ = _loc5_ + 1;
                     _loc8_ = _loc2_ + 1;
                     if(uint(_loc6_) >= uint(16))
                     {
                        _loc6_ = _loc8_;
                     }
                     else
                     {
                        §§goto(addr024d);
                     }
                     §§goto(addr02be);
                  }
                  else
                  {
                     si32(_loc8_,_loc7_);
                     _loc7_ = _loc9_ + _loc3_;
                     if(uint(_loc7_) <= uint(3))
                     {
                        _loc4_ = _loc5_ << 2;
                        _loc1_ += _loc4_;
                        _loc4_ = li32(_loc1_ + 24);
                        _loc1_ += 24;
                        if(_loc9_ != 0)
                        {
                           if(_loc9_ != 1)
                           {
                              if(_loc9_ == 2)
                              {
                                 _loc3_ = _loc4_;
                                 addr0481:
                                 _loc2_ = li8(_loc2_);
                                 _loc2_ <<= 16;
                                 _loc2_ |= _loc3_;
                              }
                              else
                              {
                                 _loc2_ = _loc4_;
                              }
                           }
                           else
                           {
                              addr0459:
                              _loc5_ = li8(_loc2_);
                              _loc5_ = _loc5_ << 8;
                              _loc2_ += 1;
                              _loc4_ = _loc5_ | _loc4_;
                              if(_loc3_ != 1)
                              {
                                 _loc3_ = _loc4_;
                                 §§goto(addr0481);
                              }
                              else
                              {
                                 _loc2_ = _loc4_;
                                 addr0492:
                              }
                           }
                        }
                        else
                        {
                           _loc4_ = li8(_loc2_);
                           _loc5_ = _loc3_ + -1;
                           _loc2_ += 1;
                           if(_loc3_ != 1)
                           {
                              _loc3_ = _loc5_;
                              §§goto(addr0459);
                           }
                           else
                           {
                              _loc2_ = _loc4_;
                           }
                        }
                        si32(_loc2_,_loc1_);
                        addr049b:
                     }
                     else
                     {
                        _loc3_ = _loc8_ & 3;
                        _loc7_ = _loc8_ >>> 2;
                        if(_loc9_ != 0)
                        {
                           _loc6_ = _loc5_ << 2;
                           _loc6_ = _loc1_ + _loc6_;
                           _loc6_ = li32(_loc6_ + 24);
                        }
                        while(true)
                        {
                           if(_loc9_ <= 1)
                           {
                              if(_loc9_ != 0)
                              {
                                 if(_loc9_ != 1)
                                 {
                                    §§goto(addr0608);
                                 }
                              }
                              else
                              {
                                 _loc6_ = li8(_loc2_);
                                 _loc2_ += 1;
                              }
                              _loc8_ = li8(_loc2_);
                              _loc8_ = _loc8_ << 8;
                              _loc2_ += 1;
                              _loc6_ = _loc8_ | _loc6_;
                           }
                           else if(_loc9_ != 2)
                           {
                              if(_loc9_ == 3)
                              {
                                 break;
                              }
                              addr0608:
                              _loc8_ = _loc5_ << 2;
                              _loc8_ = _loc1_ + _loc8_;
                              si32(_loc6_,_loc8_ + 24);
                              _loc5_ += 1;
                              if(uint(_loc5_) < uint(_loc7_))
                              {
                                 addr05a0:
                                 _loc6_ = 0;
                                 _loc8_ = _loc5_ << 2;
                                 _loc4_ += _loc8_;
                                 _loc8_ = _loc2_;
                                 do
                                 {
                                    _loc9_ = _loc8_ + _loc6_;
                                    _loc9_ = li32(_loc9_);
                                    _loc10_ = _loc4_ + _loc6_;
                                    si32(_loc9_,_loc10_ + 24);
                                    _loc6_ += 4;
                                    _loc5_ += 1;
                                 }
                                 while(uint(_loc5_) < uint(_loc7_));
                                 _loc4_ = _loc6_ << 0;
                                 _loc2_ = _loc4_ + _loc2_;
                              }
                              §§goto(addr0649);
                           }
                           _loc8_ = li8(_loc2_);
                           _loc8_ = _loc8_ << 16;
                           _loc2_ += 1;
                           _loc6_ = _loc8_ | _loc6_;
                           break;
                        }
                        _loc8_ = li8(_loc2_);
                        _loc9_ = _loc5_ << 2;
                        _loc8_ <<= 24;
                        _loc9_ = _loc1_ + _loc9_;
                        _loc6_ = _loc8_ | _loc6_;
                        si32(_loc6_,_loc9_ + 24);
                        _loc5_ += 1;
                        _loc2_ += 1;
                        if(uint(_loc5_) < uint(_loc7_))
                        {
                           §§goto(addr05a0);
                        }
                        addr0649:
                        _loc4_ = _loc5_;
                        if(_loc3_ != 0)
                        {
                           _loc7_ = _loc2_ + _loc3_;
                           while(true)
                           {
                              if(_loc3_ != 1)
                              {
                                 if(_loc3_ != 3)
                                 {
                                    if(_loc3_ != 2)
                                    {
                                       _loc2_ = 0;
                                       _loc3_ = _loc4_ << 2;
                                       _loc3_ = _loc1_ + _loc3_;
                                       si32(_loc2_,_loc3_ + 24);
                                       break;
                                    }
                                    _loc2_ = 0;
                                    _loc3_ = _loc7_;
                                 }
                                 else
                                 {
                                    _loc2_ = _loc3_ + _loc2_;
                                    _loc3_ = li8(_loc2_ + -1);
                                    _loc7_ = _loc2_ + -1;
                                    _loc2_ = _loc3_ << 16;
                                    _loc3_ = _loc7_;
                                 }
                                 _loc7_ = li8(_loc3_ + -1);
                                 _loc7_ = _loc7_ << 8;
                                 _loc2_ = _loc7_ | _loc2_;
                                 _loc3_ += -1;
                              }
                              else
                              {
                                 _loc2_ = 0;
                                 _loc3_ = _loc7_;
                              }
                              _loc3_ = li8(_loc3_ + -1);
                              _loc4_ <<= 2;
                              _loc4_ = _loc1_ + _loc4_;
                              _loc2_ = _loc3_ | _loc2_;
                              si32(_loc2_,_loc4_ + 24);
                              §§goto(addr049b);
                           }
                        }
                        §§goto(addr0829);
                     }
                     §§goto(addr0829);
                  }
               }
               else if(uint(_loc3_) <= uint(63))
               {
                  break;
               }
               §§goto(addr0354);
            }
            _loc5_ = _loc2_;
            if(_loc3_ != 0)
            {
               si32(_loc3_,_loc7_);
               _loc6_ = _loc3_ & 3;
               _loc7_ = _loc3_ >>> 2;
               _loc8_ = _loc1_ + 24;
               if(uint(_loc3_) >= uint(4))
               {
                  _loc3_ = _loc8_ = 0;
                  do
                  {
                     _loc9_ = _loc5_ + _loc3_;
                     _loc9_ = li32(_loc9_);
                     _loc10_ = _loc4_ + _loc3_;
                     si32(_loc9_,_loc10_ + 24);
                     _loc3_ += 4;
                  }
                  while(_loc8_ += 1, _loc8_ != _loc7_);
                  _loc4_ = _loc8_ << 2;
                  _loc1_ += _loc4_;
                  _loc3_ <<= 0;
                  _loc2_ = _loc3_ + _loc2_;
                  _loc1_ += 24;
               }
               else
               {
                  _loc1_ = _loc8_;
               }
               _loc3_ = _loc2_ + _loc6_;
               while(true)
               {
                  if(_loc6_ != 1)
                  {
                     if(_loc6_ != 3)
                     {
                        if(_loc6_ != 2)
                        {
                           _loc2_ = 0;
                           break;
                        }
                        _loc2_ = 0;
                     }
                     else
                     {
                        _loc2_ = _loc6_ + _loc2_;
                        _loc3_ = li8(_loc2_ + -1);
                        _loc4_ = _loc2_ + -1;
                        _loc2_ = _loc3_ << 16;
                        _loc3_ = _loc4_;
                     }
                     _loc4_ = li8(_loc3_ + -1);
                     _loc4_ = _loc4_ << 8;
                     _loc2_ = _loc4_ | _loc2_;
                     _loc3_ += -1;
                  }
                  else
                  {
                     _loc2_ = 0;
                  }
                  _loc3_ = li8(_loc3_ + -1);
                  _loc2_ = _loc3_ | _loc2_;
                  break;
               }
               §§goto(addr0492);
            }
         }
         addr0829:
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

