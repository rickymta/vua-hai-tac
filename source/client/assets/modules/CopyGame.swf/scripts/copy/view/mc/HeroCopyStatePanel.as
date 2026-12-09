package copy.view.mc
{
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
   
   public class HeroCopyStatePanel extends UISprite
   {
      
      private var _bg:UISkin;
      
      private var _iconBg:UISkin;
      
      public var icon:Icon;
      
      private var _groupNameBg:UISkin;
      
      private var _groupName:Label;
      
      private var _surplusNumLabel:Label;
      
      public var surplusNum:Label;
      
      public var addNumBtn:Button;
      
      public var againBtn:Button;
      
      private var _passPrizeTxt:TextField = new TextField();
      
      private var _passPrizeContent:TextField = new TextField();
      
      private var _txtFormat:TextFormat = TextFormatLib.format_0xFFB932_12px;
      
      private var _nameTxtFormat:TextFormat = TextFormatLib.format_0x00A8FF_12px;
      
      private var _prizeFormat:TextFormat = TextFormatLib.format_0x00FF00_12px;
      
      public function HeroCopyStatePanel()
      {
         super();
         this._bg = UIManager.getUISkin("bg_v5");
         this._bg.width = 257;
         this._bg.height = 76;
         addChild(this._bg);
         this._iconBg = UIManager.getUISkin("icon_bg");
         this._iconBg.width = 72;
         this._iconBg.height = 72;
         this._iconBg.x = 19;
         this._iconBg.y = 19;
         addChild(this._iconBg);
         this.icon = new Icon();
         this.icon.x = 20;
         this.icon.y = 20;
         addChild(this.icon);
         this._passPrizeTxt.text = Globalization.getString("heroCopy.6");
         this._passPrizeTxt.setTextFormat(this._prizeFormat);
         this._passPrizeTxt.x = 115;
         this._passPrizeTxt.y = 31;
         addChild(this._passPrizeTxt);
         this._passPrizeContent.x = 115;
         this._passPrizeContent.y = 51;
         addChild(this._passPrizeContent);
         this._surplusNumLabel = new Label(Globalization.getString("copy.52"),TextFormatLib.format_verdana_0xffed89_14px);
         this._surplusNumLabel.x = 115;
         this._surplusNumLabel.y = 8;
         this.addChild(this._surplusNumLabel);
         this.surplusNum = new Label("",TextFormatLib.format_Verdana_0x00FF00_18px);
         this.surplusNum.x = this._surplusNumLabel.x + this._surplusNumLabel.width;
         this.surplusNum.y = 6;
         this.addChild(this.surplusNum);
         this.addNumBtn = new Button(Globalization.getString("copy.53"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.addNumBtn.x = 112;
         this.addNumBtn.y = 79;
         this.addChild(this.addNumBtn);
         this.againBtn = new Button(Globalization.getString("copy.54"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.againBtn.x = this.addNumBtn.x + this.addNumBtn.width + 10;
         this.againBtn.y = 79;
         this.addChild(this.againBtn);
      }
      
      public function setTxt(param1:String) : void
      {
         this._passPrizeContent.defaultTextFormat = this._txtFormat;
         this._passPrizeContent.htmlText = StringUtil.substitute(Globalization.getString("heroCopy.2"),param1);
      }
      
      public function updateData(param1:String, param2:String, param3:int) : void
      {
         this.icon.setData(param1);
         this.surplusNum.text = param3.toString();
      }
   }
}

