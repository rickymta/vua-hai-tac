package controler.animation.control
{
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public final class RunInOneTime extends AbActionRunner
   {
      
      private var _actionFinishedNumber:uint;
      
      private var _totalActionNumber:uint;
      
      public function RunInOneTime()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this._state != STATE_PLAY)
         {
            this.runAllActions();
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
      
      private function runAllActions() : void
      {
         var _loc1_:IAction = null;
         var _loc2_:uint = 0;
         traceActionList();
         this._totalActionNumber = this._actionList.length;
         this._actionFinishedNumber = 0;
         if(this._totalActionNumber > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this._totalActionNumber)
            {
               _loc1_ = this._actionList.shift();
               pushToHistoryList(_loc1_);
               (_loc1_ as EventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
               _loc1_.start();
               _loc2_++;
            }
         }
         else
         {
            this._state = STATE_FREE;
            this.dispatchCompleteEvet();
         }
      }
      
      private function onPreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onPreEnd);
         this.dispatchPreCompleteEvet();
      }
      
      private function handleOneActionEnd(param1:Event) : void
      {
         var _loc2_:IAction = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         ++this._actionFinishedNumber;
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onPreEnd);
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handleOneActionEnd);
         if(this._actionFinishedNumber >= this._totalActionNumber)
         {
            this._state = STATE_FREE;
            _loc3_ = _actionHistory.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = _actionHistory[_loc4_];
               _loc2_.dispose();
               (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onPreEnd);
               (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handleOneActionEnd);
               _loc4_++;
            }
            this.dispatchCompleteEvet();
         }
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
         _actionList.length = 0;
         _actionHistory.length = 0;
      }
   }
}

