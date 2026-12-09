package user.view.userInfoBox
{
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.scrollBar.ScrollBarModel_X;
   
   public class Slider extends ScrollBarModel_X
   {
      
      public function Slider(param1:int = 60)
      {
         this.arrow_Left = new TextButton("Min");
         this.arrow_Right = new TextButton("Max");
         this.scrollTrack = new UISprite();
         this.scrollTrackBg = UIManager.getUISkin("slider_track2");
         this.scrollTrack.addChild(this.scrollTrackBg);
         this.addChild(this.scrollTrack);
         this.scrollBtn = new ImgButton(UIManager.getMultiUISkin("sliderBtn"));
         this.addChild(this.scrollBtn);
         this.init(param1);
         super();
      }
      
      protected function init(param1:int) : void
      {
         this.scrollTrackBg.setSize(param1,this.scrollTrackBg.height);
         this.scrollTrack.x = this.arrow_Left.width;
         this.scrollTrack.y = 6;
         this.arrow_Right.x = this.scrollTrack.width + this.scrollTrack.x;
         this.scrollBtn.x = this.scrollTrack.x;
         this.scrollBtn.y = 0;
         this.minVal = this.scrollTrack.x;
         this.maxVal = this.scrollTrack.x + this.scrollTrack.width - this.scrollBtn.width;
         this.step = (this.maxVal - this.minVal) / 100;
      }
      
      override public function get progress() : Number
      {
         return Math.ceil((this.scrollBtn.x - this.minVal) / this.step) / 100;
      }
   }
}

