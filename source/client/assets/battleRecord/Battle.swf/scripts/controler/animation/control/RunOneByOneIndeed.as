package controler.animation.control
{
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public class RunOneByOneIndeed extends AbActionRunner
   {
      
      public function RunOneByOneIndeed()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this.nickName == "buff总队列")
         {
            1 + 2;
         }
         if(this._state != STATE_PLAY)
         {
            traceActionList();
            this.runNextAction();
         }
      }
      
      override public function stop() : void
      {
         if(this._state == STATE_PLAY)
         {
         }
      }
      
      override public function resume() : void
      {
         if(this._state == STATE_STOP)
         {
         }
      }
      
      private function runNextAction() : void
      {
         var _loc2_:IAction = null;
         var _loc1_:uint = this._actionList.length;
         if(_loc1_ >= 1)
         {
            _loc2_ = this._actionList.shift();
            this.pushToHistoryList(_loc2_);
            (_loc2_ as EventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            _loc2_.start();
         }
         else
         {
            this._state = STATE_FREE;
            if(_counter >= this._actionHistory.length && this._actionList.length == 0)
            {
               this.dispatchCompleteEvet();
            }
         }
      }
      
      private function handleOneActionEnd(param1:Event) : void
      {
         var _loc3_:Number = _counter + 1;
         _counter = _loc3_;
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
         this.runNextAction();
      }
      
      override public function dispose() : void
      {
         var _loc1_:uint = _actionList.length;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            (_actionList[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            _actionList[_loc2_].dispose();
            _loc2_++;
         }
         _loc1_ = _actionHistory.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            (_actionHistory[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            _actionHistory[_loc2_].dispose();
            _loc2_++;
         }
         super.dispose();
      }
   }
}

