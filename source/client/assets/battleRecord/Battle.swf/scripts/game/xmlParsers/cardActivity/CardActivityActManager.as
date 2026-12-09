package game.xmlParsers.cardActivity
{
   public class CardActivityActManager
   {
      
      private static var _xml:XML;
      
      private static var _activityMap:Vector.<CardActivityAct>;
      
      private static var _instance:CardActivityActManager;
      
      public function CardActivityActManager()
      {
         super();
      }
      
      public static function getInstance() : CardActivityActManager
      {
         if(_instance == null)
         {
            _instance = new CardActivityActManager();
         }
         return _instance;
      }
      
      public function initData(param1:XML) : void
      {
         var _loc2_:XML = null;
         _xml = param1;
         _activityMap = Vector.<CardActivityAct>([]);
         for each(_loc2_ in _xml.children())
         {
            _activityMap.push(new CardActivityAct(_loc2_));
         }
      }
      
      public function getActivityByID(param1:int) : CardActivityAct
      {
         var _loc2_:CardActivityAct = null;
         for each(_loc2_ in _activityMap)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getAllActivities() : Vector.<CardActivityAct>
      {
         return _activityMap;
      }
      
      public function isActive() : Number
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.surplusTime();
            }
         }
         return 0;
      }
      
      public function getCardId() : String
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.cardSetId;
            }
         }
         return "";
      }
      
      public function getIntroduce() : String
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.introduce;
            }
         }
         return "";
      }
      
      public function getOpenLevel() : int
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.openLevel;
            }
         }
         return 0;
      }
      
      public function getActCheckTime(param1:Number) : Boolean
      {
         var _loc2_:CardActivityAct = null;
         for each(_loc2_ in _activityMap)
         {
            if(_loc2_.isActive())
            {
               return _loc2_.isCheckActiveTimes(param1);
            }
         }
         return false;
      }
      
      public function getTimeInfo() : String
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.timeInfo;
            }
         }
         return "";
      }
      
      public function getActiveHoliday() : CardActivityAct
      {
         var _loc1_:CardActivityAct = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_;
            }
         }
         return null;
      }
   }
}

