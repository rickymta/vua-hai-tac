package display
{
   import control.IInterface.IResueAble;
   import flash.display.MovieClip;
   import manager.SourceManagerOfTW;
   import mmo.ui.control.UISprite;
   import util.DisplayHelper;
   
   public class BuffIconOfTW extends UISprite implements IRenderAbleOfTW, IResueAble
   {
      
      private var _id:uint = 0;
      
      private var animation:MovieClip;
      
      public function BuffIconOfTW(param1:uint)
      {
         this._id = param1;
         this.addUI();
         super();
      }
      
      public function play() : void
      {
         if(this.animation)
         {
            this.animation.play();
         }
      }
      
      public function stop() : void
      {
         if(this.animation)
         {
            this.animation.stop();
         }
      }
      
      public function upDate() : void
      {
      }
      
      public function reset() : void
      {
         if(this.animation)
         {
            DisplayHelper.removeFromStage(this.animation);
            this.animation.stop();
            this.animation = null;
         }
         this._id = 0;
      }
      
      private function addUI() : void
      {
         this.removeUI();
         this.animation = SourceManagerOfTW.instance.getAnimationByName("buff_demo");
         if(!this.animation)
         {
         }
         this.addChild(this.animation);
         this.animation.gotoAndPlay(2);
      }
      
      private function removeUI() : void
      {
         if(this.animation)
         {
            DisplayHelper.removeFromStage(this.animation);
            this.animation.stop();
            this.animation = null;
         }
      }
      
      override public function dispose() : void
      {
         this.removeUI();
         super.dispose();
      }
      
      public function get reuseTime() : uint
      {
         return 0;
      }
      
      public function set reuseTime(param1:uint) : void
      {
      }
      
      public function get id() : uint
      {
         return this._id;
      }
   }
}

