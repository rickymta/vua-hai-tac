package application.utils
{
   import flash.display.DisplayObject;
   import flash.filters.BitmapFilter;
   import flash.filters.GlowFilter;
   
   public class GlowFilterHelper
   {
      
      public function GlowFilterHelper()
      {
         super();
      }
      
      public static function apply(param1:DisplayObject, param2:Number = 3394815, param3:Number = 0.8, param4:Number = 35, param5:Number = 35, param6:Number = 2, param7:Boolean = false, param8:Boolean = false, param9:int = 3) : void
      {
         var _loc10_:BitmapFilter = new GlowFilter(param2,param3,param4,param5,param6,param9,param7,param8);
         var _loc11_:Array = new Array();
         _loc11_.push(_loc10_);
         param1.filters = _loc11_;
      }
      
      public static function remove(param1:DisplayObject) : void
      {
         param1.filters = null;
      }
   }
}

