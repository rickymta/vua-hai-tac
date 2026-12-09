package mmo.ui.control.scrollBar
{
   import flash.display.Stage;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class ScrollBarModel extends UISprite
   {
      
      protected var scrollBtn:ImgButton;
      
      protected var scrollTrack:UISprite;
      
      protected var scrollTrackBg:UISkin;
      
      protected var fixVal:int = 0;
      
      protected var minVal:int = 0;
      
      protected var maxVal:int = 0;
      
      protected var step:Number = 0;
      
      protected var _moveStep:Number = 0.15;
      
      protected var activeStg:Stage;
      
      public function ScrollBarModel()
      {
         super();
         this.mouseEnabled = false;
      }
      
      public function set moveStep(param1:Number) : void
      {
         this._moveStep = param1;
      }
      
      public function get moveStep() : Number
      {
         return this._moveStep;
      }
      
      public function set enabled(param1:Boolean) : void
      {
         this.visible = param1;
      }
      
      public function get enabled() : Boolean
      {
         return this.visible;
      }
   }
}

