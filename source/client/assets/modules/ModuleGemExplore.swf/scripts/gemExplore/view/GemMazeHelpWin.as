package gemExplore.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class GemMazeHelpWin extends PopUpWindow
   {
      
      public static const NAME:String = "GemMazeHelpWin";
      
      public static const WIDTH:int = 463;
      
      public static const HEIGHT:int = 376;
      
      public function GemMazeHelpWin()
      {
         super(WIDTH,HEIGHT,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.setSize(446,292);
         _loc1_.x = 8;
         _loc1_.y = 34;
         this.addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(448,272);
         _loc2_.y = 42;
         this.addChild(_loc2_);
         var _loc3_:Sprite = new Sprite();
         _loc3_.x = -8;
         _loc2_.addToPane(_loc3_);
         var _loc4_:TextFormat = TextFormatLib.format_verdana_0xffed89_12px;
         _loc4_.leading = 4;
         var _loc5_:Label = new Label("",_loc4_);
         _loc5_.x = 36;
         _loc5_.width = 390;
         _loc5_.wordWrap = true;
         _loc5_.mouseEnabled = false;
         _loc5_.multiline = true;
         var _loc6_:XMLList = XmlManager.getXml("gemupContent").children();
         var _loc7_:String = _loc6_.toString();
         _loc5_.htmlText = _loc7_;
         _loc3_.addChild(_loc5_);
         var _loc8_:Button = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         _loc8_.x = WIDTH - _loc8_.width >> 1;
         _loc8_.y = HEIGHT - 45;
         this.addChild(_loc8_);
         _loc8_.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
      }
      
      private function onMouseClickHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

