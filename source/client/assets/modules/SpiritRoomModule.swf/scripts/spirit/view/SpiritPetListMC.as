package spirit.view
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
   
   public class SpiritPetListMC extends Sprite
   {
      
      public var title:Label;
      
      public var petList:UIBox;
      
      public var label_petNum:Label;
      
      public var txt_petNum:Label;
      
      public var pageBtn:PageNavigator;
      
      private var curY:int = 60;
      
      public function SpiritPetListMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(160,466 - this.curY);
         addChild(_loc1_);
         this.title = new Label("",TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.x = 46;
         this.title.y = 3;
         addChild(this.title);
         this.petList = new UIBox();
         this.petList.x = 9;
         this.petList.y = 29;
         addChild(this.petList);
         this.label_petNum = new Label(Globalization.getString("spirit.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_petNum.x = 25;
         this.label_petNum.y = 414 - this.curY;
         addChild(this.label_petNum);
         this.txt_petNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_petNum.x = 100;
         this.txt_petNum.y = 414 - this.curY;
         addChild(this.txt_petNum);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 35;
         this.pageBtn.y = 435 - this.curY;
         addChild(this.pageBtn);
      }
   }
}

