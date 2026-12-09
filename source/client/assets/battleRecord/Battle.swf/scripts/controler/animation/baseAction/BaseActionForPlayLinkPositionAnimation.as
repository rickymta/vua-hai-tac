package controler.animation.baseAction
{
   import battleConfig.BattleConfiger;
   import display.AbBaseRenderItem;
   import display.RenderManager;
   import flash.geom.Point;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   import util.TransFormToolOfBattleNineGrid;
   
   public class BaseActionForPlayLinkPositionAnimation extends BaseAction
   {
      
      public var from:PlayerModel;
      
      public var to:PlayerModel;
      
      public var animationName:String;
      
      private var animation:AbBaseRenderItem;
      
      private var preEndFrame:int;
      
      public var fix:int = 0;
      
      public function BaseActionForPlayLinkPositionAnimation()
      {
         super();
      }
      
      override public function start() : void
      {
         var _loc1_:Number = NaN;
         var _loc2_:int = 0;
         if(this.to != null && this.from != null && this.animationName != null && this.animationName != "" && SourceManager.instance.hasDefine(this.animationName))
         {
            _loc1_ = TransFormToolOfBattleNineGrid.getAngle(this.from.playerUI.currentPosition.clone(),this.to.playerUI.currentPosition.clone());
            _loc2_ = Point.distance(this.from.playerUI.currentPosition.clone(),this.to.playerUI.currentPosition.clone());
            this.animation = SourceManager.instance.getRenderItem(this.animationName);
            this.animation.resizeAnimation(_loc2_ + this.fix,this.animation.height);
            this.animation.rotation = _loc1_;
            this.animation.x = this.from.playerUI.currentPosition.clone().add(this.from.playerUI.heartPoint).x - this.fix / 2;
            this.animation.y = this.from.playerUI.currentPosition.clone().add(this.from.playerUI.heartPoint).y;
            SourceManager.instance.magicLayer.addChild(this.animation);
            this.preEndFrame = this.animation.totalFrames - BattleConfiger.linkMax;
            RenderManager.instance.addToRenderList(this);
         }
         else
         {
            this.dispose();
            Config.clientDebug && PopUpCenter.alertWin("BaseActionForPlayLinkPositionAnimation->前端问题->没有动画" + this.animationName + "::bug id : 2012-2-20 16:55:29");
            this.dispatchCompleteEvent();
         }
      }
      
      override public function upDate() : void
      {
         if(Boolean(this.animation) && this.animation.currentFrame < this.animation.totalFrames - 1)
         {
            if(this.animation.currentFrame == this.preEndFrame)
            {
               this.dispatchPreCompleteEvent();
            }
            this.animation.upDate();
         }
         else
         {
            this.dispose();
            this.dispatchCompleteEvent();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.to = null;
         this.from = null;
         RenderManager.instance.removeFromRenderList(this);
         DisplayHelper.removeFromStage(this.animation);
         this.animation = null;
      }
   }
}

