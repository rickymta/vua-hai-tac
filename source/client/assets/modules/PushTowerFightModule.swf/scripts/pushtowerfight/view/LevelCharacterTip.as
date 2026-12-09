package pushtowerfight.view
{
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class LevelCharacterTip extends UISprite
   {
      
      private var bg:UISkin;
      
      public var lifeTxt:Label;
      
      public var phyAttackTxt:Label;
      
      public var phyDefenceTxt:Label;
      
      public var killAttackTxt:Label;
      
      public var killDefenceTxt:Label;
      
      public var magicAttackTxt:Label;
      
      public var magicDefenceTxt:Label;
      
      public var nextlifeTxt:Label;
      
      public var nextphyAttackTxt:Label;
      
      public var nextphyDefenceTxt:Label;
      
      public var nextkillAttackTxt:Label;
      
      public var nextkillDefenceTxt:Label;
      
      public var nextmagicAttackTxt:Label;
      
      public var nextmagicDefenceTxt:Label;
      
      public function LevelCharacterTip()
      {
         super();
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.bg = UIManager.getUISkin("text_bg_10");
         this.bg.setSize(260,175);
         addChild(this.bg);
         var _loc1_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.29"),TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 20;
         _loc1_.y = 5;
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("PushTowerFightTuituPan.30"),TextFormatLib.format_0xFF0000_14px,[FilterLib.glow_0x272727]);
         _loc2_.x = 130;
         _loc2_.y = 5;
         addChild(_loc2_);
         this.lifeTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.lifeTxt.x = 30;
         this.lifeTxt.y = 25;
         addChild(this.lifeTxt);
         this.phyAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.phyAttackTxt.x = 20;
         this.phyAttackTxt.y = 45;
         addChild(this.phyAttackTxt);
         this.phyDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.phyDefenceTxt.x = 20;
         this.phyDefenceTxt.y = 65;
         addChild(this.phyDefenceTxt);
         this.killAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.killAttackTxt.x = 20;
         this.killAttackTxt.y = 85;
         addChild(this.killAttackTxt);
         this.killDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.killDefenceTxt.x = 20;
         this.killDefenceTxt.y = 105;
         addChild(this.killDefenceTxt);
         this.magicAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.magicAttackTxt.x = 20;
         this.magicAttackTxt.y = 125;
         addChild(this.magicAttackTxt);
         this.magicDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.magicDefenceTxt.x = 20;
         this.magicDefenceTxt.y = 145;
         addChild(this.magicDefenceTxt);
         this.nextlifeTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextlifeTxt.x = 150;
         this.nextlifeTxt.y = 25;
         addChild(this.nextlifeTxt);
         this.nextphyAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextphyAttackTxt.x = 140;
         this.nextphyAttackTxt.y = 45;
         addChild(this.nextphyAttackTxt);
         this.nextphyDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextphyDefenceTxt.x = 140;
         this.nextphyDefenceTxt.y = 65;
         addChild(this.nextphyDefenceTxt);
         this.nextkillAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextkillAttackTxt.x = 140;
         this.nextkillAttackTxt.y = 85;
         addChild(this.nextkillAttackTxt);
         this.nextkillDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextkillDefenceTxt.x = 140;
         this.nextkillDefenceTxt.y = 105;
         addChild(this.nextkillDefenceTxt);
         this.nextmagicAttackTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextmagicAttackTxt.x = 140;
         this.nextmagicAttackTxt.y = 125;
         addChild(this.nextmagicAttackTxt);
         this.nextmagicDefenceTxt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.nextmagicDefenceTxt.x = 140;
         this.nextmagicDefenceTxt.y = 145;
         addChild(this.nextmagicDefenceTxt);
      }
   }
}

