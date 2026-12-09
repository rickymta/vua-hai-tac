package game.items
{
   import mmo.ext.color.ColorLib;
   
   public class SealInfo
   {
      
      public function SealInfo()
      {
         super();
      }
      
      public static function getSealInfoColorByQuality(param1:int, param2:int) : uint
      {
         var _loc3_:uint = 0;
         var _loc4_:int = Math.floor(param1 / param2 * 100);
         if(_loc4_ <= 33)
         {
            _loc3_ = ColorLib.orange;
         }
         else if(_loc4_ <= 66)
         {
            _loc3_ = 12255232;
         }
         else if(_loc4_ <= 99)
         {
            _loc3_ = 16515327;
         }
         else
         {
            _loc3_ = 16739584;
         }
         return _loc3_;
      }
   }
}

