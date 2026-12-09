package pet.mvc.view.deputyCompound
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class PetMc extends UISprite
   {
      
      public var title:Label;
      
      public var petList:UIBox;
      
      public var label_petNum:Label;
      
      public var txt_petNum:Label;
      
      public var pageBtn:PageNavigator;
      
      public var btn_openPos:Button;
      
      public var btn_salePet:Button;
      
      public function PetMc()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,397);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.x = 46;
         this.title.y = 3;
         addChild(this.title);
         this.petList = new UIBox();
         this.petList.x = 9;
         this.petList.y = 29;
         addChild(this.petList);
         this.btn_openPos = new Button(Globalization.getString("pet.2"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_openPos.setTextOffset(0,-2);
         this.btn_openPos.x = 9;
         this.btn_openPos.y = 288;
         addChild(this.btn_openPos);
         this.btn_salePet = new Button(Globalization.getString("deputyPet.21"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_salePet.setTextOffset(0,-2);
         this.btn_salePet.x = 81;
         this.btn_salePet.y = 288;
         addChild(this.btn_salePet);
         this.label_petNum = new Label(Globalization.getString("deputyPet.46"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_petNum.x = 21;
         this.label_petNum.y = 328;
         addChild(this.label_petNum);
         this.txt_petNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_petNum.x = 105;
         this.txt_petNum.y = 328;
         addChild(this.txt_petNum);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 35;
         this.pageBtn.y = 354;
         addChild(this.pageBtn);
      }
   }
}

