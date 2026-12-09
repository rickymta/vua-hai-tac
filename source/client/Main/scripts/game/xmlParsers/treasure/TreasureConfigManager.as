package game.xmlParsers.treasure
{
   public class TreasureConfigManager
   {
      
      private static var _data:XML;
      
      public function TreasureConfigManager()
      {
         super();
      }
      
      public static function init(param1:XML) : void
      {
         _data = param1;
      }
      
      public static function get robMsgNum() : uint
      {
         return uint(_data.robMsgNum);
      }
      
      public static function get returnCostGoldPerSecond() : uint
      {
         return uint(_data.returnCostGoldPerSecond);
      }
      
      public static function get robCostGoldPerSecond() : uint
      {
         return uint(_data.robCostGoldPerSecond);
      }
      
      public static function get robCdTime() : uint
      {
         return uint(_data.robCdTime);
      }
      
      public static function get returnCdTime() : uint
      {
         return uint(_data.returnCdTime);
      }
      
      public static function get robTimes() : uint
      {
         return uint(_data.robTimes);
      }
      
      public static function get robbedTimes() : uint
      {
         return uint(_data.robbedTimes);
      }
      
      public static function get treasureNormalLimitLevel() : uint
      {
         return uint(_data.treasureNormalLimitLevel);
      }
      
      public static function get playHuntLag() : uint
      {
         return uint(_data.playHuntLag);
      }
      
      public static function get robLevels() : Array
      {
         return _data.robLevel.toString().split(",");
      }
      
      public static function get robValues() : Array
      {
         return _data.robValue.toString().split(",");
      }
      
      public static function get limitLevels() : Array
      {
         return _data.limitLevel.toString().split(",");
      }
      
      public static function get experienceRefreshTimeses() : Array
      {
         return _data.experienceRefreshTimes.toString().split(",");
      }
      
      public static function get goldRefreshTimeses() : Array
      {
         return _data.goldRefreshTimes.toString().split(",");
      }
      
      public static function get huntTimeses() : Array
      {
         return _data.huntTimes.toString().split(",");
      }
      
      public static function getRobValueByLevelGap(param1:int) : int
      {
         return getPhaseValueByNum(robLevels,robValues,param1);
      }
      
      public static function getHuntTimesByLevel(param1:int) : int
      {
         return getPhaseValueByNum(limitLevels,huntTimeses,param1);
      }
      
      public static function getExperienceRefreshTimesByLevel(param1:int) : int
      {
         return getPhaseValueByNum(limitLevels,experienceRefreshTimeses,param1);
      }
      
      public static function getGoldRefreshTimesByLevel(param1:int) : int
      {
         return getPhaseValueByNum(limitLevels,goldRefreshTimeses,param1);
      }
      
      private static function getPhaseValueByNum(param1:Array, param2:Array, param3:int) : int
      {
         var _loc4_:uint = param1.length;
         var _loc5_:int = -1;
         var _loc6_:uint = 0;
         while(_loc6_ < _loc4_)
         {
            _loc5_ = int(param2[_loc6_]);
            if(param3 < param1[_loc6_])
            {
               return _loc5_;
            }
            _loc6_++;
         }
         return _loc5_;
      }
   }
}

