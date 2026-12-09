package warena.util
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.model.PrizeInfoOfArena;
   
   public class ArenaPrizeCaculator
   {
      
      public function ArenaPrizeCaculator()
      {
         super();
      }
      
      public static function getPrize(param1:uint) : PrizeInfoOfArena
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:XML = null;
         var _loc7_:uint = 1;
         var _loc8_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         var _loc9_:PrizeInfoOfArena = new PrizeInfoOfArena();
         var _loc10_:int = int(MainData.getInstance().groupData.roleModle.level);
         var _loc11_:XML = XmlManager.worldArenaReward;
         if(_loc8_)
         {
            _loc7_ = _loc8_.arenaModel.activeRate;
            if(_loc7_ <= 0)
            {
               _loc7_ = 1;
            }
         }
         if(_loc11_ != null && param1 > 0)
         {
            _loc5_ = uint(_loc11_.children().length());
            if(param1 <= _loc5_)
            {
               _loc6_ = _loc11_.children()[param1 - 1];
               _loc9_.beili = uint(_loc6_.@belly) * _loc7_;
               _loc9_.yueli = _loc6_.@jichuyueli * _loc10_ * _loc7_;
               _loc9_.weiwang = uint(_loc6_.@shengwang) * _loc7_;
               _loc9_.gold = uint(_loc6_.@gold);
               _loc9_.prizeItem = _loc6_.@items ? String(_loc6_.@items).split(",") : [];
               return _loc9_;
            }
            _loc9_.beili = 0;
            _loc9_.weiwang = 0;
            _loc9_.yueli = 0;
            return _loc9_;
         }
         if(_loc10_ <= 0)
         {
            _loc10_ = 1;
         }
         else if(param1 == 1)
         {
            _loc2_ = 500000;
            _loc3_ = 5500;
            _loc4_ = 1000 * _loc10_;
         }
         else if(param1 == 2)
         {
            _loc2_ = 250000;
            _loc3_ = 4500;
            _loc4_ = 800 * _loc10_;
         }
         else if(param1 == 3)
         {
            _loc2_ = 250000;
            _loc3_ = 4250;
            _loc4_ = 800 * _loc10_;
         }
         else if(param1 == 4)
         {
            _loc2_ = 250000;
            _loc3_ = 4000;
            _loc4_ = 800 * _loc10_;
         }
         else if(param1 == 5)
         {
            _loc2_ = 250000;
            _loc3_ = 3750;
            _loc4_ = 800 * _loc10_;
         }
         else if(param1 == 6)
         {
            _loc2_ = 200000;
            _loc3_ = 3600;
            _loc4_ = 500 * _loc10_;
         }
         else if(param1 == 7)
         {
            _loc2_ = 200000;
            _loc3_ = 3500;
            _loc4_ = 500 * _loc10_;
         }
         else if(param1 == 8)
         {
            _loc2_ = 200000;
            _loc3_ = 3400;
            _loc4_ = 500 * _loc10_;
         }
         else if(param1 == 9)
         {
            _loc2_ = 200000;
            _loc3_ = 3300;
            _loc4_ = 500 * _loc10_;
         }
         else if(param1 == 10)
         {
            _loc2_ = 200000;
            _loc3_ = 3200;
            _loc4_ = 500 * _loc10_;
         }
         else if(param1 > 10 && param1 <= 400)
         {
            if(param1 > 10 && param1 <= 20)
            {
               _loc3_ = 2600 + (21 - param1) * 50;
               _loc2_ = 150000;
               _loc4_ = 400 * _loc10_;
            }
            else if(param1 > 20 && param1 <= 50)
            {
               _loc3_ = 2200 + (51 - param1) * 20;
               _loc2_ = 100000;
               _loc4_ = 300 * _loc10_;
            }
            else if(param1 > 50 && param1 <= 100)
            {
               _loc3_ = 1600 + (101 - param1) * 10;
               _loc2_ = 50000;
               _loc4_ = 200 * _loc10_;
            }
            else if(param1 > 100 && param1 <= 200)
            {
               _loc3_ = 1000 + (201 - param1) * 5;
               _loc2_ = 25000;
               _loc4_ = 150 * _loc10_;
            }
            else if(param1 > 200 && param1 <= 300)
            {
               _loc3_ = 600 + (301 - param1) * 2;
               _loc2_ = 10000;
               _loc4_ = 100 * _loc10_;
            }
            else
            {
               _loc3_ = 400 + (401 - param1) * 1;
               _loc2_ = 5000;
               _loc4_ = 50 * _loc10_;
            }
         }
         else if(param1 > 400 && param1 <= 500)
         {
            _loc3_ = 250;
            _loc2_ = 2500;
            _loc4_ = 25 * _loc10_;
         }
         else
         {
            _loc3_ = 100;
            _loc2_ = 1000;
            _loc4_ = 10 * _loc10_;
         }
         _loc9_.beili = _loc2_;
         _loc9_.weiwang = _loc3_;
         _loc9_.yueli = _loc4_;
         _loc9_.positon = param1;
         return _loc9_;
      }
   }
}

