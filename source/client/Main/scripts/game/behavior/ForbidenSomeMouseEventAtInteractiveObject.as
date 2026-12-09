package game.behavior
{
   import flash.display.InteractiveObject;
   import flash.events.MouseEvent;
   
   public class ForbidenSomeMouseEventAtInteractiveObject extends AbstractBehabior
   {
      
      public function ForbidenSomeMouseEventAtInteractiveObject()
      {
         super();
      }
      
      override public function addBehaviorAt(param1:Object, ... rest) : void
      {
         var _loc5_:String = null;
         super.addBehaviorAt.apply(null,[param1].concat(rest));
         var _loc3_:InteractiveObject = getTarget() as InteractiveObject;
         var _loc4_:Array = getArgs();
         for each(_loc5_ in _loc4_)
         {
            _loc3_.addEventListener(_loc5_,this.onEvent,false,int.MAX_VALUE,true);
         }
      }
      
      private function onEvent(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      override public function removeBehavior() : void
      {
         var _loc3_:String = null;
         var _loc1_:InteractiveObject = getTarget() as InteractiveObject;
         var _loc2_:Array = getArgs();
         for each(_loc3_ in _loc2_)
         {
            _loc1_.removeEventListener(_loc3_,this.onEvent,false);
         }
         super.removeBehavior();
      }
   }
}

