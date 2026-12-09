package mmo.utils
{
   public class GeneralUtil
   {
      
      public function GeneralUtil()
      {
         super();
      }
      
      public static function parseDate(param1:String) : Date
      {
         var _loc2_:Date = new Date();
         _loc2_.setFullYear(int(param1.substr(0,4)),int(param1.substr(4,2)) - 1,int(param1.substr(6,2)));
         _loc2_.setHours(int(param1.substr(8,2)),int(param1.substr(10,2)),int(param1.substr(12,2)));
         return _loc2_;
      }
      
      public static function parseTime(param1:Date, param2:String) : Date
      {
         param1.setHours(int(param2.substr(0,2)),int(param2.substr(2,2)),int(param2.substr(4,2)));
         return param1;
      }
   }
}

