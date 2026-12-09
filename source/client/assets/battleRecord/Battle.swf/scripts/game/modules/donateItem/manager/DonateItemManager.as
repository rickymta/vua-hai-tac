package game.modules.donateItem.manager
{
   import game.manager.XmlManager;
   
   public class DonateItemManager
   {
      
      public function DonateItemManager()
      {
         super();
      }
      
      public static function getAddItemTimes() : int
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return int(_loc1_.@addItemContributeTimes);
      }
      
      public static function getAddItemCost() : int
      {
         var _loc1_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         return int(_loc1_.@addItemContributeCost);
      }
      
      public static function isMaxLevel(param1:int) : Boolean
      {
         var _loc2_:XML = XmlManager.getXml("allblue_levelup").children()[0];
         var _loc3_:Array = String(_loc2_.@leveuplScore).split(",");
         var _loc4_:int = int(_loc3_.length);
         var _loc5_:Array = String(_loc3_[_loc4_ - 1]).split("|");
         var _loc6_:int = int(_loc5_[0]);
         if(param1 < _loc6_)
         {
            return false;
         }
         return true;
      }
   }
}

