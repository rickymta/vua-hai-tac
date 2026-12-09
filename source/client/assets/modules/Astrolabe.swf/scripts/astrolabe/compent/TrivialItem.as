package astrolabe.compent
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class TrivialItem extends UISprite
   {
      
      private var bg:UISkin;
      
      private var titleUic:Label;
      
      private var contentUic:Label;
      
      private var _title:String;
      
      private var _content:String;
      
      public function TrivialItem(param1:int, param2:TextFormat = null, param3:TextFormat = null)
      {
         super();
         this.bg = UIManager.getUISkin("level_bg");
         this.bg.width = param1;
         this.addChild(this.bg);
         this.titleUic = new Label("",param3 == null ? TextFormatLib.format_0xFFB932_12px : param3);
         this.addChild(this.titleUic);
         this.contentUic = new Label("",param2 == null ? TextFormatLib.format_0xfff5ce_12px : param2);
         this.addChild(this.contentUic);
      }
      
      public function setTile(param1:String) : void
      {
         this.titleUic.text = param1;
         this.titleUic.x = (58 - this.titleUic.width) / 2;
      }
      
      public function setContent(param1:String) : void
      {
         this.contentUic.text = param1;
         this.contentUic.x = 58 + (this.width - 58 - this.contentUic.width) / 2;
      }
      
      public function setcontentUicColor(param1:uint) : void
      {
         this.contentUic.textColor = param1;
      }
      
      public function get title() : String
      {
         return this._title;
      }
      
      public function set title(param1:String) : void
      {
         this._title = param1;
         this.setTile(this._title);
      }
      
      public function get content() : String
      {
         return this._content;
      }
      
      public function set content(param1:String) : void
      {
         this._content = param1;
         this.setContent(param1);
      }
   }
}

