package WorldResSignup.ui
{
   import flash.display.Sprite;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   
   public class CtrlSignupItem extends Sprite
   {
      
      public var lblRank:Label;
      
      public var lblName:Label;
      
      public var lblLevel:Label;
      
      public var lblOffer:Label;
      
      public function CtrlSignupItem()
      {
         super();
         this.lblRank = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,false);
         this.lblRank.width = 38;
         this.lblRank.height = 18;
         this.lblName = new Label("",TextFormatLib.format_0xFFED89_12px_center,null,false);
         this.lblName.width = 160;
         this.lblName.x = 38;
         this.lblName.height = 18;
         this.lblLevel = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,false);
         this.lblLevel.width = 52;
         this.lblLevel.x = 198;
         this.lblLevel.height = 18;
         this.lblOffer = new Label("",TextFormatLib.format_0xFFFFFF_12px_center,null,false);
         this.lblOffer.width = 136;
         this.lblOffer.x = 250;
         this.lblOffer.height = 18;
         addChild(this.lblRank);
         addChild(this.lblName);
         addChild(this.lblLevel);
         addChild(this.lblOffer);
      }
   }
}

