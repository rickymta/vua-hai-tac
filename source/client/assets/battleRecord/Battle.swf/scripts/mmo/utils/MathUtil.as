package mmo.utils
{
   public class MathUtil
   {
      
      public function MathUtil()
      {
         super();
      }
      
      public static function random(param1:int = 0, param2:int = 100) : int
      {
         return (param2 - param1) * Math.random() + param1;
      }
      
      public static function randomNumber(param1:Number = 0, param2:Number = 100) : Number
      {
         return (param2 - param1) * Math.random() + param1;
      }
   }
}

