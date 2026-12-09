package view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class WinerGoods extends UISprite
   {
      
      public var goodsBg:UISkin;
      
      private var txt:Label;
      
      private var beiliBg:UISkin;
      
      private var goldBg:UISkin;
      
      private var yuansuBg:UISkin;
      
      private var haihunBg:UISkin;
      
      private var beiliTxt:Label;
      
      private var expTxt:Label;
      
      private var yuansuTxt:Label;
      
      private var haihunTxt:Label;
      
      public var beili:Label;
      
      public var yueli:Label;
      
      public var yuansu:Label;
      
      public var haihun:Label;
      
      public var goods:Slot;
      
      public var goods1:Slot;
      
      public function WinerGoods()
      {
         super();
         this.goodsBg = UIManager.getUISkin("group_bg");
         this.goodsBg.setSize(154,195);
         addChild(this.goodsBg);
         this.txt = new Label(Globalization.getString("towerfight.45"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 10;
         this.txt.y = 10;
         addChild(this.txt);
         this.beiliBg = UIManager.getUISkin("level_bg");
         this.beiliBg.x = 20;
         this.beiliBg.y = 39;
         this.beiliBg.width = 120;
         addChild(this.beiliBg);
         this.goldBg = UIManager.getUISkin("level_bg");
         this.goldBg.x = this.beiliBg.x;
         this.goldBg.y = this.beiliBg.y + 24;
         this.goldBg.width = 120;
         addChild(this.goldBg);
         this.yuansuBg = UIManager.getUISkin("level_bg");
         this.yuansuBg.x = this.goldBg.x;
         this.yuansuBg.y = this.goldBg.y + 24;
         this.yuansuBg.width = 120;
         addChild(this.yuansuBg);
         this.haihunBg = UIManager.getUISkin("level_bg");
         this.haihunBg.x = this.yuansuBg.x;
         this.haihunBg.y = this.yuansuBg.y + 24;
         this.haihunBg.width = 120;
         addChild(this.haihunBg);
         this.beiliTxt = new Label(Globalization.getString("towerfight.22"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.beiliTxt.x = this.beiliBg.x + 18;
         this.beiliTxt.y = 40;
         addChild(this.beiliTxt);
         this.expTxt = new Label(Globalization.getString("towerfight.23"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.expTxt.x = this.beiliTxt.x;
         this.expTxt.y = this.goldBg.y + 1;
         addChild(this.expTxt);
         this.yuansuTxt = new Label(Globalization.getString("towerfight.24"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.yuansuTxt.x = this.beiliTxt.x - 5;
         this.yuansuTxt.y = this.yuansuBg.y + 1;
         addChild(this.yuansuTxt);
         this.haihunTxt = new Label(Globalization.getString("towerfight.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.haihunTxt.x = this.yuansuTxt.x;
         this.haihunTxt.y = this.haihunBg.y + 1;
         addChild(this.haihunTxt);
         this.beili = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.beili.x = this.beiliTxt.x + 40;
         this.beili.y = this.beiliTxt.y;
         this.beili.width = 60;
         this.beili.autoSize = "center";
         addChild(this.beili);
         this.yueli = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.yueli.x = this.expTxt.x + 40;
         this.yueli.y = this.expTxt.y;
         this.yueli.width = 60;
         this.yueli.autoSize = "center";
         addChild(this.yueli);
         this.yuansu = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.yuansu.x = this.yuansuTxt.x + 45;
         this.yuansu.y = this.yuansuTxt.y;
         this.yuansu.width = 60;
         this.yuansu.autoSize = "center";
         addChild(this.yuansu);
         this.haihun = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.haihun.x = this.haihunTxt.x + 45;
         this.haihun.y = this.haihunTxt.y;
         this.haihun.width = 60;
         this.haihun.autoSize = "center";
         addChild(this.haihun);
         this.goods = new Slot();
         this.goods.x = this.haihunBg.x;
         this.goods.y = this.haihunBg.y + 30;
         addChild(this.goods);
         this.goods1 = new Slot();
         this.goods1.x = this.goods.x + this.goods.width + 20;
         this.goods1.y = this.goods.y;
         addChild(this.goods1);
      }
   }
}

