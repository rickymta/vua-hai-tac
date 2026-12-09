package train.com.extra
{
   import flash.geom.Point;
   
   public class MapUtil
   {
      
      private static var tileW:int;
      
      private static var tileH:int;
      
      public function MapUtil()
      {
         super();
      }
      
      public static function initData(param1:int, param2:int) : void
      {
         MapUtil.tileW = param1;
         MapUtil.tileH = param2;
      }
      
      public static function os_tileToAbs(param1:int, param2:int, param3:Point = null) : Point
      {
         if(param3)
         {
            param3.x = param1 * tileW;
            param3.y = param2 * tileH;
         }
         else
         {
            param3 = new Point(param1 * tileW,param2 * tileH);
         }
         return param3;
      }
      
      public static function os_absTotile(param1:int, param2:int, param3:Point = null) : Point
      {
         if(!param3)
         {
            param3 = new Point();
         }
         param3.x = param1 / tileW >> 0;
         param3.y = param2 / tileH >> 0;
         return param3;
      }
   }
}

