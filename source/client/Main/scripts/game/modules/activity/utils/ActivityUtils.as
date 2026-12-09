package game.modules.activity.utils
{
   import game.manager.XmlManager;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ActivityUtils
   {
      
      public static const PRIZE_WIN_WIDTH:int = 640;
      
      public static const PRIZE_WIN_HEIGHT:int = 552;
      
      public static const LIST_NUM:int = 10;
      
      public static const PLAYER_MAX:int = 30;
      
      private static const ONE_DAY_MMS:Number = 86400000;
      
      public function ActivityUtils()
      {
         super();
      }
      
      public static function getOffLineTextByDays(param1:int, param2:Number) : String
      {
         var _loc3_:Number = NaN;
         var _loc4_:int = 0;
         if(param1 == 0)
         {
            return Globalization.getString("union.64");
         }
         if(param1 == 1)
         {
            return Globalization.getString("union.64");
         }
         if(param1 == 2)
         {
            _loc3_ = TimeManager.getInstance().getTime();
            _loc4_ = Math.ceil((_loc3_ - param2) / ONE_DAY_MMS) - 1;
            if(_loc4_ > 30)
            {
               return Globalization.getString("union.80");
            }
            if(_loc4_ == 0)
            {
               return Globalization.getString("union.78");
            }
            return StringUtil.substitute(Globalization.getString("union.79"),_loc4_);
         }
         return Globalization.getString("union.64");
      }
      
      public static function getTeamBattlePrizeIds(param1:int, param2:int) : Array
      {
         var xml:XML = null;
         var periodId:int = param1;
         var prizeType:int = param2;
         xml = XmlManager.getXml("teamConquest").children().(@id == periodId)[0];
         if(!xml)
         {
            return null;
         }
         if(prizeType == 0)
         {
            return xml.@prizeId.split(",");
         }
         if(prizeType == 1)
         {
            return xml.@scorePrize.split(",");
         }
         return null;
      }
      
      public static function getPrizeDesc(param1:int) : String
      {
         switch(param1)
         {
            case 0:
               return Globalization.getString("ServiceChallenge.34");
            case 1:
               return Globalization.getString("ServiceChallenge.33");
            case 2:
               return Globalization.getString("ServiceChallenge.32");
            case 3:
               return Globalization.getString("ServiceChallenge.31");
            case 4:
               return Globalization.getString("ServiceChallenge.30");
            case 5:
               return Globalization.getString("ServiceChallenge.29");
            default:
               return Globalization.getString("ServiceChallenge.29");
         }
      }
   }
}

