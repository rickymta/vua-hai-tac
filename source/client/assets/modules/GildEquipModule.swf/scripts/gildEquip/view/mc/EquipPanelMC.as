package gildEquip.view.mc
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.TabButton;
   import util.Globalization;
   
   public class EquipPanelMC extends Sprite
   {
      
      public var title:Label;
      
      public var btn_bag:TabButton;
      
      public var btn_page:PageNavigator;
      
      public var box:UIBox;
      
      public var notice:Sprite;
      
      public var openTransferSp:Sprite;
      
      public function EquipPanelMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(308,396);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.51"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 12;
         this.title.y = 2;
         this.title.width = 280;
         addChild(this.title);
         this.btn_bag = new TabButton("",UIManager.getMultiUISkin("forge_bag"));
         this.btn_bag.x = -56;
         this.btn_bag.y = 306;
         addChild(this.btn_bag);
         this.box = new UIBox();
         this.box.type = UIBox.STYLE_RECTANGLE_FIXWIDTH;
         this.box.leftSpace = 0;
         this.box.topSpace = 0;
         this.box.lineMaxChildrenNumber = 2;
         this.box.rowMaxChildrenNumber = 4;
         this.box.lineSpace = this.box.rowSpace = 2;
         this.box.fixWidth = 138;
         this.box.x = 12;
         this.box.y = 32;
         addChild(this.box);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 103;
         this.btn_page.y = 350;
         addChild(this.btn_page);
      }
   }
}

