package controler.animation.baseAction
{
   import controler.animation.EVENT_NAME;
   import display.PlayerRole;
   import display.RenderManager;
   import display.grid.Parallelogram;
   import flash.events.Event;
   import flash.geom.Point;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BaseActionForPlayerUnderAttack extends BaseAction
   {
      
      private var _playerId:uint;
      
      private var _underAttackAnimtion:BaseActionForPlayAnimation;
      
      private var _shake:BaseActionForShakeScreen;
      
      private var _totalHurt:int;
      
      private var _deadAnimation:BaseActionForPlayerDeadAnimation;
      
      public var autoCheckDead:Boolean = true;
      
      public function BaseActionForPlayerUnderAttack(param1:uint, param2:int)
      {
         super();
         this._playerId = param1;
         this._totalHurt = param2;
      }
      
      override public function start() : void
      {
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._playerId);
         if(_loc1_)
         {
            this.addUnderAttackAnimation(_loc1_);
            RenderManager.instance.addToRenderList(this);
         }
      }
      
      private function removeUnderAttackAnimation() : void
      {
         if(this._underAttackAnimtion)
         {
            this._underAttackAnimtion.removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onUnderAttackPreEnd);
            this._underAttackAnimtion.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onUnderAttackEnd);
            if(this._underAttackAnimtion)
            {
               this._underAttackAnimtion.dispose();
            }
            this._underAttackAnimtion = null;
         }
      }
      
      protected function onUnderAttackEnd(param1:Event) : void
      {
         this.removeUnderAttackAnimation();
         this.autoCheckDead && this.checkDead();
         RenderManager.instance.removeFromRenderList(this);
         this.dispatchCompleteEvent();
      }
      
      private function checkDead() : void
      {
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._playerId);
         if(_loc1_)
         {
            if(Boolean(_loc1_.currentHP <= 0) && Boolean(_loc1_.playerUI) && Boolean(_loc1_.playerUI.parent))
            {
               this._deadAnimation = new BaseActionForPlayerDeadAnimation();
               this._deadAnimation.index = _loc1_.playerUI.parent.getChildIndex(_loc1_.playerUI);
               this._deadAnimation.container = _loc1_.playerUI.parent;
               this._deadAnimation.standImg = _loc1_.playerUI.standAnimation.getMCCurrentFrameBitmap();
               this._deadAnimation.reverse = _loc1_.teamid != 1;
               this._deadAnimation.mcPosition = _loc1_.playerUI.currentPosition;
               this._deadAnimation.uid = _loc1_.id;
               this._deadAnimation.standPosition = _loc1_.playerUI.standAnimation.currentBitmapPositon;
               this._deadAnimation.start();
               this._deadAnimation = null;
            }
         }
      }
      
      private function addUnderAttackAnimation(param1:PlayerModel) : void
      {
         var _loc2_:Parallelogram = null;
         var _loc3_:PlayerRole = null;
         var _loc4_:Point = null;
         this.removeUnderAttackAnimation();
         if(param1)
         {
            _loc2_ = param1.postion;
            _loc3_ = param1.playerUI;
            if(_loc3_)
            {
               _loc4_ = _loc3_.currentPosition;
               if(this.animationDeep > 0)
               {
                  this._underAttackAnimtion = new BaseActionForRoleAnimation("beAttack",SourceManager.instance.warLayer,_loc4_,param1.id,_loc2_.needFlop);
                  this._underAttackAnimtion.animationDeep = this.animationDeep;
               }
               else
               {
                  this._underAttackAnimtion = new BaseActionForRoleAnimation("beAttack",SourceManager.instance.warLayer,_loc4_,param1.id,_loc2_.needFlop);
               }
               this._underAttackAnimtion.addEventListener(EVENT_NAME.BASE_ACTION_END,this.onUnderAttackEnd);
               this._underAttackAnimtion.addEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onUnderAttackPreEnd);
               this._underAttackAnimtion.start();
            }
         }
      }
      
      protected function onUnderAttackPreEnd(param1:Event) : void
      {
         this._underAttackAnimtion.removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onUnderAttackPreEnd);
         this.dispatchPreCompleteEvent();
      }
      
      override public function upDate() : void
      {
         if(this._underAttackAnimtion)
         {
            this._underAttackAnimtion.upDate();
         }
         if(this._shake)
         {
            this._shake.upDate();
         }
      }
      
      override public function dispose() : void
      {
         RenderManager.instance.removeFromRenderList(this);
         this.autoCheckDead && this.checkDead();
         if(this._shake)
         {
            this._shake.dispose();
            this._shake = null;
         }
         if(this._underAttackAnimtion)
         {
            this._underAttackAnimtion.dispose();
            this._underAttackAnimtion = null;
         }
         super.dispose();
      }
   }
}

