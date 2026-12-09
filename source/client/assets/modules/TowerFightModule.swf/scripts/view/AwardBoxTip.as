package view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class AwardBoxTip extends UISprite
   {
      
      public var goodsBg:UISkin;
      
      public var txt:Label;
      
      public var txt1:Label;
      
      private var beiliTxt:Label;
      
      private var expTxt:Label;
      
      private var yuansuTxt:Label;
      
      private var haihunTxt:Label;
      
      private var demonKernelTxt:Label;
      
      public var belly:Label;
      
      public var exp:Label;
      
      public var element:Label;
      
      public var energy:Label;
      
      public var demonKernel:Label;
      
      public var goodList:UIBox;
      
      public function AwardBoxTip()
      {
         super();
         this.goodsBg = UIManager.getUISkin("info_bg");
         this.goodsBg.setSize(154,145);
         addChild(this.goodsBg);
         this.txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 10;
         this.txt.y = 10;
         addChild(this.txt);
         this.beiliTxt = new Label(Globalization.getString("towerfight.22"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.beiliTxt.x = 24;
         this.beiliTxt.y = 30;
         addChild(this.beiliTxt);
         this.expTxt = new Label(Globalization.getString("towerfight.23"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.expTxt.x = this.beiliTxt.x;
         this.expTxt.y = 50;
         addChild(this.expTxt);
         this.yuansuTxt = new Label(Globalization.getString("towerfight.24"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.yuansuTxt.x = this.beiliTxt.x - 5;
         this.yuansuTxt.y = 70;
         addChild(this.yuansuTxt);
         this.haihunTxt = new Label(Globalization.getString("towerfight.25"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.haihunTxt.x = this.yuansuTxt.x;
         this.haihunTxt.y = 90;
         addChild(this.haihunTxt);
         this.demonKernelTxt = new Label(Globalization.getString("finestrength.7"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.demonKernelTxt.x = this.haihunTxt.x;
         this.demonKernelTxt.y = 110;
         addChild(this.demonKernelTxt);
         this.belly = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.belly.x = this.beiliTxt.x + 45;
         this.belly.y = this.beiliTxt.y;
         this.belly.width = 60;
         this.belly.autoSize = "center";
         addChild(this.belly);
         this.exp = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.exp.x = this.expTxt.x + 45;
         this.exp.y = this.expTxt.y;
         this.exp.width = 60;
         this.exp.autoSize = "center";
         addChild(this.exp);
         this.element = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.element.x = this.yuansuTxt.x + 50;
         this.element.y = this.yuansuTxt.y;
         this.element.width = 60;
         this.element.autoSize = "center";
         addChild(this.element);
         this.energy = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.energy.x = this.haihunTxt.x + 50;
         this.energy.y = this.haihunTxt.y;
         this.energy.width = 60;
         this.energy.autoSize = "center";
         addChild(this.energy);
         this.demonKernel = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.demonKernel.x = this.demonKernelTxt.x + 50;
         this.demonKernel.y = this.demonKernelTxt.y;
         this.demonKernel.width = 60;
         this.demonKernel.autoSize = "center";
         addChild(this.demonKernel);
         this.goodList = new UIBox();
         this.goodList.lineMaxChildrenNumber = 2;
         this.goodList.rowMaxChildrenNumber = 3;
         this.goodList.topSpace = 0;
         this.goodList.leftSpace = 7;
         this.goodList.rowSpace = 20;
         this.goodList.lineSpace = 10;
         this.goodList.x = 12;
         this.goodList.y = 130;
         addChild(this.goodList);
      }
   }
}

