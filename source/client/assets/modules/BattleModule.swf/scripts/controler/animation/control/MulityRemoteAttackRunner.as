package controler.animation.control
{
   import controler.BattleConstNames;
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.BaseActionForPlayComplexAnimation;
   import controler.animation.baseAction.IAction;
   import controler.animation.baseAction.IRepeatAble;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   
   public final class MulityRemoteAttackRunner extends AbActionRunner
   {
      
      private var _repeatList:Vector.<IRepeatAble>;
      
      private var _eventSource:BaseActionForPlayComplexAnimation;
      
      private var _sourceEnd:Boolean;
      
      private var _actionEnd:Boolean;
      
      private var _repeatCount:uint = 0;
      
      public function MulityRemoteAttackRunner()
      {
         super();
         this._repeatList = new Vector.<IRepeatAble>();
      }
      
      override public function pushOneCommand(param1:IAction) : void
      {
         if(param1 is IRepeatAble)
         {
            this._repeatList.push(param1 as IRepeatAble);
         }
         else
         {
            if(param1 is BaseActionForPlayComplexAnimation)
            {
               this._eventSource = param1 as BaseActionForPlayComplexAnimation;
            }
            super.pushOneCommand(param1);
         }
      }
      
      override public function start() : void
      {
         var _loc1_:uint = 0;
         if(this._state != STATE_PLAY)
         {
            _loc1_ = this._actionList.length;
            if(_loc1_ >= 1)
            {
               this._eventSource = this._actionList.shift() as BaseActionForPlayComplexAnimation;
               if(this._eventSource == null)
               {
                  Config.clientDebug && PopUpCenter.alertWin("MulityAttackRunner->前台错误->多段攻击事件源为空::bug id : 2012-1-31 16:31:35");
                  throw new Error("MulityAttackRunner->前台错误->多段攻击事件源为空::bug id : 2012-1-31 16:31:35");
               }
               if(this._eventSource is BaseActionForPlayComplexAnimation)
               {
                  (this._eventSource as IEventDispatcher).addEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
                  (this._eventSource as IEventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handleOnePreEnd);
                  (this._eventSource as IEventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneComplete);
               }
               this.pushToHistoryList(this._eventSource);
               this._eventSource.start();
            }
         }
      }
      
      private function onKeyFrame(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.replay();
      }
      
      private function replay() : void
      {
         this._repeatCount = 0;
         var _loc1_:uint = this._repeatList.length;
         var _loc2_:uint = 0;
         while(_loc2_ < _loc1_)
         {
            (this._repeatList[_loc2_] as EventDispatcher).addEventListener(EVENT_NAME.BASE_ACTION_END,this.onRepeatEnd);
            if(this._repeatList[_loc2_] is IRepeatAble)
            {
               (this._repeatList[_loc2_] as IRepeatAble).play();
            }
            _loc2_++;
         }
      }
      
      protected function onRepeatEnd(param1:Event) : void
      {
         ++this._repeatCount;
         param1.stopImmediatePropagation();
         if(this._repeatCount >= this._repeatList.length)
         {
            this._actionEnd = true;
            if(this._sourceEnd)
            {
               this.dispatchCompleteEvet();
               this.dispose();
            }
         }
      }
      
      private function handleOneComplete(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this._sourceEnd = true;
         if(this._actionEnd)
         {
            this.dispose();
            this.dispatchCompleteEvet();
         }
      }
      
      private function handleOnePreEnd(param1:Event) : void
      {
         var _loc3_:uint = 0;
         var _loc4_:IAction = null;
         param1.stopImmediatePropagation();
         var _loc2_:uint = this._actionList.length;
         if(_loc2_ >= 1)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = this._actionList.shift();
               this.pushToHistoryList(_loc4_);
               _loc4_.start();
               _loc3_++;
            }
         }
      }
      
      private function removeAllListeners(param1:IEventDispatcher) : void
      {
         param1.removeEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
         param1.removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.handleOnePreEnd);
         param1.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.handleOneComplete);
      }
      
      override public function dispose() : void
      {
         var _loc1_:uint = _actionList.length;
         var _loc2_:uint = 0;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this.removeAllListeners(_actionList[_loc2_] as IEventDispatcher);
            _actionList[_loc2_].dispose();
            _loc2_++;
         }
         _loc1_ = _actionHistory.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this.removeAllListeners(_actionHistory[_loc2_] as IEventDispatcher);
            _actionHistory[_loc2_].dispose();
            _loc2_++;
         }
         _loc1_ = this._repeatList.length;
         _loc2_ = 0;
         while(_loc2_ < _loc1_)
         {
            this.removeAllListeners(this._repeatList[_loc2_] as IEventDispatcher);
            (this._repeatList[_loc2_] as IAction).dispose();
            _loc2_++;
         }
         this._repeatList.length = 0;
         this._eventSource = null;
         super.dispose();
      }
   }
}

