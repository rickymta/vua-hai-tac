package mmo.ui.control.scrollBar
{
   import game.manager.UIManager;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class ScrollBar_Y extends ScrollBarModel_Y
   {
      
      public var minShowH:int = 0;
      
      public function ScrollBar_Y(param1:int = 60)
      {
         this.scrollTrack = new UISprite();
         this.scrollTrackBg = UIManager.getUISkin("scroll_track_bg");
         this.scrollTrack.addChild(this.scrollTrackBg);
         this.addChild(this.scrollTrack);
         this.arrow_Up = new ImgButton(UIManager.getMultiUISkin("scroll_up"));
         this.addChild(this.arrow_Up);
         this.arrow_Down = new ImgButton(UIManager.getMultiUISkin("scroll_down"));
         this.addChild(this.arrow_Down);
         this.scrollBtn = new ImgButton(UIManager.getMultiUISkin("scroll_btn"));
         this.addChild(this.scrollBtn);
         this.init(param1);
         super();
      }
      
      override protected function init(param1:int) : void
      {
         this.visible = param1 < this.minShowH ? false : true;
         this.resetScrollButtonSize(param1,1);
         param1 -= this.arrow_Down.height + this.arrow_Up.height + 4;
         this.scrollTrackBg.height = param1;
         this.scrollTrack.x = (this.arrow_Up.width - this.scrollTrack.width) / 2;
         this.scrollTrack.y = this.arrow_Up.height + 2;
         this.arrow_Down.y = this.scrollTrack.y + this.scrollTrack.height + 2;
         this.scrollBtn.x = (this.scrollTrack.width - this.scrollBtn.width >> 1) + this.scrollTrack.x;
         this.scrollBtn.y = this.scrollTrack.y;
         this.minVal = this.scrollTrack.y;
         this.maxVal = this.scrollTrack.y + this.scrollTrack.height - this.scrollBtn.height;
         this.step = (this.maxVal - this.minVal) / 100;
      }
      
      public function setHeight(param1:int) : void
      {
         var _loc2_:Number = this.progress;
         this.init(param1);
         this.setProgress(_loc2_);
      }
      
      public function resetScrollButtonSize(param1:Number, param2:Number) : void
      {
         var _loc3_:Number = (param1 > param2 ? 1 : param1 / param2) * this.scrollTrackBg.height;
         var _loc4_:Number = _loc3_ < 15 ? 15 : _loc3_;
         scrollBtn.setSize(scrollBtn.width,_loc4_);
         this.maxVal = this.scrollTrack.y + this.scrollTrack.height - this.scrollBtn.height;
         this.step = (this.maxVal - this.minVal) / 100;
      }
      
      public function resetScrollButtonSizeByScroll(param1:int, param2:Number) : void
      {
         var _loc3_:Number = (param1 == 1 ? 1 : param2 - param1 + 1) / param2 * this.scrollTrackBg.height;
         var _loc4_:Number = _loc3_ < 15 ? 15 : _loc3_;
         scrollBtn.setSize(scrollBtn.width,_loc4_);
         this.maxVal = this.scrollTrack.y + this.scrollTrack.height - this.scrollBtn.height;
         this.step = (this.maxVal - this.minVal) / 100;
      }
   }
}

