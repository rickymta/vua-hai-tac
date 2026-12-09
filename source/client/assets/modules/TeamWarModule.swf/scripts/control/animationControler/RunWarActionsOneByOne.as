package control.animationControler
{
   import control.IInterface.IWarAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   
   public final class RunWarActionsOneByOne extends AbWarBattleActionRunner
   {
      
      public function RunWarActionsOneByOne()
      {
         super();
      }
      
      override public function start() : void
      {
         this.runNextAction();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      protected function runNextAction() : void
      {
         var _loc2_:IWarAction = null;
         var _loc1_:uint = this._actionList.length;
         if(_loc1_ >= 1)
         {
            ++this.counter;
            _loc2_ = this.actionList.shift();
            (_loc2_ as EventDispatcher).addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneActionEnd);
            (_loc2_ as EventDispatcher).addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handlePreEnd);
            this.actionHistory.push(_loc2_);
            _loc2_.start();
         }
         else
         {
            this.checkEnd();
         }
      }
      
      override protected function handleOneActionEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneActionEnd);
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handlePreEnd);
         if(!(param1.target as IWarAction).hasDispatched)
         {
            this.runNextAction();
         }
         else
         {
            this.checkEnd();
         }
      }
      
      override protected function handlePreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as IWarAction).hasDispatched = true;
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handlePreEnd);
         if(!hasDispatched)
         {
            hasDispatched = !hasDispatched;
            this.dispatchPreEndEvt();
         }
      }
      
      protected function checkEnd() : void
      {
         if(counter >= this.actionHistory.length && this.actionList.length == 0)
         {
            _running = false;
            dispatchEndEvt();
         }
      }
   }
}

