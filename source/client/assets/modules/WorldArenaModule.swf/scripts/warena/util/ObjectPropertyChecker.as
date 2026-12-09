package warena.util
{
   public class ObjectPropertyChecker
   {
      
      public function ObjectPropertyChecker()
      {
         super();
      }
      
      public static function checkObjectProperty(param1:Object, param2:String) : Boolean
      {
         if(param1)
         {
            return param1.hasOwnProperty(param2);
         }
         return false;
      }
      
      public static function checkObjectProperties(param1:Object, param2:Array) : Boolean
      {
         var _loc3_:int = int(param2.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(!checkObjectProperty(param1,param2[_loc4_]))
            {
               return false;
            }
            _loc4_++;
         }
         return true;
      }
      
      public static function getObjectNoneProperties(param1:Object, param2:Array) : Array
      {
         var _loc3_:int = int(param2.length);
         var _loc4_:Array = [];
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            if(!checkObjectProperty(param1,param2[_loc5_]))
            {
               _loc4_.push(param2[_loc5_].toString());
            }
            _loc5_++;
         }
         return _loc4_;
      }
   }
}

