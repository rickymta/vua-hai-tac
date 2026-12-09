package cmodule.encrypt
{
   import avm2.intrinsics.memory.li32;
   import avm2.intrinsics.memory.si32;
   
   public final class FSM___umoddi3 extends Machine
   {
      
      public function FSM___umoddi3()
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
         cmodule.encrypt.mstate.esp -= 4;
         si32(cmodule.encrypt.mstate.ebp,cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.ebp = cmodule.encrypt.mstate.esp;
         cmodule.encrypt.mstate.esp -= 8;
         _loc1_ = cmodule.encrypt.mstate.ebp + -8;
         cmodule.encrypt.mstate.esp -= 20;
         _loc2_ = li32(cmodule.encrypt.mstate.ebp + 8);
         _loc3_ = li32(cmodule.encrypt.mstate.ebp + 12);
         _loc4_ = li32(cmodule.encrypt.mstate.ebp + 16);
         _loc5_ = li32(cmodule.encrypt.mstate.ebp + 20);
         si32(_loc2_,cmodule.encrypt.mstate.esp);
         si32(_loc3_,cmodule.encrypt.mstate.esp + 4);
         si32(_loc4_,cmodule.encrypt.mstate.esp + 8);
         si32(_loc5_,cmodule.encrypt.mstate.esp + 12);
         si32(_loc1_,cmodule.encrypt.mstate.esp + 16);
         cmodule.encrypt.mstate.esp -= 4;
         FSM___qdivrem.start();
         _loc1_ = int(cmodule.encrypt.mstate.eax);
         _loc1_ = int(cmodule.encrypt.mstate.edx);
         cmodule.encrypt.mstate.esp += 20;
         _loc1_ = li32(cmodule.encrypt.mstate.ebp + -8);
         _loc2_ = li32(cmodule.encrypt.mstate.ebp + -4);
         cmodule.encrypt.mstate.edx = _loc2_;
         cmodule.encrypt.mstate.eax = _loc1_;
         cmodule.encrypt.mstate.esp = cmodule.encrypt.mstate.ebp;
         cmodule.encrypt.mstate.ebp = li32(cmodule.encrypt.mstate.esp);
         cmodule.encrypt.mstate.esp += 4;
         cmodule.encrypt.mstate.esp += 4;
      }
   }
}

