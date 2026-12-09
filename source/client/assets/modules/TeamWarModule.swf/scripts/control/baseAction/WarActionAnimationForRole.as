package control.baseAction
{
   import display.RoleModelOfTW;
   import flash.display.MovieClip;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   import util.TransFormTool;
   
   public final class WarActionAnimationForRole extends AbWarBattleAction
   {
      
      public var rolemodel:RoleModelOfTW;
      
      public var layer:UISprite;
      
      public var actionType:String;
      
      private var animation:MovieClip;
      
      public function WarActionAnimationForRole()
      {
         super();
      }
      
      override public function start() : void
      {
         if(Boolean(this.rolemodel && this.rolemodel.ui && !this.rolemodel.hasDisposed) && Boolean(this.actionType) && Boolean(this.layer))
         {
            this.addUI();
            this.animation.addFrameScript(this.animation.totalFrames - 1,this.onAnimationEnd);
            this.animation.gotoAndStop(1);
            RenderManagerTW.instance.addToRenderList(this);
         }
         else
         {
            this.dispatchEndEvt();
         }
      }
      
      override public function reset() : void
      {
         this.removeUI();
         this.layer = null;
         this.rolemodel = null;
         this.actionType = null;
         super.reset();
      }
      
      override public function upDate() : void
      {
         var _loc1_:uint = 0;
         if(this.animation)
         {
            _loc1_ = this.animation.currentFrame + RenderManagerTW.instance.jumpFrame;
            if(_loc1_ > this.animation.totalFrames)
            {
               _loc1_ = uint(this.animation.totalFrames);
            }
            this.animation.gotoAndStop(_loc1_);
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         RenderManagerTW.instance.removeFromRenderList(this);
         this.reset();
      }
      
      private function addUI() : void
      {
         this.animation = SourceManagerOfTW.instance.getRoleActionAnimation(this.rolemodel.roleType,this.actionType);
         this.animation.x = this.rolemodel.ui.x;
         this.animation.y = this.rolemodel.ui.y;
         if(this.rolemodel.sideid == 2)
         {
            TransFormTool.flop(this.animation);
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
         this.dispatchEndEvt();
      }
   }
}

