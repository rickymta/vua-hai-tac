package blackjack.view
{
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class HelpWindows extends PopUpWindow
   {
      
      public static const NAME:String = "HelpWindows";
      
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
         var _loc2_:XML = XmlManager.twentyone_lucky.children()[0];
         var _loc3_:Label = new Label();
         _loc3_.mouseEnabled = false;
         _loc3_.mouseWheelEnabled = false;
         var _loc4_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc4_.leading = 10;
         _loc3_.defaultTextFormat = _loc4_;
         _loc3_.htmlText = decodeURIComponent(String(_loc2_.@help).replace(/\\n/g,"\n"));
         _loc3_.x = 20;
         _loc3_.y = 50;
         _loc3_.width = 420;
         _loc3_.wordWrap = true;
         _loc3_.multiline = true;
         this.addChild(_loc3_);
         var _loc5_:Button = addChild(new Button(Globalization.getString("Gl.161"),null,64,UIManager.getMultiUISkin("button_big"))) as Button;
         _loc5_.textFormat.letterSpacing = 5;
         _loc5_.x = this.width - _loc5_.width >> 1;
         _loc5_.y = this.height - _loc5_.height - 20;
         _loc5_.addEventListener(MouseEvent.CLICK,onExitBtnClick);
      }
   }
}

