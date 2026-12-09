package controler.animation.control
{
   import controler.animation.baseAction.IAction;
   
   public final class RunInOneTimeForIgnoreableActions extends AbActionRunner
   {
      
      private var _actionFinishedNumber:uint;
      
      private var _totalActionNumber:uint;
      
      public function RunInOneTimeForIgnoreableActions()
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
         this._totalActionNumber = this._actionList.length;
         this._actionFinishedNumber = 0;
         if(this._totalActionNumber > 0)
         {
            _loc2_ = 0;
            while(_loc2_ < this._totalActionNumber)
            {
               _loc1_ = this._actionList.shift();
               pushToHistoryList(_loc1_);
               _loc1_.start();
               _loc2_++;
            }
         }
         this.dispatchCompleteEvet();
      }
      
      override public function dispose() : void
      {
         _actionList.length = 0;
         _actionHistory.length = 0;
      }
   }
}

