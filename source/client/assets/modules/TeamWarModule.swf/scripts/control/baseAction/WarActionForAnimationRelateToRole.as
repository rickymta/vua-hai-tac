package control.baseAction
{
   import display.RoleModelOfTW;
   import flash.display.MovieClip;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   import util.TransFormTool;
   
   public class WarActionForAnimationRelateToRole extends AbWarBattleAction
   {
      
      public var animationName:String;
      
      public var rolemodel:RoleModelOfTW;
      
      public var layer:UISprite;
      
      public var addType:int = 2;
      
      private var animation:MovieClip;
      
      public function WarActionForAnimationRelateToRole()
      {
         super();
      }
      
      override public function start() : void
      {
         if(Boolean(this.rolemodel && this.rolemodel.ui && !this.rolemodel.hasDisposed) && Boolean(this.animationName != null) && Boolean(this.layer))
         {
            this.addUI();
            this.animation.gotoAndStop(1);
            RenderManagerTW.instance.addToRenderList(this);
         }
         else
         {
            Config.clientDebug && PopUpCenter.alertWin("WarActionForAnimationRelateToRole->前端问题->必要参数为空::bug id : 2012-1-20 11:04:56");
         }
         this.dispatchEndEvt();
      }
      
      override public function reset() : void
      {
         this.addType = 2;
         this.animationName = null;
         this.rolemodel = null;
         this.layer = null;
         this.removeUI();
      }
      
      override public function upDate() : void
      {
         var _loc1_:uint = 0;
         if(this.animation != null)
         {
            _loc1_ = this.animation.currentFrame + RenderManagerTW.instance.jumpFrame;
            if(_loc1_ > this.animation.totalFrames)
            {
               _loc1_ = uint(this.animation.totalFrames);
               this.onAnimationEnd();
               return;
            }
            this.animation.gotoAndStop(_loc1_);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.reset();
      }
      
      private function addUI() : void
      {
         this.animation = SourceManagerOfTW.instance.getAnimationByName(this.animationName);
         var _loc1_:int = this.rolemodel.ui.x + this.rolemodel.ui.heartPoint.x;
         var _loc2_:int = this.rolemodel.ui.y + this.rolemodel.ui.heartPoint.y;
         this.animation.x = _loc1_;
         this.animation.y = _loc2_;
         if(this.rolemodel.sideid == 2)
         {
            DisplayHelper.flopAto1(this.animation);
         }
         else
         {
            DisplayHelper.flopAto_1(this.animation);
         }
         this.layer.addChild(this.animation);
         this.animation.stop();
      }
      
      private function removeUI() : void
      {
         if(this.animation)
         {
            this.animation.addFrameScript(this.animation.totalFrames - 1,null);
            this.animation.stop();
            DisplayHelper.removeFromStage(this.animation);
            if(this.rolemodel)
            {
               if(this.rolemodel.sideid == 2)
               {
                  TransFormTool.flop(this.animation);
               }
            }
            SourceManagerOfTW.instance.cacheItem(this.animation);
            this.animation = null;
         }
      }
      
      private function onAnimationEnd() : void
      {
         RenderManagerTW.instance.removeFromRenderList(this);
         this.removeUI();
      }
   }
}

