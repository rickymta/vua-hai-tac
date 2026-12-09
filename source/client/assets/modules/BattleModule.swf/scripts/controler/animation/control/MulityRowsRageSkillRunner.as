package controler.animation.control
{
   import controler.BattleConstNames;
   import controler.animation.EVENT_NAME;
   import controler.animation.baseAction.BaseActionForPlayComplexAnimation;
   import controler.animation.baseAction.IAction;
   import flash.events.Event;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import sourceManager.SourceManager;
   
   public final class MulityRowsRageSkillRunner extends AbActionRunner
   {
      
      private var _firestLineActions:IAction;
      
      private var _secondLineActions:IAction;
      
      private var _thirdLineActions:IAction;
      
      private var _eventSource:BaseActionForPlayComplexAnimation;
      
      private var _completeNumber:int;
      
      public function MulityRowsRageSkillRunner()
      {
         super();
      }
      
      override public function start() : void
      {
         if(this.eventSource != null && this.eventSource.keyFrameNumber == 3)
         {
            this._eventSource.addEventListener(EVENT_NAME.BASE_ACTION_END,this.onAnimationEnd);
            this._eventSource.addEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
            this._eventSource.start();
            return;
         }
         Config.clientDebug && PopUpCenter.alertWin("MulityRowsRageSkillRunner->前台问题->同行逐列攻击动画不存在或者帧标签数不等于3,动画名称:" + this._eventSource + "::bug id : 2012-2-3 14:45:14");
         throw new Error("MulityRowsRageSkillRunner->前台问题->同行逐列攻击动画不存在或者帧标签数不等于3,动画名称:" + this._eventSource + "::bug id : 2012-2-3 14:45:14");
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this._firestLineActions)
         {
            this._firestLineActions = null;
         }
         if(this._secondLineActions)
         {
            this._secondLineActions = null;
         }
         if(this._thirdLineActions)
         {
            this._thirdLineActions = null;
         }
         if(this._eventSource)
         {
            this._eventSource.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onAnimationEnd);
            this._eventSource.removeEventListener(BattleConstNames.SPRITE_ANIAMTIIN_KEY_FRAME,this.onKeyFrame);
            this._eventSource.dispose();
            this._eventSource = null;
         }
      }
      
      protected function onKeyFrame(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         ++this._completeNumber;
         if(this._completeNumber == 1)
         {
            if(this.firestLineActions != null)
            {
               SourceManager.instance.pushGabage(this.firestLineActions);
               this.firestLineActions.start();
            }
         }
         else if(this._completeNumber == 2)
         {
            if(this.secondLineActions != null)
            {
               SourceManager.instance.pushGabage(this.secondLineActions);
               this.secondLineActions.start();
            }
         }
         else if(this.thirdLineActions != null)
         {
            SourceManager.instance.pushGabage(this.thirdLineActions);
            this.thirdLineActions.start();
         }
      }
      
      protected function onAnimationEnd(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.dispatchCompleteEvet();
         this.dispose();
      }
      
      public function get eventSource() : BaseActionForPlayComplexAnimation
      {
         return this._eventSource;
      }
      
      public function set eventSource(param1:BaseActionForPlayComplexAnimation) : void
      {
         this._eventSource = param1;
      }
      
      public function get firestLineActions() : IAction
      {
         return this._firestLineActions;
      }
      
      public function set firestLineActions(param1:IAction) : void
      {
         this._firestLineActions = param1;
      }
      
      public function get secondLineActions() : IAction
      {
         return this._secondLineActions;
      }
      
      public function set secondLineActions(param1:IAction) : void
      {
         this._secondLineActions = param1;
      }
      
      public function get thirdLineActions() : IAction
      {
         return this._thirdLineActions;
      }
      
      public function set thirdLineActions(param1:IAction) : void
      {
         this._thirdLineActions = param1;
      }
   }
}

