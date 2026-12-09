package game.xmlParsers.achievement
{
   public class AchievementManager
   {
      
      public function AchievementManager()
      {
         super();
      }
      
      public static function initAchievementXML(param1:XML) : void
      {
         Achievement.init(param1);
      }
      
      public static function initAchievementParentTypeXML(param1:XML) : void
      {
         AchievementParentType.init(param1);
      }
      
      public static function initAchievementSubTypeXML(param1:XML) : void
      {
         AchievementSubType.init(param1);
      }
      
      public static function getAchievement(param1:int) : Achievement
      {
         return Achievement.getAchievementById(param1);
      }
      
      public static function getAchievementParentTypeById(param1:int) : AchievementParentType
      {
         return AchievementParentType.getAchievementParentType(param1);
      }
      
      public static function getAllAchievementParentType() : Vector.<AchievementParentType>
      {
         return AchievementParentType.getAllAchievementParentType();
      }
      
      public static function getAchievementSubTypeById(param1:int) : AchievementSubType
      {
         return AchievementSubType.getAchievementSubType(param1);
      }
      
      public static function getAchievementSubTypeByIds(param1:Array) : Vector.<AchievementSubType>
      {
         return AchievementSubType.getAchievementSubTypeByIds(param1);
      }
      
      public static function getSubTypeIdByAchievementId(param1:int, param2:int) : int
      {
         var _loc4_:int = 0;
         var _loc3_:Array = AchievementParentType.getAchievementParentType(param2).subIds;
         for each(_loc4_ in _loc3_)
         {
            if(AchievementSubType.getAchievementSubType(_loc4_).achievementIds.indexOf(param1.toString()) != -1)
            {
               return _loc4_;
            }
         }
         throw new Error("错误的成就ID" + param1 + "，该成就没有属于的子类型");
      }
      
      public static function getTotalScoreByParentTypeId(param1:int) : int
      {
         return Achievement.getTotalScoreByParentTypeId(param1);
      }
      
      public static function getAchievementSubTotalScoreBySubTypeId(param1:int) : int
      {
         return AchievementSubType.getAchievementSubTotalScoreBySubTypeId(param1);
      }
      
      public static function getAchievementIdsByParentTypeId(param1:int) : Array
      {
         return Achievement.getAchievementIdsByParentTypeId(param1);
      }
      
      public static function getAchievementIdsBySubTypeId(param1:int) : Array
      {
         return Achievement.getAchievementIdsBySubTypeId(param1);
      }
   }
}

