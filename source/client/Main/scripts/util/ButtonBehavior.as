package util
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import mmo.ext.filter.FilterLib;
   
   public class ButtonBehavior
   {
      
      public function ButtonBehavior()
      {
         super();
      }
      
      public static function setBtnStatus(param1:DisplayObject, param2:Boolean) : void
      {
         if(param2)
         {
            param1.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
         }
         else
         {
            param1.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
         }
      }
   }
}

