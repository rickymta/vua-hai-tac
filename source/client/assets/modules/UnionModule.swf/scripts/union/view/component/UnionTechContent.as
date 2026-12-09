package union.view.component
{
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class UnionTechContent extends UISprite
   {
      
      private var lblTitle:Label;
      
      private var lblContent:Label;
      
      private var bgSkin:UISkin;
      
      public function UnionTechContent(param1:int, param2:TextFormat = null, param3:TextFormat = null)
      {
         super();
         this.bgSkin = UIManager.getUISkin("level_bg");
         addChild(this.bgSkin);
         this.bgSkin.width = param1;
         this.lblTitle = new Label("",param2 || TextFormatLib.format_0xFFB932_12px);
         addChild(this.lblTitle);
         this.lblContent = new Label("",param3 || TextFormatLib.format_0xfff5ce_12px);
         addChild(this.lblContent);
      }
      
      public function get content() : String
      {
         return this.lblContent.text;
      }
      
      public function set contentColor(param1:uint) : void
      {
         this.lblContent.textColor = param1;
      }
      
      public function set title(param1:String) : void
      {
         this.lblTitle.text = param1;
         this.lblTitle.x = 65 - this.lblTitle.width >> 1;
      }
      
      public function set content(param1:String) : void
      {
         this.lblContent.text = param1;
         this.lblContent.x = this.bgSkin.width - 65 - this.lblContent.width >> 1;
         this.lblContent.x += 65;
      }
   }
}

