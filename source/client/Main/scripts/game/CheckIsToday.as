package game
{
   import util.time.TimeManager;
   
   public class CheckIsToday
   {
      
      public function CheckIsToday()
      {
         super();
      }
      
      public static function isTodayUse(param1:Number, param2:Boolean = true) : Boolean
      {
         var _loc3_:Date = new Date(param1 - Environment.DAILY_FRESHTIME * 3600000);
         !param2 && TimeManager.setDateTimezoneOffset(_loc3_);
         var _loc4_:Date = new Date(TimeManager.getInstance().getTime() - Environment.DAILY_FRESHTIME * 3600000);
         if(_loc3_.getFullYear() != _loc4_.getFullYear())
         {
            return false;
         }
         if(_loc3_.getMonth() != _loc4_.getMonth())
         {
            return false;
         }
         var _loc5_:int = Math.ceil(_loc4_.getDate() - _loc3_.getDate());
         return Boolean(_loc5_ < 1);
      }
   }
}

