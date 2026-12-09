package gemSignature.view.component
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.TabButton;
   import util.Globalization;
   
   public class GemListPanelMC extends Sprite
   {
      
      public var title:Label;
      
      public var btn_bag:TabButton;
      
      public var btn_page:PageNavigator;
      
      public var rapidWayBtn:Button;
      
      public var box:UIBox;
      
      public var notice:Sprite;
      
      public function GemListPanelMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(308,392);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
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
         this.box.rowMaxChildrenNumber = 6;
         this.box.lineSpace = this.box.rowSpace = 2;
         this.box.fixWidth = 138;
         this.box.x = 12;
         this.box.y = 32;
         addChild(this.box);
         this.notice = new Sprite();
         this.notice.x = 80;
         this.notice.y = 328;
         this.notice.visible = false;
         addChild(this.notice);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 103;
         this.btn_page.y = 363;
         addChild(this.btn_page);
      }
   }
}

