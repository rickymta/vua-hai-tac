package mmo.ui.control.infoMC
{
   import flash.text.StyleSheet;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TitleInfo extends UISprite
   {
      
      private var titleskin:UISkin;
      
      private var bgskin:UISkin;
      
      private var txtTitle:Label;
      
      public var txtContent:Label;
      
      private var _titleW:int;
      
      private var _infoW:int;
      
      public function TitleInfo(param1:TextFormat = null, param2:TextFormat = null, param3:int = 67)
      {
         super();
         this.bgskin = UIManager.getUISkin("text_bg");
         addChild(this.bgskin);
         this._infoW = this.bgskin.width;
         this.titleskin = UIManager.getUISkin("title_bg_2");
         addChild(this.titleskin);
         this._titleW = this.titleskin.width;
         this.bgskin.height = this.titleskin.height;
         this.txtTitle = new Label("",param1 || TextFormatLib.format_0xebce82_12px);
         addChild(this.txtTitle);
         this.txtTitle.x = 2;
         this.txtContent = new Label("",param2 || TextFormatLib.format_verdana_0xFFF5CE_12px);
         addChild(this.txtContent);
         this.titleW = param3;
      }
      
      public function set titleW(param1:int) : void
      {
         this._titleW = param1;
         this.titleskin.width = param1;
         this.updatePos();
      }
      
      public function set infoW(param1:int) : void
      {
         this._infoW = param1;
         this.bgskin.width = param1;
         this.updatePos();
      }
      
      private function updatePos() : void
      {
         this.txtContent.x = (this._infoW - this._titleW - this.txtContent.width) / 2 + this._titleW - 10;
         this.txtTitle.x = (this._titleW - 11 - this.txtTitle.width) / 2;
      }
      
      public function set titleText(param1:String) : void
      {
         this.txtTitle.text = param1;
         this.txtTitle.x = (this._titleW - 11 - this.txtTitle.width) / 2;
         this.txtTitle.y = (this.titleskin.height - this.txtTitle.height >> 1) - 1;
      }
      
      public function get titleText() : String
      {
         return this.txtTitle.text;
      }
      
      public function set contentText(param1:String) : void
      {
         this.txtContent.text = param1;
         this.txtContent.y = (this.bgskin.height - this.txtContent.height >> 1) - 1;
         this.updatePos();
      }
      
      public function set contentHtmlText(param1:String) : void
      {
         this.txtContent.htmlText = param1;
         this.txtContent.y = (this.bgskin.height - this.txtContent.height >> 1) - 1;
         this.updatePos();
      }
      
      public function set contentTextCSS(param1:String) : void
      {
         var _loc2_:StyleSheet = new StyleSheet();
         _loc2_.parseCSS(param1);
         this.txtContent.styleSheet = _loc2_;
      }
      
      public function set contentTextColor(param1:Number) : void
      {
         this.txtContent.textColor = param1;
      }
      
      public function get contentLbl() : Label
      {
         return this.txtContent;
      }
      
      public function get contentHtmlText() : String
      {
         return this.txtContent.htmlText;
      }
      
      public function get contentText() : String
      {
         return this.txtContent.text;
      }
   }
}

