package control.baseAction
{
   import control.IInterface.IWarAction;
   import control.WarReuseAbleControler;
   import display.IRenderAbleOfTW;
   import flash.events.Event;
   
   public class AbWarBattleAction extends WarReuseAbleControler implements IRenderAbleOfTW, IWarAction
   {
      
      public function AbWarBattleAction()
      {
         super();
      }
      
      public function start() : void
      {
      }
      
      public function stop() : void
      {
      }
      
      public function resume() : void
      {
      }
      
      public function upDate() : void
      {
      }
      
      public function dispose() : void
      {
         this.clearAllEvent();
      }
      
      override public function reset() : void
      {
         super.reset();
      }
      
      protected function dispatchPreEndEvt() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.WAR_ANIMATION_ACTION_PREND));
      }
      
      protected function dispatchEndEvt() : void
      {
         this.dispatchEvent(new Event(CONST_NAMES.WAR_ANIMATION_ACTION_END));
      }
      
      public function get hasDispatched() : Boolean
      {
         return false;
      }
      
      public function set hasDispatched(param1:Boolean) : void
      {
      }
   }
}

