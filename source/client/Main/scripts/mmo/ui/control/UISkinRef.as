package mmo.ui.control
{
   import flash.display.BitmapData;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   
   public class UISkinRef extends UISkin
   {
      
      private static var dicCount:Dictionary = new Dictionary();
      
      private var key:String;
      
      public function UISkinRef(param1:BitmapData, param2:String, param3:Rectangle = null)
      {
         super(param1,param3);
         this.key = param2;
         addRef(param2);
      }
      
      public static function addRef(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:Object = dicCount[param1];
         if(!_loc2_)
         {
            _loc2_ = dicCount[param1] = {"count":0};
         }
         ++_loc2_.count;
      }
      
      public static function delRef(param1:String) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:Object = dicCount[param1];
         if(_loc2_)
         {
            --_loc2_.count;
            if(!_loc2_.count)
            {
               delete dicCount[param1];
               UIManager.clearSkin(param1);
            }
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         delRef(this.key);
         this.key = null;
      }
   }
}

