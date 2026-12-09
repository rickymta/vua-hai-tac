package partner.mvc.mc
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
   import util.Globalization;
   
   public class HeroPanelMC extends Sprite
   {
      
      public var title:Label;
      
      public var txt_heroNum:Label;
      
      public var label_heroNum:Label;
      
      public var pageBtn:PageNavigator;
      
      public var btn_training:Button;
      
      public var heroList:UIBox;
      
      public var bg:UISkin;
      
      public function HeroPanelMC()
      {
         super();
         this.bg = UIManager.getUISkin("pane_bg");
         this.bg.setSize(136,428);
         addChild(this.bg);
         this.title = new Label(Globalization.getString("copy.7"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 14;
         this.title.y = 3;
         this.title.width = 110;
         this.title.height = 20;
         addChild(this.title);
         this.label_heroNum = new Label(Globalization.getString("trainHero.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.label_heroNum.x = 10;
         this.label_heroNum.y = 318;
         addChild(this.label_heroNum);
         this.txt_heroNum = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_heroNum.x = 90;
         this.txt_heroNum.y = 318;
         addChild(this.txt_heroNum);
         this.heroList = new UIBox();
         this.heroList.x = 9;
         this.heroList.y = 34;
         addChild(this.heroList);
         this.btn_training = new Button(Globalization.getString("trainHero.23"),TextFormatLib.format_0xFFB932_12px,76);
         this.btn_training.x = 32;
         this.btn_training.y = 345;
         addChild(this.btn_training);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 20;
         this.pageBtn.y = 390;
         addChild(this.pageBtn);
      }
   }
}

