package game.xmlParsers.copy
{
   public class TeamConfigManager
   {
      
      private static var _xml:XML;
      
      public function TeamConfigManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public static function getActivityTeamTotalAttackTimes() : int
      {
         return _xml.activityTeamTotalAttackTimes;
      }
      
      public static function getCopyTeamTotalAttackTimes() : int
      {
         return _xml.copyTeamTotalAttackTimes;
      }
   }
}

