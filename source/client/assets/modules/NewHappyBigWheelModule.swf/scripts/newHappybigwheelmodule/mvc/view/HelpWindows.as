package newHappybigwheelmodule.mvc.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HelpWindows extends PopUpWindow
   {
      
      public static const NAME:String = "happybigwheelmodule.mvc.view.HelpWindows";
      
      private var _scrollPane:ScrollPane;
      
      public function HelpWindows()
      {
         super(480,325);
         setTitleImageData(UIManager.getUISkin("titleTip").bitmapData,-10);
         isLive = false;
         this.initDis();
      }
      
      private function initDis() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("underGroundLightbg");
         _loc1_.setSize(460,245);
         this.addChild(_loc1_);
         _loc1_.x = this.width - _loc1_.width >> 1;
         _loc1_.y = 33;
         var _loc2_:Label = new Label();
         _loc2_.mouseEnabled = false;
         _loc2_.mouseWheelEnabled = false;
         var _loc3_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc3_.leading = 10;
         _loc2_.defaultTextFormat = _loc3_;
         _loc2_.text = Globalization.getString("HappyBigWheelModule.35");
         _loc2_.x = 20;
         _loc2_.y = 50;
         this.addChild(_loc2_);
         var _loc4_:Button = addChild(new Button(Globalization.getString("Gl.161"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         _loc4_.textFormat.letterSpacing = 5;
         _loc4_.x = this.width - _loc4_.width >> 1;
         _loc4_.y = this.height - _loc4_.height - 20;
         _loc4_.addEventListener(MouseEvent.CLICK,onExitBtnClick);
      }
   }
}

