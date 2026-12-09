package copy.ui.copyGroup
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CopySuspensionUI extends UISprite
   {
      
      private var _infoBg:UISkin;
      
      public var titleLabel:Label;
      
      private var _line1:UISkin;
      
      public var descLabel:Label;
      
      private var _challengeContainer:Sprite;
      
      private var _line2:UISkin;
      
      public var contentTitle:Label;
      
      public var content:Label;
      
      public function CopySuspensionUI()
      {
         super();
         this._infoBg = UIManager.getUISkin("info_bg");
         this._infoBg.width = 156;
         this._infoBg.height = 210;
         this.addChild(this._infoBg);
         this.titleLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.titleLabel.x = 16;
         this.titleLabel.y = 6;
         this.addChild(this.titleLabel);
         this._line1 = UIManager.getUISkin("line2");
         this._line1.width = 156;
         this._line1.y = 27;
         this.addChild(this._line1);
         this.descLabel = new Label("");
         var _loc1_:TextFormat = TextFormatLib.format_0xa2f74e_12px;
         _loc1_.leading = 4;
         this.descLabel.defaultTextFormat = _loc1_;
         this.descLabel.wordWrap = true;
         this.descLabel.width = 132;
         this.descLabel.x = 12;
         this.descLabel.y = 34;
         this.addChild(this.descLabel);
         this._challengeContainer = new Sprite();
         this.addChild(this._challengeContainer);
         this._challengeContainer.visible = false;
         this._line2 = UIManager.getUISkin("line2");
         this._line2.width = 156;
         this._challengeContainer.addChild(this._line2);
         this.contentTitle = new Label(Globalization.getString("copy.55"),TextFormatLib.format_0xFF2A00_12);
         this.contentTitle.x = 12;
         this.contentTitle.y = 4;
         this._challengeContainer.addChild(this.contentTitle);
         this.content = new Label("",TextFormatLib.format_0xFF2A00_12);
         this.content.wordWrap = true;
         this.content.x = 16;
         this.content.y = 22;
         this.content.width = 124;
         this._challengeContainer.addChild(this.content);
      }
      
      public function updateData(param1:String, param2:String, param3:Boolean, param4:String) : void
      {
         this.titleLabel.text = param1 ? param1 : "";
         this.descLabel.text = param2 ? param2 : "";
         this._challengeContainer.y = this.descLabel.height > 108 ? this.descLabel.height + this.descLabel.y : 148;
         if(!param3)
         {
            this._challengeContainer.visible = true;
            this.content.htmlText = StringUtil.substitute(Globalization.getString("copy.56"),param4);
            this._infoBg.height = this._challengeContainer.y + 65;
         }
         else
         {
            this._challengeContainer.visible = false;
            this._infoBg.height = this._challengeContainer.y + 8;
         }
      }
   }
}

