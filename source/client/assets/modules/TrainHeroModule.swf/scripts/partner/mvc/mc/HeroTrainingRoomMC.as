package partner.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class HeroTrainingRoomMC extends Sprite
   {
      
      public var btn_cd:Button;
      
      public var txt_costTime:Label;
      
      public var txt_posNum:Label;
      
      public var txt_costGold:Label;
      
      public var heroPosList:UIBox;
      
      public var pageBtn:PageNavigator;
      
      public var btn_goldUpgrade:Button;
      
      public var txt_costFood:Label;
      
      public var btn_upgrade:Button;
      
      public var btn_upgrade_ten:Button;
      
      public var title:Label;
      
      public var txt_getExp:Label;
      
      public var txt_getTenExp:Label;
      
      public var btn_utnLvUp:Button;
      
      public function HeroTrainingRoomMC()
      {
         var _loc1_:UISkin = null;
         var _loc2_:Label = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(336,310);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("trainHero.31"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 15;
         this.title.y = 3;
         this.title.width = 306;
         addChild(this.title);
         _loc2_ = new Label(Globalization.getString("trainHero.32"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 28;
         _loc2_.y = 284;
         addChild(_loc2_);
         this.txt_posNum = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_posNum.x = 100;
         this.txt_posNum.y = 284;
         addChild(this.txt_posNum);
         this.heroPosList = new UIBox();
         this.heroPosList.x = 12;
         this.heroPosList.y = 28;
         addChild(this.heroPosList);
         this.pageBtn = new PageNavigator();
         this.pageBtn.x = 198;
         this.pageBtn.y = 280;
         addChild(this.pageBtn);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.y = 314;
         _loc1_.setSize(336,114);
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("trainHero.33"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         _loc2_.autoSize = "center";
         _loc2_.x = 15;
         _loc2_.y = 317;
         _loc2_.width = 306;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 120;
         _loc1_.x = 21;
         _loc1_.y = 346;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("trainHero.34"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 25;
         _loc2_.y = 346;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 120;
         _loc1_.x = 21;
         _loc1_.y = 372;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("trainHero.35"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 25;
         _loc2_.y = 372;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 120;
         _loc1_.x = 152;
         _loc1_.y = 346;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("trainHero.36"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 155;
         _loc2_.y = 346;
         addChild(_loc2_);
         _loc1_ = UIManager.getUISkin("level_bg");
         _loc1_.width = 120;
         _loc1_.x = 21;
         _loc1_.y = 398;
         addChild(_loc1_);
         _loc2_ = new Label(Globalization.getString("trainHero.76"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 22;
         _loc2_.y = 398;
         addChild(_loc2_);
         this.txt_costFood = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_costFood.autoSize = "center";
         this.txt_costFood.x = 82;
         this.txt_costFood.y = 347;
         this.txt_costFood.width = 56;
         addChild(this.txt_costFood);
         this.txt_getExp = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_getExp.autoSize = "center";
         this.txt_getExp.x = 82;
         this.txt_getExp.y = 372;
         this.txt_getExp.width = 56;
         addChild(this.txt_getExp);
         this.txt_getTenExp = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_getTenExp.autoSize = "center";
         this.txt_getTenExp.x = 82;
         this.txt_getTenExp.y = 398;
         this.txt_getTenExp.width = 56;
         addChild(this.txt_getTenExp);
         this.txt_costTime = new Label("",TextFormatLib.format_verdana_0xff0000_12px,[FilterLib.glow_0x272727]);
         this.txt_costTime.autoSize = "center";
         this.txt_costTime.x = 214;
         this.txt_costTime.y = 347;
         this.txt_costTime.width = 56;
         addChild(this.txt_costTime);
         this.txt_costGold = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_costGold.autoSize = "right";
         this.txt_costGold.x = 154;
         this.txt_costGold.y = 398;
         this.txt_costGold.width = 170;
         addChild(this.txt_costGold);
         this.btn_upgrade = new Button(Globalization.getString("trainHero.33"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_upgrade.x = 152;
         this.btn_upgrade.y = 372;
         this.btn_upgrade.setTextOffset(0,-1);
         addChild(this.btn_upgrade);
         this.btn_upgrade_ten = new Button(Globalization.getString("trainHero.75"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_upgrade_ten.x = 152;
         this.btn_upgrade_ten.y = 398;
         this.btn_upgrade_ten.setTextOffset(0,-1);
         this.btn_upgrade_ten.setToolTip(Globalization.getString("trainHero.77"));
         addChild(this.btn_upgrade_ten);
         this.btn_cd = new Button("",null,15,UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.setTextOffset(0,-2);
         this.btn_cd.x = 271;
         this.btn_cd.y = 349;
         addChild(this.btn_cd);
         this.btn_goldUpgrade = new Button(Globalization.getString("trainHero.37"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_goldUpgrade.x = 244;
         this.btn_goldUpgrade.y = 372;
         this.btn_goldUpgrade.setTextOffset(0,-1);
         addChild(this.btn_goldUpgrade);
         this.btn_utnLvUp = new Button(Globalization.getString("Gl.15"),TextFormatLib.format_0xFFB932_12px,44,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_utnLvUp.x = 286;
         this.btn_utnLvUp.y = 345;
         this.btn_utnLvUp.setTextOffset(0,-1);
         addChild(this.btn_utnLvUp);
      }
   }
}

