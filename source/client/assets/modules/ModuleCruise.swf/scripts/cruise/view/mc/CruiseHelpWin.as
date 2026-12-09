package cruise.view.mc
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CruiseHelpWin extends PopUpWindow
   {
      
      public static const NAME:String = "cruise.view.CruiseHelpWin";
      
      public static const WIDTH:int = 463;
      
      public static const HEIGHT:int = 376;
      
      private var _confrimBtn:Button;
      
      public function CruiseHelpWin()
      {
         var bg2:UISkin = null;
         var scrollPane:ScrollPane = null;
         var contentSp:Sprite = null;
         var cardConfig:XMLList = null;
         var value1:int = 0;
         var id:int = 0;
         var topLimit:XML = null;
         var value2:int = 0;
         var tf:TextFormat = null;
         var introText:Label = null;
         var cardIntro:XMLList = null;
         var notice:String = null;
         super(WIDTH,HEIGHT,UIManager.getUISkin("win_guide"));
         this.isLive = false;
         this.closeBtnVisible = false;
         bg2 = UIManager.getUISkin("pane_bg_light");
         bg2.width = 446;
         bg2.x = 8;
         bg2.y = 34;
         this.addChild(bg2);
         scrollPane = new ScrollPane(448,272);
         scrollPane.y = 42;
         this.addChild(scrollPane);
         contentSp = new Sprite();
         contentSp.x = -8;
         scrollPane.addToPane(contentSp);
         cardConfig = XmlManager.getXml("cruise").cruise;
         value1 = int(cardConfig.@free);
         id = int(Config.TOPLIMIT_CRUISE_TIMES);
         topLimit = XmlManager.getXml("top_limit").children().(@id == id)[0];
         value2 = int(topLimit.@topLimit);
         tf = TextFormatLib.format_verdana_0xffed89_12px;
         tf.leading = 4;
         introText = new Label("",tf);
         introText.x = 36;
         introText.width = 390;
         introText.wordWrap = true;
         introText.mouseEnabled = false;
         introText.multiline = true;
         cardIntro = XmlManager.getXml("cruiseContent").children();
         notice = cardIntro.toString();
         introText.htmlText = StringUtil.substitute(notice,value1,value2);
         contentSp.addChild(introText);
         bg2.height = 292;
         this._confrimBtn = new Button(Globalization.queding,null,75,UIManager.getMultiUISkin("button_big"));
         this._confrimBtn.x = WIDTH - this._confrimBtn.width >> 1;
         this._confrimBtn.y = bg2.height + bg2.y + 5;
         this.addChild(this._confrimBtn);
         this._confrimBtn.addEventListener(MouseEvent.CLICK,this.onMouseClickHandler);
         this.height = this._confrimBtn.y + this._confrimBtn.height + 10;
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

