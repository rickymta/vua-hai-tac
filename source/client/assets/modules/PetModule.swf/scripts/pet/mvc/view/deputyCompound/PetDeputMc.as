package pet.mvc.view.deputyCompound
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   
   public class PetDeputMc extends UISprite
   {
      
      public var title:Label;
      
      public var petList:UIBox;
      
      public var pageBtn:PageNavigator;
      
      public function PetDeputMc()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,402);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.x = 46;
         this.title.y = 3;
         addChild(this.title);
         this.petList = new UIBox();
         this.petList.x = 9;
         this.petList.y = 29;
         addChild(this.petList);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 25;
         this.pageBtn.y = 370;
         addChild(this.pageBtn);
      }
   }
}

