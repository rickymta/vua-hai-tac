package game.modules.activity.view.win.help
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
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CardShopIntroWin extends PopUpWindow
   {
      
      public static const NAME:String = "CardShopIntroWin";
      
      public static const WIDTH:int = 463;
      
      public static const HEIGHT:int = 376;
      
      private var _confrimBtn:Button;
      
      public function CardShopIntroWin()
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
         var _loc4_:XMLList = XmlManager.getXml("card_config").card_config;
         var _loc5_:int = int(_loc4_.@ante);
         var _loc6_:int = int(_loc4_.@ante);
         var _loc7_:int = int(_loc4_.@cut) / 100;
         var _loc8_:TextFormat = TextFormatLib.format_verdana_0xffed89_12px;
         _loc8_.leading = 4;
         var _loc9_:Label = new Label("",_loc8_);
         _loc9_.x = 36;
         _loc9_.width = 390;
         _loc9_.wordWrap = true;
         _loc9_.mouseEnabled = false;
         _loc9_.multiline = true;
         var _loc10_:XMLList = XmlManager.getXml("cardContent").children();
         var _loc11_:String = _loc10_.toString();
         _loc9_.htmlText = StringUtil.substitute(_loc11_,_loc5_,_loc6_,_loc7_);
         _loc3_.addChild(_loc9_);
         this._confrimBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this._confrimBtn.x = WIDTH - this._confrimBtn.width >> 1;
         this._confrimBtn.y = HEIGHT - 45;
         this.addChild(this._confrimBtn);
         this._confrimBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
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

