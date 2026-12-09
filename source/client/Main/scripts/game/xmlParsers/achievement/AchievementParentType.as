package game.xmlParsers.achievement
{
   public class AchievementParentType
   {
      
      private static var _xml:XML;
      
      private static var instanceVec:Vector.<AchievementParentType>;
      
      private static var instances:Object = new Object();
      
      private var _protoData:XML;
      
      public function AchievementParentType(param1:Singleton)
      {
         super();
         if(!param1)
         {
            throw new Error("只能通过getAchievementParentType方法得到该类实例.");
         }
      }
      
      internal static function getAchievementParentType(param1:int) : AchievementParentType
      {
         var protoData:XML = null;
         var achievementParentTypeId:int = param1;
         var instance:AchievementParentType = instances[achievementParentTypeId];
         if(!instance)
         {
            protoData = _xml.achievementParentType.(@id == achievementParentTypeId)[0];
            if(!protoData)
            {
               throw new Error("错误成就父类型id：" + achievementParentTypeId);
            }
            instance = new AchievementParentType(new Singleton());
            instances[achievementParentTypeId] = instance;
            instance._protoData = protoData;
         }
         return instance;
      }
      
      internal static function getAllAchievementParentType() : Vector.<AchievementParentType>
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = 0;
         if(!instanceVec)
         {
            _loc1_ = uint(_xml.achievementParentType.length());
            instanceVec = new Vector.<AchievementParentType>();
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               instanceVec.push(getAchievementParentType(_xml.achievementParentType[_loc2_].@id));
               _loc2_++;
            }
         }
         return instanceVec;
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
      
      public function get subIds() : Array
      {
         if(this._protoData.@subIds == "")
         {
            return null;
         }
         return this._protoData.@subIds.split(",");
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
