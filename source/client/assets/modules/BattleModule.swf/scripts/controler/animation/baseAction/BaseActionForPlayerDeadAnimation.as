package controler.animation.baseAction
{
   import display.RenderManager;
   import flash.display.Bitmap;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.geom.Point;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import model.PlayerListModel;
   import model.PlayerModel;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BaseActionForPlayerDeadAnimation extends BaseAction implements IIgnorable
   {
      
      public var container:DisplayObjectContainer;
      
      public var index:uint;
      
      public var standImg:Bitmap;
      
      public var mcPosition:Point;
      
      public var standPosition:Point;
      
      public var uid:uint;
      
      public var reverse:Boolean;
      
      private var _animation:MovieClip;
      
      private const ANIMATION_DEAD:String = "deadAnimation";
      
      public function BaseActionForPlayerDeadAnimation()
      {
         super();
      }
      
      private function init() : void
      {
         this._animation = SourceManager.instance.getMovieClipAnimation(this.ANIMATION_DEAD,true);
         if(Boolean(this._animation) && Boolean(this.standImg))
         {
            this.standImg.x = this.standPosition.x;
            this.standImg.y = this.standPosition.y;
            this._animation.x = this.mcPosition.x;
            this._animation.y = this.mcPosition.y;
            this._animation.container.addChild(this.standImg);
            this._animation.mouseChildren = false;
            this._animation.enabled = false;
            if(this.reverse)
            {
               DisplayHelper.flopAto_1(this._animation);
            }
            else
            {
               DisplayHelper.flopAto1(this._animation);
            }
            if(this.container.numChildren > this.index)
            {
               this.container.addChildAt(this._animation,this.index);
            }
            else
            {
               this.container.addChild(this._animation);
            }
         }
      }
      
      override public function start() : void
      {
         RenderManager.instance.addToIgnorAbleList(this);
      }
      
      public function reset() : void
      {
         this.container = null;
         this.standPosition = null;
         this.mcPosition = null;
         if(this.standImg)
         {
            DisplayHelper.removeFromStage(this.standImg);
            this.standImg;
            this.standImg = null;
         }
         if(this._animation)
         {
            this._animation.addFrameScript(this._animation.totalFrames - 1,null);
            DisplayHelper.removeFromStage(this._animation);
            this._animation.stop();
            this._animation = null;
         }
      }
      
      override public function upDate() : void
      {
         var _loc1_:PlayerModel = null;
         if(this._animation == null)
         {
            this.init();
         }
         if(this._animation)
         {
            this._animation.gotoAndStop(this._animation.currentFrame + 1);
            if(this._animation.currentFrame >= this._animation.totalFrames - 1)
            {
               this.dispose();
               this.dispatchCompleteEvent();
               RenderManager.instance.removeFromRenderList(this);
               _loc1_ = PlayerListModel.instance.indexPlayer(this.uid);
               if(_loc1_)
               {
                  _loc1_.dead();
               }
            }
         }
         else
         {
            Config.clientDebug && PopUpCenter.alertWin("BaseActionForPlayerDeadAnimation->前台->animation属性为空::bug id : 2012-1-19 15:27:51");
            this.dispose();
         }
      }
      
      override public function dispose() : void
      {
         this.reset();
         super.dispose();
      }
   }
}

