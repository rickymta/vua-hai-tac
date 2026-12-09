package control.baseAction
{
   import flash.display.MovieClip;
   import flash.geom.Point;
   import manager.RenderManagerTW;
   import manager.SourceManagerOfTW;
   import util.DisplayHelper;
   
   public class WarActopmForPlayAnimationMiddlePreEnd extends AbWarBattleAction
   {
      
      public var animationName:String;
      
      public var position:Point;
      
      private var animation:MovieClip;
      
      public function WarActopmForPlayAnimationMiddlePreEnd()
      {
         super();
      }
      
      override public function start() : void
      {
         this.addUI();
         this.animation.gotoAndStop(1);
         RenderManagerTW.instance.addToRenderList(this);
      }
      
      override public function reset() : void
      {
         super.reset();
         this.removeUI();
         this.position = null;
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
         this.removeUI();
         RenderManagerTW.instance.removeFromRenderList(this);
      }
      
      private function addUI() : void
      {
         this.removeUI();
         this.animation = SourceManagerOfTW.instance.getAnimationByName(this.animationName);
         this.animation.x = this.position.x;
         this.animation.y = this.position.y;
         SourceManagerOfTW.instance.warlayer.addChild(this.animation);
         this.animation.addFrameScript(this.animation.totalFrames - 1,this.onAnimationEnd);
         this.animation.addFrameScript(int(this.animation.totalFrames / 2),this.onAnimationpreEnd);
      }
      
      private function removeUI() : void
      {
         if(this.animation)
         {
            this.animation && this.animation.addFrameScript(int(this.animation.totalFrames / 2),null);
            this.animation && this.animation.addFrameScript(this.animation.totalFrames - 1,null);
            this.animation.stop();
            DisplayHelper.removeFromStage(this.animation);
            SourceManagerOfTW.instance.cacheItem(this.animation);
            this.animation = null;
         }
      }
      
      private function onAnimationpreEnd() : void
      {
         this.animation && this.animation.addFrameScript(int(this.animation.totalFrames / 2),null);
         this.dispatchPreEndEvt();
      }
      
      private function onAnimationEnd() : void
      {
         RenderManagerTW.instance.removeFromRenderList(this);
         this.animation && this.animation.addFrameScript(int(this.animation.totalFrames / 2),null);
         this.animation && this.animation.addFrameScript(this.animation.totalFrames - 1,null);
         this.removeUI();
         this.dispatchEndEvt();
      }
   }
}

