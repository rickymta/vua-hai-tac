package userHookOn.view.ui
{
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class OnhookListUI extends UISprite
   {
      
      private var _textBg:UISkin;
      
      private var _textLabelBg:UISkin;
      
      private var _textLabel:Label;
      
      public var textValue:Label;
      
      public function OnhookListUI(param1:String)
      {
         super();
         this._textBg = UIManager.getUISkin("areaBack");
         this._textBg.width = 170;
         this._textBg.height = 27;
         this.addChild(this._textBg);
         this._textLabelBg = UIManager.getUISkin("title_bg_2");
         this._textLabelBg.width = 61;
         this._textLabelBg.height = 26;
         this.addChild(this._textLabelBg);
         this._textLabel = new Label(param1,TextFormatLib.format_0xebce82_12px);
         this._textLabel.x = 1;
         this._textLabel.y = 2;
         this.addChild(this._textLabel);
         this.textValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px,null,true);
         this.textValue.x = 66;
         this.textValue.y = 3;
         this.addChild(this.textValue);
      }
   }
}

