package control.animationControler
{
   import control.IInterface.IWarAction;
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.IEventDispatcher;
   
   public final class RunWarActionsInOneTime extends AbWarBattleActionRunner
   {
      
      private var _actionFinishedNumber:uint;
      
      private var _totalActionNumber:uint;
      
      private var _watcher:IEventDispatcher;
      
      public function RunWarActionsInOneTime()
      {
         super();
      }
      
      override public function start() : void
      {
         this.runAllActions();
      }
      
      private function runAllActions() : void
      {
         var _loc1_:IWarAction = null;
         var _loc2_:uint = 0;
         this._totalActionNumber = this.actionList.length;
         this._actionFinishedNumber = 0;
         if(this._totalActionNumber > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this._totalActionNumber)
            {
               _loc1_ = this._actionList.shift();
               this.actionHistory.push(_loc1_);
               if(this._watcher != null && _loc1_ == this._watcher)
               {
                  (_loc1_ as EventDispatcher).addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handlePreEnd);
               }
               (_loc1_ as EventDispatcher).addEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneActionEnd);
               _loc1_.start();
               _loc2_++;
            }
         }
         else
         {
            this.dispatchEndEvt();
         }
      }
      
      override protected function handlePreEnd(param1:Event) : void
      {
         (param1.target as IEventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_PREND,this.handlePreEnd);
         this._watcher = null;
         this.dispatchPreEndEvt();
      }
      
      override protected function handleOneActionEnd(param1:Event) : void
      {
         var _loc2_:IWarAction = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         param1.stopImmediatePropagation();
         ++this._actionFinishedNumber;
         (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneActionEnd);
         if(this._actionFinishedNumber >= this._totalActionNumber)
         {
            _loc3_ = this.actionHistory.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = _actionHistory[_loc4_];
               (param1.target as EventDispatcher).removeEventListener(CONST_NAMES.WAR_ANIMATION_ACTION_END,this.handleOneActionEnd);
               _loc4_++;
            }
            this.dispatchEndEvt();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this._watcher = null;
      }
      
      public function get watcher() : IEventDispatcher
      {
         return this._watcher;
      }
      
      public function set watcher(param1:IEventDispatcher) : void
      {
         this._watcher = param1;
      }
   }
}

