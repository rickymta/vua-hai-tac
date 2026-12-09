package util
{
   import flash.utils.getQualifiedClassName;
   
   public class TypeIsEqual
   {
      
      public function TypeIsEqual()
      {
         super();
      }
      
      public static function isEqual(param1:*, param2:*) : Boolean
      {
         return getQualifiedClassName(param1) == getQualifiedClassName(param2);
      }
   }
}

