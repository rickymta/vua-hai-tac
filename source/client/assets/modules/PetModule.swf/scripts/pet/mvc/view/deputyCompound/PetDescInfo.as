package pet.mvc.view.deputyCompound
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class PetDescInfo extends UISprite
   {
      
      public var descTxt:Label;
      
      public var equip_btn:Button;
      
      public var unequip_btn:Button;
      
      public var demutation:Button;
      
      public var grade_btn:Button;
      
      public var protect_btn:Button;
      
      public var unprotect_btn:Button;
      
      public function PetDescInfo()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("text_bg3");
         _loc1_.x = 10;
         _loc1_.y = 10;
         _loc1_.setSize(280,80);
         addChild(_loc1_);
         this.descTxt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.descTxt.x = 28;
         this.descTxt.y = 16;
         this.descTxt.multiline = true;
         this.descTxt.wordWrap = true;
         this.descTxt.width = 220;
         addChild(this.descTxt);
         this.equip_btn = new Button(Globalization.getString("deputyPet.15"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.equip_btn.x = 10;
         this.equip_btn.y = 118;
         addChild(this.equip_btn);
         this.equip_btn.setToolTip(Globalization.getString("expeditionWorld.119"));
         this.unequip_btn = new Button(Globalization.getString("deputyPet.16"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.unequip_btn.x = 10;
         this.unequip_btn.y = 118;
         this.unequip_btn.visible = false;
         addChild(this.unequip_btn);
         this.demutation = new Button(Globalization.getString("petSys.121"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.demutation.x = 240;
         this.demutation.y = 118;
         addChild(this.demutation);
         this.grade_btn = new Button(Globalization.getString("deputyPet.17"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.grade_btn.x = 86;
         this.grade_btn.y = 118;
         addChild(this.grade_btn);
         this.protect_btn = new Button(Globalization.getString("deputyPet.18"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.protect_btn.x = 164;
         this.protect_btn.y = 118;
         addChild(this.protect_btn);
         this.unprotect_btn = new Button(Globalization.getString("deputyPet.19"),TextFormatLib.format_0xFFB932_12px,60,UIManager.getMultiUISkin("button_big"));
         this.unprotect_btn.x = 164;
         this.unprotect_btn.y = 118;
         this.unprotect_btn.visible = false;
         addChild(this.unprotect_btn);
      }
   }
}

