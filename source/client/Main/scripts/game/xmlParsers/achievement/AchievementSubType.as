package game.xmlParsers.achievement
{
   public class AchievementSubType
   {
      
      private static var _xml:XML;
      
      private static var instances:Object = new Object();
      
      private var _protoData:XML;
      
      public function AchievementSubType(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("只能通过getAchievementSubType方法得到该类实例.");
         }
      }
      
      internal static function getAchievementSubType(param1:int) : AchievementSubType
      {
         var protoData:XML = null;
         var achievementSubTypeId:int = param1;
         var instance:AchievementSubType = instances[achievementSubTypeId];
         if(!instance)
         {
            protoData = _xml.achievementSubType.(@id == achievementSubTypeId)[0];
            if(!protoData)
            {
               throw new Error("错误成就子类型id：" + achievementSubTypeId);
            }
            instance = new AchievementSubType(new Singleton());
            instances[achievementSubTypeId] = instance;
            instance._protoData = protoData;
         }
         return instance;
      }
      
      internal static function getAchievementSubTypeByIds(param1:Array) : Vector.<AchievementSubType>
      {
         var _loc2_:Vector.<AchievementSubType> = new Vector.<AchievementSubType>();
         var _loc3_:uint = param1.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            _loc2_.push(getAchievementSubType(param1[_loc4_]));
            _loc4_++;
         }
         return _loc2_;
      }
      
      internal static function getAchievementSubTotalScoreBySubTypeId(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc4_:int = 0;
         var _loc3_:Array = getAchievementSubType(param1).achievementIds;
         for each(_loc4_ in _loc3_)
         {
            _loc2_ += AchievementManager.getAchievement(_loc4_).score;
         }
         return _loc2_;
      }
      
      internal static function init(param1:XML) : void
      {
         _xml = param1;
      }
      
      public function get id() : int
      {
         return this._protoData.@id;
      }
      
      public function get name() : String
      {
         return this._protoData.@name;
      }
      
      public function get icon() : String
      {
         return this._protoData.@icon;
      }
      
      public function get achievementIds() : Array
      {
         return this._protoData.@achievementIds.split(",");
      }
   }
}

class Singleton
{
   
   public function Singleton()
   {
      super();
   }
}
