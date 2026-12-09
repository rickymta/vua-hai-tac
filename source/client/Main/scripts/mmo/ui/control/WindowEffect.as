package mmo.ui.control
{
   import com.greensock.TweenLite;
   import flash.utils.Dictionary;
   import mmo.ui.control.window.WindowModel;
   
   public class WindowEffect
   {
      
      private static var time:Number = 0.4;
      
      private static var dic:Dictionary = new Dictionary();
      
      public function WindowEffect()
      {
         super();
      }
      
      public static function openWindow(param1:WindowModel) : void
      {
         if(dic[param1])
         {
            param1.mouseEnabled = true;
            param1.mouseChildren = true;
            TweenLite.killTweensOf(param1);
            param1.alpha = 1;
            delete dic[param1];
         }
      }
      
      public static function closeWindow(param1:WindowModel, param2:Function, param3:Array) : void
      {
         var playComplete:Function = null;
         var win:WindowModel = param1;
         var onCompleteFun:Function = param2;
         var params:Array = param3;
         playComplete = function():*
         {
            win.alpha = 1;
            delete dic[win];
            win.mouseEnabled = true;
            win.mouseChildren = true;
            onCompleteFun.apply(null,params);
         };
         if(!win.closeEffect)
         {
            onCompleteFun.apply(null,params);
         }
         if(dic[win])
         {
            return;
         }
         dic[win] = true;
         TweenLite.to(win,time,{
            "alpha":0,
            "onComplete":playComplete
         });
         win.mouseChildren = false;
         win.mouseEnabled = false;
      }
   }
}

