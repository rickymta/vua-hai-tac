package control
{
   public class IdHelper
   {
      
      private static var _intstanceid:uint = 0;
      
      public function IdHelper()
      {
         super();
      }
      
      public static function getIntstanceid() : uint
      {
         var _loc2_:Number = _intstanceid + 1;
         _intstanceid = _loc2_;
         return _intstanceid;
      }
   }
}

