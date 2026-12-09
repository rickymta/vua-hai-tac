package util
{
   import flash.display.DisplayObjectContainer;
   import flash.geom.Matrix;
   import flash.geom.Rectangle;
   
   public class TransFormTool
   {
      
      public function TransFormTool()
      {
         super();
      }
      
      public static function flop(param1:DisplayObjectContainer) : void
      {
         var _loc2_:Rectangle = null;
         var _loc3_:Matrix = null;
         var _loc4_:int = 0;
         if(param1)
         {
            _loc2_ = param1.transform.pixelBounds;
            _loc3_ = param1.transform.matrix;
            _loc4_ = _loc2_.width;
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

