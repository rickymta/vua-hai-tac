package util
{
   import flash.display.DisplayObjectContainer;
   import flash.geom.Matrix;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   
   public class TransFormToolOfBattleNineGrid
   {
      
      public function TransFormToolOfBattleNineGrid()
      {
         super();
      }
      
      public static function flop(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Rectangle = null;
         var _loc3_:Matrix = null;
         if(param1)
         {
            _loc2_ = param1.transform.pixelBounds;
            _loc3_ = param1.transform.matrix;
            if(_loc3_.a == 1)
            {
               _loc3_.a = -1;
            }
            else
            {
               _loc3_.a = 1;
            }
            param1.transform.matrix = _loc3_;
         }
      }
      
      public static function getAngle(param1:Point, param2:Point) : Number
      {
         return Math.round(Math.atan2(param2.y - param1.y,param2.x - param1.x) * 180 / Math.PI) % 360;
      }
      
      public static function mouseUnable(param1:DisplayObjectContainer) : void
      {
         if(param1)
         {
            param1.mouseChildren = false;
            param1.mouseEnabled = false;
         }
      }
      
      public static function mouseEnable(param1:DisplayObjectContainer) : void
      {
         if(param1)
         {
            param1.mouseChildren = true;
            param1.mouseEnabled = true;
         }
      }
   }
}

