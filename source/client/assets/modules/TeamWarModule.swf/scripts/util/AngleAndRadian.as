package util
{
   public class AngleAndRadian
   {
      
      public function AngleAndRadian()
      {
         super();
      }
      
      public static function angleToRadian(param1:int) : Number
      {
         return param1 / 180 * Math.PI;
      }
      
      public static function radianToAngle(param1:Number) : Number
      {
         return param1 * 180 / Math.PI;
      }
   }
}

