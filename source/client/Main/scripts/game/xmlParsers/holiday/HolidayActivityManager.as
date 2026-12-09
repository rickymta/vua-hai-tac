package game.xmlParsers.holiday
{
   public class HolidayActivityManager
   {
      
      private static var _xml:XML;
      
      private static var _activityMap:Vector.<HolidayActivity>;
      
      private static var _instance:HolidayActivityManager;
      
      public function HolidayActivityManager()
      {
         super();
      }
      
      public static function getInstance() : HolidayActivityManager
      {
         if(_instance == null)
         {
            _instance = new HolidayActivityManager();
         }
         return _instance;
      }
      
      public function initData(param1:XML) : void
      {
         var _loc2_:XML = null;
         _xml = param1;
         _activityMap = Vector.<HolidayActivity>([]);
         for each(_loc2_ in _xml.children())
         {
            _activityMap.push(new HolidayActivity(_loc2_));
         }
      }
      
      public function getActivityByID(param1:int) : HolidayActivity
      {
         var _loc2_:HolidayActivity = null;
         for each(_loc2_ in _activityMap)
         {
            if(_loc2_.id == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function getAllActivities() : Vector.<HolidayActivity>
      {
         return _activityMap;
      }
      
      public function isActive() : Number
      {
         var _loc1_:HolidayActivity = null;
         for each(_loc1_ in _activityMap)
         {
            if(_loc1_.isActive())
            {
               return _loc1_.surplusTime();
            }
         }
         return 0;
      }
      
      public function getActiveHoliday() : HolidayActivity
      {
         var _loc1_:HolidayActivity = null;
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

