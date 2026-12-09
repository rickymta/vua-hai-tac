package pushtowerfight.view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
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
      
      public var yuansuTxt:Label;
      
      public var haihunTxt:Label;
      
      public var belly:Label;
      
      public var element:Label;
      
      public var energy:Label;
      
      public function AwardBoxTip()
      {
         super();
         this.goodsBg = UIManager.getUISkin("info_bg");
         this.goodsBg.setSize(130,120);
         addChild(this.goodsBg);
         this.txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt.x = 10;
         this.txt.y = 10;
         addChild(this.txt);
         this.yuansuTxt = new Label(Globalization.getString("PushTowerFightTuituPan.32"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.yuansuTxt.x = 17;
         this.yuansuTxt.y = 62;
         addChild(this.yuansuTxt);
         this.haihunTxt = new Label(Globalization.getString("PushTowerFightTuituPan.33"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.haihunTxt.x = this.yuansuTxt.x;
         this.haihunTxt.y = 80;
         addChild(this.haihunTxt);
         this.belly = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.belly.x = 24;
         this.belly.y = 14;
         this.belly.width = 60;
         this.belly.autoSize = "center";
         addChild(this.belly);
         this.element = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.element.x = this.yuansuTxt.x + 40;
         this.element.y = this.yuansuTxt.y;
         this.element.width = 60;
         this.element.autoSize = "center";
         addChild(this.element);
         this.energy = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.energy.x = this.haihunTxt.x + 40;
         this.energy.y = this.haihunTxt.y;
         this.energy.width = 60;
         this.energy.autoSize = "center";
         addChild(this.energy);
      }
   }
}

