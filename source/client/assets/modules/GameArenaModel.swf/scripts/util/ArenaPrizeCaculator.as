package util
{
   import MVC.model.ArenaMainDataProxy;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import model.PrizeInfoOfArena;
   
   public class ArenaPrizeCaculator
   {
      
      public function ArenaPrizeCaculator()
      {
         super();
      }
      
      public static function getPrize(param1:uint) : PrizeInfoOfArena
      {
         var _loc5_:uint = 0;
         var _loc6_:uint = 0;
         var _loc7_:uint = 0;
         var _loc10_:uint = 0;
         var _loc11_:XML = null;
         var _loc2_:uint = 1;
         var _loc3_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         var _loc4_:PrizeInfoOfArena = new PrizeInfoOfArena();
         var _loc8_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc9_:XML = XmlManager.arenaReward;
         if(_loc3_)
         {
            _loc2_ = _loc3_.arenaModel.activeRate;
            if(_loc2_ <= 0)
            {
               _loc2_ = 1;
            }
         }
         if(_loc9_ != null && param1 > 0)
         {
            _loc10_ = uint(_loc9_.children().length());
            if(param1 <= _loc10_)
            {
               _loc11_ = _loc9_.children()[param1 - 1];
               _loc4_.beili = uint(_loc11_.@belly) * _loc2_;
               _loc4_.yueli = _loc11_.@jichuyueli * _loc8_ * _loc2_;
               _loc4_.weiwang = uint(_loc11_.@shengwang) * _loc2_;
               return _loc4_;
            }
            _loc4_.beili = 0;
            _loc4_.weiwang = 0;
            _loc4_.yueli = 0;
            return _loc4_;
         }
         if(_loc8_ <= 0)
         {
            _loc8_ = 1;
         }
         else if(param1 == 1)
         {
            _loc5_ = 500000;
            _loc6_ = 5500;
            _loc7_ = 1000 * _loc8_;
         }
         else if(param1 == 2)
         {
            _loc5_ = 250000;
            _loc6_ = 4500;
            _loc7_ = 800 * _loc8_;
         }
         else if(param1 == 3)
         {
            _loc5_ = 250000;
            _loc6_ = 4250;
            _loc7_ = 800 * _loc8_;
         }
         else if(param1 == 4)
         {
            _loc5_ = 250000;
            _loc6_ = 4000;
            _loc7_ = 800 * _loc8_;
         }
         else if(param1 == 5)
         {
            _loc5_ = 250000;
            _loc6_ = 3750;
            _loc7_ = 800 * _loc8_;
         }
         else if(param1 == 6)
         {
            _loc5_ = 200000;
            _loc6_ = 3600;
            _loc7_ = 500 * _loc8_;
         }
         else if(param1 == 7)
         {
            _loc5_ = 200000;
            _loc6_ = 3500;
            _loc7_ = 500 * _loc8_;
         }
         else if(param1 == 8)
         {
            _loc5_ = 200000;
            _loc6_ = 3400;
            _loc7_ = 500 * _loc8_;
         }
         else if(param1 == 9)
         {
            _loc5_ = 200000;
            _loc6_ = 3300;
            _loc7_ = 500 * _loc8_;
         }
         else if(param1 == 10)
         {
            _loc5_ = 200000;
            _loc6_ = 3200;
            _loc7_ = 500 * _loc8_;
         }
         else if(param1 > 10 && param1 <= 400)
         {
            if(param1 > 10 && param1 <= 20)
            {
               _loc6_ = 2600 + (21 - param1) * 50;
               _loc5_ = 150000;
               _loc7_ = 400 * _loc8_;
            }
            else if(param1 > 20 && param1 <= 50)
            {
               _loc6_ = 2200 + (51 - param1) * 20;
               _loc5_ = 100000;
               _loc7_ = 300 * _loc8_;
            }
            else if(param1 > 50 && param1 <= 100)
            {
               _loc6_ = 1600 + (101 - param1) * 10;
               _loc5_ = 50000;
               _loc7_ = 200 * _loc8_;
            }
            else if(param1 > 100 && param1 <= 200)
            {
               _loc6_ = 1000 + (201 - param1) * 5;
               _loc5_ = 25000;
               _loc7_ = 150 * _loc8_;
            }
            else if(param1 > 200 && param1 <= 300)
            {
               _loc6_ = 600 + (301 - param1) * 2;
               _loc5_ = 10000;
               _loc7_ = 100 * _loc8_;
            }
            else
            {
               _loc6_ = 400 + (401 - param1) * 1;
               _loc5_ = 5000;
               _loc7_ = 50 * _loc8_;
            }
         }
         else if(param1 > 400 && param1 <= 500)
         {
            _loc6_ = 250;
            _loc5_ = 2500;
            _loc7_ = 25 * _loc8_;
         }
         else
         {
            _loc6_ = 100;
            _loc5_ = 1000;
            _loc7_ = 10 * _loc8_;
         }
         _loc4_.beili = _loc5_;
         _loc4_.weiwang = _loc6_;
         _loc4_.yueli = _loc7_;
         _loc4_.positon = param1;
         return _loc4_;
      }
   }
}

