package partner.mvc.mc
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HeroInfoMC extends Sprite
   {
      
      public var angerskill_txt:Label;
      
      public var magicattack_mc:UISprite;
      
      public var intelligence_label:Label;
      
      public var strengthen_label:Label;
      
      public var killattack_mc:UISprite;
      
      public var intelligence_txt:Label;
      
      public var title2_txt:Label;
      
      public var generalskill_label:Label;
      
      public var title3_txt:Label;
      
      public var killdefend_mc:UISprite;
      
      public var phydefend_mc:UISprite;
      
      public var killdefend_label:Label;
      
      public var name_txt:Label;
      
      public var phyattack_label:Label;
      
      public var title1_txt:Label;
      
      public var magicattack_label:Label;
      
      public var agile_txt:Label;
      
      public var headPos:Icon;
      
      public var angerskill_label:Label;
      
      public var title:Label;
      
      public var magicdefend_mc:UISprite;
      
      public var killattack_label:Label;
      
      public var lavel_txt:Label;
      
      public var generalskill_txt:Label;
      
      public var phydefend_label:Label;
      
      public var agile_label:Label;
      
      public var btn_rebirth:Button;
      
      public var magicdefend_label:Label;
      
      public var phyattack_mc:UISprite;
      
      public var strengthen_txt:Label;
      
      public var txt_rebirth:Label;
      
      public var starLv:Label;
      
      public var intelligence_add_txt:Label;
      
      public var strengthen_add_txt:Label;
      
      public var agile_add_txt:Label;
      
      public var generalskill_mc:ToolTipArea;
      
      public var angerskill_mc:ToolTipArea;
      
      public var label_rebirth:Label;
      
      public function HeroInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(178,428);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("trainHero.5"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = "center";
         this.title.x = 15;
         this.title.y = 3;
         this.title.width = 146;
         addChild(this.title);
         this.name_txt = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.name_txt.x = 60;
         this.name_txt.y = 30;
         addChild(this.name_txt);
         this.lavel_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.lavel_txt.x = 14;
         this.lavel_txt.y = 30;
         addChild(this.lavel_txt);
         this.starLv = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.starLv.x = 75;
         this.starLv.y = 128;
         addChild(this.starLv);
         _loc1_ = UIManager.getUISkin("star");
         _loc1_.y = 126;
         _loc1_.x = 90;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(170,64);
         _loc1_.y = 155;
         _loc1_.x = 4;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.y = 130;
         _loc1_.x = 4;
         addChild(_loc1_);
         this.title1_txt = new Label(Globalization.getString("trainHero.6"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title1_txt.x = 14;
         this.title1_txt.y = 133;
         addChild(this.title1_txt);
         this.strengthen_label = new Label(Globalization.getString("trainHero.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_label.x = 8;
         this.strengthen_label.y = 158;
         addChild(this.strengthen_label);
         this.agile_label = new Label(Globalization.getString("trainHero.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_label.x = 8;
         this.agile_label.y = 178;
         addChild(this.agile_label);
         this.intelligence_label = new Label(Globalization.getString("trainHero.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_label.x = 8;
         this.intelligence_label.y = 198;
         addChild(this.intelligence_label);
         this.strengthen_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_txt.x = 60;
         this.strengthen_txt.y = 158;
         addChild(this.strengthen_txt);
         this.strengthen_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.strengthen_add_txt.x = 85;
         this.strengthen_add_txt.y = 158;
         addChild(this.strengthen_add_txt);
         this.agile_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_txt.x = 60;
         this.agile_txt.y = 178;
         addChild(this.agile_txt);
         this.agile_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.agile_add_txt.x = 85;
         this.agile_add_txt.y = 178;
         addChild(this.agile_add_txt);
         this.intelligence_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_txt.x = 60;
         this.intelligence_txt.y = 198;
         addChild(this.intelligence_txt);
         this.intelligence_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.intelligence_add_txt.x = 85;
         this.intelligence_add_txt.y = 198;
         addChild(this.intelligence_add_txt);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(170,62);
         _loc1_.y = 242;
         _loc1_.x = 4;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.y = 217;
         _loc1_.x = 4;
         addChild(_loc1_);
         this.title2_txt = new Label(Globalization.getString("trainHero.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title2_txt.x = 14;
         this.title2_txt.y = 220;
         addChild(this.title2_txt);
         this.phyattack_label = new Label(Globalization.getString("trainHero.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyattack_label.x = 8;
         this.phyattack_label.y = 243;
         addChild(this.phyattack_label);
         this.killattack_label = new Label(Globalization.getString("trainHero.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killattack_label.x = 8;
         this.killattack_label.y = 263;
         addChild(this.killattack_label);
         this.magicattack_label = new Label(Globalization.getString("trainHero.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicattack_label.x = 8;
         this.magicattack_label.y = 283;
         addChild(this.magicattack_label);
         this.phyattack_mc = new UISprite();
         this.phyattack_mc.x = 50;
         this.phyattack_mc.y = 245;
         addChild(this.phyattack_mc);
         this.killattack_mc = new UISprite();
         this.killattack_mc.x = 50;
         this.killattack_mc.y = 265;
         addChild(this.killattack_mc);
         this.magicattack_mc = new UISprite();
         this.magicattack_mc.x = 50;
         this.magicattack_mc.y = 285;
         addChild(this.magicattack_mc);
         this.phydefend_label = new Label(Globalization.getString("trainHero.14"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phydefend_label.x = 86;
         this.phydefend_label.y = 243;
         addChild(this.phydefend_label);
         this.killdefend_label = new Label(Globalization.getString("trainHero.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killdefend_label.x = 86;
         this.killdefend_label.y = 263;
         addChild(this.killdefend_label);
         this.magicdefend_label = new Label(Globalization.getString("trainHero.16"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicdefend_label.x = 86;
         this.magicdefend_label.y = 283;
         addChild(this.magicdefend_label);
         this.phydefend_mc = new UISprite();
         this.phydefend_mc.x = 134;
         this.phydefend_mc.y = 245;
         addChild(this.phydefend_mc);
         this.killdefend_mc = new UISprite();
         this.killdefend_mc.x = 134;
         this.killdefend_mc.y = 265;
         addChild(this.killdefend_mc);
         this.magicdefend_mc = new UISprite();
         this.magicdefend_mc.x = 134;
         this.magicdefend_mc.y = 285;
         addChild(this.magicdefend_mc);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(170,27);
         _loc1_.y = 368;
         _loc1_.x = 4;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(170,43);
         _loc1_.y = 327;
         _loc1_.x = 4;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.y = 302;
         _loc1_.x = 4;
         addChild(_loc1_);
         this.title3_txt = new Label(Globalization.getString("trainHero.17"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title3_txt.x = 14;
         this.title3_txt.y = 305;
         addChild(this.title3_txt);
         this.generalskill_label = new Label(Globalization.getString("trainHero.18"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generalskill_label.x = 8;
         this.generalskill_label.y = 330;
         addChild(this.generalskill_label);
         this.angerskill_label = new Label(Globalization.getString("trainHero.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.angerskill_label.x = 8;
         this.angerskill_label.y = 350;
         addChild(this.angerskill_label);
         this.generalskill_mc = new ToolTipArea(80,20);
         this.generalskill_mc.x = 80;
         this.generalskill_mc.y = 330;
         addChild(this.generalskill_mc);
         this.generalskill_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.generalskill_mc.addChild(this.generalskill_txt);
         this.angerskill_mc = new ToolTipArea(80,20);
         this.angerskill_mc.x = 80;
         this.angerskill_mc.y = 350;
         addChild(this.angerskill_mc);
         this.angerskill_txt = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.angerskill_mc.addChild(this.angerskill_txt);
         _loc1_ = UIManager.getUISkin("icon_bg");
         _loc1_.x = 52;
         _loc1_.y = 53;
         addChild(_loc1_);
         this.headPos = new Icon();
         this.headPos.x = 52;
         this.headPos.y = 53;
         addChild(this.headPos);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 64;
         _loc1_.y = 368;
         _loc1_.x = 4;
         addChild(_loc1_);
         this.label_rebirth = new Label(Globalization.getString("trainHero.20"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.label_rebirth.x = 5;
         this.label_rebirth.y = 372;
         addChild(this.label_rebirth);
         this.txt_rebirth = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.txt_rebirth.x = 88;
         this.txt_rebirth.y = 374;
         addChild(this.txt_rebirth);
         this.btn_rebirth = new Button(Globalization.getString("trainHero.21"),TextFormatLib.format_0xFFB932_12px,50,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_rebirth.setTextOffset(0,-2);
         this.btn_rebirth.x = 64;
         this.btn_rebirth.y = 398;
         addChild(this.btn_rebirth);
      }
   }
}

