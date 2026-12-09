package pet.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class PetListMC extends Sprite
   {
      
      public var title:Label;
      
      public var petList:UIBox;
      
      public var label_petNum:Label;
      
      public var txt_petNum:Label;
      
      public var pageBtn:PageNavigator;
      
      public function PetListMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,466);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.x = 46;
         this.title.y = 3;
         addChild(this.title);
         this.petList = new UIBox();
         this.petList.x = 9;
         this.petList.y = 29;
         addChild(this.petList);
         this.label_petNum = new Label(Globalization.getString("petSys.67"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_petNum.x = 21;
         this.label_petNum.y = 414;
         addChild(this.label_petNum);
         this.txt_petNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_petNum.x = 105;
         this.txt_petNum.y = 414;
         addChild(this.txt_petNum);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 35;
         this.pageBtn.y = 435;
         addChild(this.pageBtn);
      }
   }
}

