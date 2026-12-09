package gemSignature.view.component
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class HeroPanelMC extends UISprite
   {
      
      public var heroList:UIBox;
      
      public var btn_page:PageNavigator;
      
      public function HeroPanelMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(114,394);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("Strengthen.52"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.x = 12;
         _loc2_.y = 3;
         _loc2_.width = 90;
         _loc2_.height = 20;
         addChild(_loc2_);
         this.heroList = new UIBox();
         this.heroList.lineMaxChildrenNumber = 2;
         this.heroList.rowMaxChildrenNumber = 5;
         this.heroList.leftSpace = 0;
         this.heroList.topSpace = 2;
         this.heroList.lineSpace = 6;
         this.heroList.rowSpace = 2;
         this.heroList.x = 7;
         this.heroList.y = 26;
         addChild(this.heroList);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 6;
         this.btn_page.y = 364;
         addChild(this.btn_page);
      }
   }
}

