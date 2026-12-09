package controler.animation.baseAction
{
   import controler.animation.EVENT_NAME;
   import display.RenderManager;
   import flash.display.DisplayObjectContainer;
   import flash.events.Event;
   import flash.geom.Point;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   
   public class BaseActionForPlayerBlock extends BaseAction
   {
      
      private var _playerBlockAnimation:BaseActionForRoleAnimation;
      
      private var _uid:uint;
      
      private var _effectEnd:Boolean;
      
      private var _actionEnd:Boolean;
      
      private var _totalHurt:int;
      
      public function BaseActionForPlayerBlock(param1:uint)
      {
         super();
         this._uid = param1;
      }
      
      override public function start() : void
      {
         var _loc2_:Point = null;
         var _loc3_:BaseActionForIgnoreAnimationToRole = null;
         var _loc1_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(_loc1_ != null)
         {
            if(Boolean(_loc1_) && _loc1_.teamid == 2)
            {
               _loc2_ = new Point(-_loc1_.playerUI.roleWidth / 2 + SourceManager.getRandomInt(-10,0),SourceManager.getRandomInt(-5,5));
            }
            else
            {
               _loc2_ = new Point(_loc1_.playerUI.roleWidth / 2 + SourceManager.getRandomInt(0,10),SourceManager.getRandomInt(-5,5));
            }
            _loc3_ = new BaseActionForIgnoreAnimationToRole(this._uid,"heffect_8",2,_loc2_);
            RenderManager.instance.addToIgnorAbleList(_loc3_);
            _loc3_.start();
            _loc3_ = null;
            if(this._playerBlockAnimation != null)
            {
               this._playerBlockAnimation.dispose();
               this._playerBlockAnimation.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onActionEnd);
               this._playerBlockAnimation = null;
            }
            this._playerBlockAnimation = new BaseActionForRoleAnimation("block",SourceManager.instance.warLayer,_loc1_.postion.centerPoint.clone(),_loc1_.id,_loc1_.postion.needFlop);
            this._playerBlockAnimation.animationDeep = this.animationDeep;
            this._playerBlockAnimation.yIndex = yIndex;
            this._playerBlockAnimation.addEventListener(EVENT_NAME.BASE_ACTION_END,this.onActionEnd);
            this._playerBlockAnimation.addEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onEffectPreEnd);
            RenderManager.instance.addToRenderList(this);
            this._playerBlockAnimation.start();
         }
         else
         {
            Config.clientDebug && PopUpCenter.alertWin("BaseActionForPlayerBlock->前端问题->找不到指定玩家:" + this._uid + "::bug id : 2012-2-2 11:11:14");
         }
      }
      
      protected function onEffectPreEnd(param1:Event) : void
      {
         this._playerBlockAnimation.removeEventListener(EVENT_NAME.BASE_ACTION_PRE_END,this.onEffectPreEnd);
         this.dispatchPreCompleteEvent();
      }
      
      override public function upDate() : void
      {
         if(this._playerBlockAnimation)
         {
            this._playerBlockAnimation.upDate();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.removeBlockAction();
         RenderManager.instance.removeFromRenderList(this);
      }
      
      private function removeBlockAction() : void
      {
         if(this._playerBlockAnimation)
         {
            this._playerBlockAnimation.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onActionEnd);
            this._playerBlockAnimation.dispose();
            this._playerBlockAnimation = null;
         }
      }
      
      protected function onActionEnd(param1:Event) : void
      {
         var _loc3_:DisplayObjectContainer = null;
         var _loc4_:BaseActionForPlayerDeadAnimation = null;
         param1.stopImmediatePropagation();
         this._playerBlockAnimation && this._playerBlockAnimation.removeEventListener(EVENT_NAME.BASE_ACTION_END,this.onActionEnd);
         this.removeBlockAction();
         RenderManager.instance.removeFromRenderList(this);
         var _loc2_:PlayerModel = PlayerListModel.instance.indexPlayer(this._uid);
         if(_loc2_)
         {
            if(_loc2_.currentHP <= 0)
            {
               _loc4_ = new BaseActionForPlayerDeadAnimation();
               if(_loc2_.playerUI.parent)
               {
                  _loc3_ = _loc2_.playerUI.parent;
                  _loc4_.index = _loc3_.getChildIndex(_loc2_.playerUI);
               }
               else
               {
                  _loc3_ = SourceManager.instance.warLayer;
                  _loc4_.index = _loc3_.numChildren - 1 > 0 ? uint(_loc3_.numChildren - 1) : 0;
               }
               _loc4_.container = _loc3_;
               _loc4_.standImg = _loc2_.playerUI.standAnimation.getMCCurrentFrameBitmap();
               _loc4_.reverse = _loc2_.teamid != 1;
               _loc4_.uid = _loc2_.id;
               _loc4_.mcPosition = _loc2_.playerUI.currentPosition;
               _loc4_.standPosition = _loc2_.playerUI.standAnimation.currentBitmapPositon;
               _loc4_.start();
               _loc4_ = null;
            }
         }
         this.dispatchCompleteEvent();
      }
   }
}

