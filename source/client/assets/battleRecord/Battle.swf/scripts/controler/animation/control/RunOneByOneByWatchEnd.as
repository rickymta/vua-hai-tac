package controler.animation.control
{
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.IAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public final class RunOneByOneByWatchEnd extends AbActionRunner implements IWatchAble
   {
      
      private var _watch:IAction;
      
      public function RunOneByOneByWatchEnd()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this._state != STATE_PLAY)
         {
            if(!this._watch)
            {
               this.dispatchCompleteEvet();
               throw new Error("_watch 为 null");
            }
            (this._watch as IEventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.onWatchcomplete);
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
            (_loc2_ as EventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            _loc2_.start();
         }
      }
      
      protected function handlePreEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
         this.runNextAction();
      }
      
      private function onWatchcomplete(param1:Event) : void
      {
         (this._watch as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onWatchcomplete);
         this.dispatchCompleteEvet();
         this.dispose();
      }
      
      private function handleOneActionEnd(param1:Event) : void
      {
         var _loc3_:Number = _counter + 1;
         _counter = _loc3_;
         (param1.target as EventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
         (param1.target as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
         this.runNextAction();
      }
      
      override public function dispose() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:uint = _actionList.length;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            (_actionList[_loc1_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            (_actionList[_loc1_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            _loc1_++;
         }
         _loc2_ = _actionHistory.length;
         _loc1_ = 0;
         while(_loc1_ < _loc2_)
         {
            (_actionHistory[_loc1_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneActionEnd);
            (_actionHistory[_loc1_] as IEventDispatcher).removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handlePreEnd);
            _loc1_++;
         }
         super.dispose();
         this._watch = null;
      }
      
      public function set watcher(param1:IAction) : void
      {
         this._watch = param1;
      }
   }
}

