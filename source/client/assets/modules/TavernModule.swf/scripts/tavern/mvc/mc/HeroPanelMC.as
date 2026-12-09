package tavern.mvc.mc
{
   import flash.text.TextFieldAutoSize;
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
   
   public class HeroPanelMC extends UISprite
   {
      
      private var pane_bg:UISkin;
      
      public var title:Label;
      
      public var heroList:UIBox;
      
      public var leave_btn:Button;
      
      public var num_txt:Label;
      
      public var pageBtn:PageNavigator;
      
      public function HeroPanelMC()
      {
         super();
         this.pane_bg = UIManager.getUISkin("pane_bg");
         this.pane_bg.setSize(136,382);
         addChild(this.pane_bg);
         this.title = new Label(Globalization.getString("tavern.1"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 20;
         this.title.y = 2;
         this.title.width = 100;
         this.title.height = 20;
         addChild(this.title);
         this.heroList = new UIBox();
         this.heroList.lineMaxChildrenNumber = 2;
         this.heroList.rowMaxChildrenNumber = 5;
         this.heroList.leftSpace = 4;
         this.heroList.topSpace = 0;
         this.heroList.lineSpace = 6;
         this.heroList.rowSpace = 10;
         this.heroList.x = 12;
         this.heroList.y = 30;
         addChild(this.heroList);
         this.leave_btn = new Button(Globalization.getString("tavern.2"),TextFormatLib.format_0xffb932_12px,76);
         this.leave_btn.x = 34;
         this.leave_btn.y = 312;
         addChild(this.leave_btn);
         this.num_txt = new Label(Globalization.getString("formation.10"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.num_txt.autoSize = "center";
         this.num_txt.y = 296;
         this.num_txt.x = 46;
         this.num_txt.width = 48;
         addChild(this.num_txt);
         this.pageBtn = new PageNavigator();
         this.pageBtn.y = 348;
         this.pageBtn.x = 18;
         this.pageBtn.init(1,1);
         addChild(this.pageBtn);
      }
   }
}

