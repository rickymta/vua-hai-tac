package util.dt
{
   public class DateTime
   {
      
      private var _second:int = 0;
      
      private var _minute:int = 0;
      
      private var _hour:int = 0;
      
      private var _day:int = 0;
      
      private var _mouth:int = 0;
      
      private var _year:int = 0;
      
      public function DateTime()
      {
         super();
      }
      
      public static function getSecond(param1:int, param2:int, param3:int) : int
      {
         return param1 * 3600 + param2 * 60 + param3;
      }
      
      public static function getYYMMSSText(param1:int) : String
      {
         if(param1 <= 0)
         {
            return "00:00:00";
         }
         var _loc2_:int = param1 / 1000;
         var _loc3_:int = 0;
         _loc3_ = _loc2_ / 3600;
         _loc2_ %= 3600;
         var _loc4_:int = 0;
         _loc4_ = _loc2_ / 60;
         _loc2_ %= 60;
         return get2BitText(_loc3_) + ":" + get2BitText(_loc4_) + ":" + get2BitText(_loc2_);
      }
      
      public static function getYYMMSSEEText(param1:int) : String
      {
         var _loc2_:int = param1 / 10;
         var _loc3_:int = param1 % 10;
         return getYYMMSSText(_loc2_) + "." + _loc3_;
      }
      
      public static function get2BitText(param1:int) : String
      {
         return param1 < 10 ? "0" + param1 : param1.toString();
      }
   }
}

