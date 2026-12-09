package copy.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextField;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroCopyPassWindow extends UISprite
   {
      
      private var _confirmBtn:Button;
      
      private var _tip1:TextField = new TextField();
      
      private var _tip2:TextField = new TextField();
      
      private var _txtFormat:TextFormat = TextFormatLib.format_0xFFB932_12px;
      
      private var _nameTxtFormat:TextFormat = TextFormatLib.format_0x00FF00_12px;
      
      private var _bg:UISkin;
      
      private var _bg2:UISkin;
      
      private var _title:Label;
      
      private var _passImg:UISkin;
      
      private var _lineBg:UISkin;
      
      private var _getItemContainer:Sprite;
      
      private var _heroFace:Icon;
      
      private var _iconBg:UISkin;
      
      public function HeroCopyPassWindow()
      {
         super();
         this.init();
      }
      
      public function get confirmBtn() : Button
      {
         return this._confirmBtn;
      }
      
      public function setContent(param1:String, param2:String, param3:String) : void
      {
         this._tip1.defaultTextFormat = this._txtFormat;
         this._tip1.htmlText = StringUtil.substitute(Globalization.getString("heroCopy.7"),param2);
         this._tip1.autoSize = "center";
         addChild(this._tip1);
         this._tip2.htmlText = StringUtil.substitute(Globalization.getString("heroCopy.8"),param1);
         this._tip2.defaultTextFormat = this._txtFormat;
         this._tip2.autoSize = "center";
         addChild(this._tip2);
         this._title = new Label(param2,TextFormatLib.format_0xfff5ce_14px,null,true);
         this._title.x = 10;
         this._title.y = 6;
         this._title.autoSize = "center";
         this._title.width = 358;
         addChild(this._title);
         this._heroFace.setData(param3);
      }
      
      private function init() : void
      {
         this._bg = UIManager.getUISkin("win_blank");
         this._bg.width = 378;
         this._bg.height = 297;
         addChild(this._bg);
         this._bg2 = UIManager.getUISkin("pane_bg");
         this._bg2.x = 10;
         this._bg2.y = 5;
         this._bg2.width = 350;
         this._bg2.height = 250;
         addChild(this._bg2);
         this._iconBg = UIManager.getUISkin("icon_bg");
         this._iconBg.width = 72;
         this._iconBg.height = 72;
         this._iconBg.x = 153;
         this._iconBg.y = 129;
         addChild(this._iconBg);
         this._heroFace = new Icon();
         this._heroFace.x = 154;
         this._heroFace.y = 130;
         addChild(this._heroFace);
         this._tip1.y = 105;
         this._tip1.width = this._bg.width - this._tip1.x;
         this._tip2.y = 215;
         this._tip2.width = this._bg.width - this._tip2.x;
         this._confirmBtn = new Button(Globalization.getString("heroCopy.9"),this._txtFormat,80,UIManager.getMultiUISkin("button_big"));
         this._confirmBtn.x = (this.width - this._confirmBtn.width) / 2;
         this._confirmBtn.y = 260;
         addChild(this._confirmBtn);
      }
   }
}

