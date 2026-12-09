package util.time
{
   public class TimeManager
   {
      
      private static var _instance:ITimeManager;
      
      private static var _offset:int;
      
      private static const TIMEZONE_OFFSET_EAST_8:int = -480;
      
      public function TimeManager()
      {
         super();
      }
      
      public static function getInstance() : ITimeManager
      {
         return _instance = _instance || new TimeManagerClass();
      }
      
      public static function getNormalDate(param1:String) : Number
      {
         var _loc2_:Date = new Date(param1.slice(0,4),int(param1.slice(4,6)) - 1,param1.slice(6,8),param1.slice(8,10),param1.slice(10,12),param1.slice(12,14));
         setDateTimezoneOffset(_loc2_);
         return _loc2_.getTime();
      }
      
      public static function setDateTimezoneOffset(param1:Date) : void
      {
         param1.minutes -= offset - param1.timezoneOffset;
      }
      
      public static function setTimezoneOffset(param1:Number) : Date
      {
         var _loc2_:Date = new Date(param1);
         _loc2_.minutes -= offset - _loc2_.timezoneOffset;
         return _loc2_;
      }
      
      public static function reSetTimezoneOffset(param1:Number) : Date
      {
         var _loc2_:Date = new Date(param1);
         _loc2_.minutes += offset - _loc2_.timezoneOffset;
         return _loc2_;
      }
      
      public static function set offset(param1:int) : void
      {
         _offset = param1;
      }
      
      public static function get offset() : int
      {
         if(_offset == 0)
         {
            _offset = TIMEZONE_OFFSET_EAST_8;
         }
         return _offset;
      }
      
      public static function getDiffTime(param1:Number, param2:Number) : Number
      {
         var _loc3_:Date = new Date(param1);
         var _loc4_:Number = _loc3_.timezoneOffset;
         var _loc5_:Date = new Date(param2);
         var _loc6_:Number = _loc5_.timezoneOffset;
         var _loc7_:Number = _loc4_ - _loc6_;
         return param2 - param1 + _loc7_ * 60 * 1000;
      }
   }
}

