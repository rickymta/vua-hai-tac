package mmo.ui.control.slider
{
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.button.TextButton;
   import mmo.ui.control.scrollBar.ScrollBarModel_X;
   
   public class Slider_X extends ScrollBarModel_X
   {
      
      public function Slider_X(param1:int = 60)
      {
         this.scrollTrack = new UISprite();
         this.scrollTrackBg = UIManager.getUISkin("sliderTrack");
         this.scrollTrack.addChild(this.scrollTrackBg);
         this.addChild(this.scrollTrack);
         this.arrow_Left = new TextButton("Min");
         this.addChild(this.arrow_Left);
         this.arrow_Right = new TextButton("Max");
         this.addChild(this.arrow_Right);
         this.scrollBtn = new ImgButton(UIManager.getMultiUISkin("sliderBtn"));
         this.addChild(this.scrollBtn);
         this.init(param1);
         super();
      }
      
      protected function init(param1:int) : void
      {
         this.scrollTrackBg.setSize(param1,this.scrollTrackBg.height);
         this.scrollTrack.x = this.arrow_Left.width + 2;
         this.scrollTrack.y = 6;
         this.arrow_Right.x = this.scrollTrack.width + this.scrollTrack.x + 3;
         this.scrollBtn.x = this.scrollTrack.x;
         this.scrollBtn.y = 0;
         this.minVal = this.scrollTrack.x;
         this.maxVal = this.scrollTrack.x + this.scrollTrack.width - this.scrollBtn.width;
         this.step = (this.maxVal - this.minVal) / 100;
      }
      
      public function setWidth(param1:int) : void
      {
         var _loc2_:Number = this.progress;
         this.init(param1);
         this.setProgress(_loc2_);
      }
      
      public function resetScrollButtonSize(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = (param1 > param2 ? 1 : param1 / param2) * this.scrollTrackBg.width;
         var _loc4_:Number = _loc3_ < 15 ? 15 : _loc3_;
         scrollBtn.setSize(_loc4_,scrollBtn.height);
         this.maxVal = this.scrollTrack.x + this.scrollTrack.width - this.scrollBtn.width;
         this.step = (this.maxVal - this.minVal) / 100;
      }
      
      public function resetScrollButtonSizeByScroll(param1:int, param2:Number) : void
      {
         var _loc3_:Number = (param1 == 1 ? 1 : param2 - param1 + 1) / param2 * this.scrollTrackBg.width;
         var _loc4_:Number = _loc3_ < 15 ? 15 : _loc3_;
         scrollBtn.setSize(_loc4_,scrollBtn.height);
         this.maxVal = this.scrollTrack.x + this.scrollTrack.width - this.scrollBtn.width;
         this.step = (this.maxVal - this.minVal) / 100;
      }
   }
}

