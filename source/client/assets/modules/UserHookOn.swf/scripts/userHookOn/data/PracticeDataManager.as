package userHookOn.data
{
   import game.manager.XmlManager;
   import util.Globalization;
   
   public class PracticeDataManager
   {
      
      public static const GOLD_NOTENOUGH:String = "GoldNotEnough";
      
      public static const NUM_NOTENOUGH:String = "NumNotEnough";
      
      public static const TIME_NOTENOUGH:String = "TimeNotEnough";
      
      public function PracticeDataManager()
      {
         super();
      }
      
      public static function getSpeedGold(param1:int) : int
      {
         if(param1 < 1)
         {
            return 0;
         }
         return param1;
      }
      
      public static function getSpeedFaseGlod(param1:int, param2:int) : int
      {
         var _loc3_:int = getSpeedGold(param1 + param2 - 1);
         return (getSpeedGold(param1) + _loc3_) * param2 / 2;
      }
      
      public static function getUpgrade12Gold(param1:int) : int
      {
         var vipXMLList:XMLList = null;
         var userVip:int = param1;
         vipXMLList = XmlManager.vipConfing.vip.(@level == userVip);
         if(userVip >= 3 && userVip < 5)
         {
            return int(vipXMLList.@hang_openDayCost);
         }
         if(userVip >= 5)
         {
            return int(vipXMLList.@hang_openDayCost.split(",")[0]);
         }
         return 0;
      }
      
      public static function getUpgrade24Gold(param1:int) : int
      {
         var vipXMLList:XMLList = null;
         var userVip:int = param1;
         vipXMLList = XmlManager.vipConfing.vip.(@level == userVip);
         if(userVip >= 5)
         {
            return int(vipXMLList.@hang_openDayCost.split(",")[1]);
         }
         return 0;
      }
      
      public static function getSpeedFailText(param1:String) : String
      {
         switch(param1)
         {
            case GOLD_NOTENOUGH:
               return Globalization.getString("practice.1");
            case NUM_NOTENOUGH:
               return Globalization.getString("practice.2");
            case TIME_NOTENOUGH:
               return Globalization.getString("practice.3");
            default:
               return Globalization.getString("practice.4");
         }
      }
   }
}

