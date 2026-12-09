package WorldRes.ui
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CtrlTitleContainer extends Sprite
   {
      
      public var lblContent:Label;
      
      public function CtrlTitleContainer(param1:String, param2:TextFormat)
      {
         super();
         var _loc3_:UISkin = UIManager.getUISkin("text_bg");
         _loc3_.width = 190;
         _loc3_.height = 27;
         this.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc4_.width = 63;
         _loc4_.height = 26;
         this.addChild(_loc4_);
         this.lblContent = new Label("",param2,null,false);
         this.lblContent.width = 120;
         this.lblContent.height = 26;
         this.lblContent.x = 65;
         addChild(this.lblContent);
         var _loc5_:Label = new Label(param1,TextFormatLib.format_0xebce82_12px);
         _loc5_.y = 4;
         addChild(_loc5_);
         this.lblContent.y = 3;
      }
   }
}

