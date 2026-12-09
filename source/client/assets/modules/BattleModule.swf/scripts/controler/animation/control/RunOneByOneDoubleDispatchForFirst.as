package controler.animation.control
{
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public class RunOneByOneDoubleDispatchForFirst extends AbActionRunner
   {
      
      private var _hasDispatch:Boolean;
      
      private var _watcher:IAction;
      
      private var _autorunNext:Boolean = true;
      
      private var watcherEnd:Boolean;
      
      public function RunOneByOneDoubleDispatchForFirst()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this._state != STATE_PLAY)
         {
            this._state = STATE_PLAY;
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
            if(_loc2_ == this._watcher)
            {
               (_loc2_ as EventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            }
            _loc2_.start();
         }
         else
         {
            this._state = STATE_FREE;
            if(this.watcherEnd && _counter >= this._actionHistory.length && this._actionList.length == 0)
            {
               this.dispatchCompleteEvet();
            }
         }
      }
      
      protected function handlePreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
         if(Boolean(this._watcher) && this._watcher == param1.target as IAction)
         {
            if(!this._hasDispatch)
            {
               this._hasDispatch = true;
               this.dispatchPreCompleteEvet();
               (param1.target as IAction).hasDispatched = true;
               if(this._autorunNext)
               {
                  this.runNextAction();
               }
               return;
            }
         }
      }
      
      private function handleOneActionEnd(param1:Event) : void
      {
         var _loc3_:Number = _counter + 1;
         _counter = _loc3_;
         if(Boolean(this._watcher) && this._watcher == param1.target as IAction)
         {
            this.watcherEnd = true;
         }
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
         if(!(param1.target as IAction).hasDispatched)
         {
            this.runNextAction();
         }
         else
         {
            checkEnd();
         }
      }
      
      override public function dispose() : void
      {
         this._watcher = null;
         var _loc1_:uint = _actionList.length;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            (_actionList[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            (_actionList[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            _actionList[_loc2_].dispose();
            _loc2_++;
         }
         _loc1_ = _actionHistory.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            (_actionHistory[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            (_actionHistory[_loc2_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            _actionHistory[_loc2_].dispose();
            _loc2_++;
         }
         super.dispose();
      }
      
      public function get watcher() : IAction
      {
         return this._watcher;
      }
      
      public function set watcher(param1:IAction) : void
      {
         this._watcher = param1;
      }
      
      public function get autorunNext() : Boolean
      {
         return this._autorunNext;
      }
      
      public function set autorunNext(param1:Boolean) : void
      {
         this._autorunNext = param1;
      }
   }
}

