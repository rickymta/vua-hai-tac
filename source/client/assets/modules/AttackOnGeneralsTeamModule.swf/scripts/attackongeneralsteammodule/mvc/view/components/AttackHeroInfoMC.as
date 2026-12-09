package attackongeneralsteammodule.mvc.view.components
{
   import game.manager.UIManager;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class AttackHeroInfoMC extends UISprite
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
      
      public var angerskill_label:Label;
      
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
      
      public var starLv:Label;
      
      public var strengthen_add_txt:Label;
      
      public var agile_add_txt:Label;
      
      public var intelligence_add_txt:Label;
      
      public var generalskill_mc:ToolTipArea;
      
      public var angerskill_mc:ToolTipArea;
      
      public function AttackHeroInfoMC()
      {
         var _loc1_:UISkin = null;
         super();
         _loc1_ = UIManager.getUISkin("nature_bg");
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("bottomModel");
         _loc1_.y = 62;
         _loc1_.x = 115;
         addChild(_loc1_);
         this.title1_txt = new Label(Globalization.getString("trainHero.6"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title1_txt.x = 167;
         this.title1_txt.y = 64;
         addChild(this.title1_txt);
         this.strengthen_label = new Label(Globalization.getString("trainHero.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_label.x = 200;
         this.strengthen_label.y = 86;
         addChild(this.strengthen_label);
         this.agile_label = new Label(Globalization.getString("trainHero.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_label.x = 325;
         this.agile_label.y = 86;
         addChild(this.agile_label);
         this.intelligence_label = new Label(Globalization.getString("trainHero.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_label.x = 450;
         this.intelligence_label.y = 86;
         addChild(this.intelligence_label);
         this.strengthen_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strengthen_txt.x = 238;
         this.strengthen_txt.y = 86;
         addChild(this.strengthen_txt);
         this.strengthen_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.strengthen_add_txt.x = 263;
         this.strengthen_add_txt.y = 86;
         addChild(this.strengthen_add_txt);
         this.agile_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agile_txt.x = 363;
         this.agile_txt.y = 86;
         addChild(this.agile_txt);
         this.agile_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.agile_add_txt.x = 388;
         this.agile_add_txt.y = 86;
         addChild(this.agile_add_txt);
         this.intelligence_txt = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelligence_txt.x = 488;
         this.intelligence_txt.y = 86;
         addChild(this.intelligence_txt);
         this.intelligence_add_txt = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.intelligence_add_txt.x = 513;
         this.intelligence_add_txt.y = 86;
         addChild(this.intelligence_add_txt);
         _loc1_ = UIManager.getUISkin("bottomModel");
         _loc1_.y = 12;
         _loc1_.x = 115;
         addChild(_loc1_);
         this.title2_txt = new Label(Globalization.getString("trainHero.10"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title2_txt.x = 167;
         this.title2_txt.y = 14;
         addChild(this.title2_txt);
         this.phyattack_label = new Label(Globalization.getString("trainHero.11"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyattack_label.x = 200;
         this.phyattack_label.y = 38;
         addChild(this.phyattack_label);
         this.killattack_label = new Label(Globalization.getString("trainHero.12"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killattack_label.x = 342;
         this.killattack_label.y = 38;
         addChild(this.killattack_label);
         this.magicattack_label = new Label(Globalization.getString("trainHero.13"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicattack_label.x = 484;
         this.magicattack_label.y = 38;
         addChild(this.magicattack_label);
         this.phyattack_mc = new UISprite();
         this.phyattack_mc.x = 236;
         this.phyattack_mc.y = 41;
         addChild(this.phyattack_mc);
         this.killattack_mc = new UISprite();
         this.killattack_mc.x = 378;
         this.killattack_mc.y = 41;
         addChild(this.killattack_mc);
         this.magicattack_mc = new UISprite();
         this.magicattack_mc.x = 520;
         this.magicattack_mc.y = 41;
         addChild(this.magicattack_mc);
         this.phydefend_label = new Label(Globalization.getString("trainHero.14"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phydefend_label.x = 278;
         this.phydefend_label.y = 38;
         addChild(this.phydefend_label);
         this.killdefend_label = new Label(Globalization.getString("trainHero.15"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killdefend_label.x = 420;
         this.killdefend_label.y = 38;
         addChild(this.killdefend_label);
         this.magicdefend_label = new Label(Globalization.getString("trainHero.16"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicdefend_label.x = 562;
         this.magicdefend_label.y = 38;
         addChild(this.magicdefend_label);
         this.phydefend_mc = new UISprite();
         this.phydefend_mc.x = 310;
         this.phydefend_mc.y = 41;
         addChild(this.phydefend_mc);
         this.killdefend_mc = new UISprite();
         this.killdefend_mc.x = 452;
         this.killdefend_mc.y = 41;
         addChild(this.killdefend_mc);
         this.magicdefend_mc = new UISprite();
         this.magicdefend_mc.x = 592;
         this.magicdefend_mc.y = 41;
         addChild(this.magicdefend_mc);
         _loc1_ = UIManager.getUISkin("bottomModel");
         _loc1_.y = 111;
         _loc1_.x = 115;
         addChild(_loc1_);
         this.title3_txt = new Label(Globalization.getString("trainHero.17"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title3_txt.x = 167;
         this.title3_txt.y = 113;
         addChild(this.title3_txt);
         this.generalskill_label = new Label(Globalization.getString("trainHero.18"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generalskill_label.x = 200;
         this.generalskill_label.y = 135;
         addChild(this.generalskill_label);
         this.angerskill_label = new Label(Globalization.getString("trainHero.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.angerskill_label.x = 325;
         this.angerskill_label.y = 135;
         addChild(this.angerskill_label);
         this.generalskill_mc = new ToolTipArea(80,20);
         this.generalskill_mc.x = 260;
         this.generalskill_mc.y = 135;
         addChild(this.generalskill_mc);
         this.generalskill_txt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.generalskill_mc.addChild(this.generalskill_txt);
         this.angerskill_mc = new ToolTipArea(80,20);
         this.angerskill_mc.x = 385;
         this.angerskill_mc.y = 135;
         addChild(this.angerskill_mc);
         this.angerskill_txt = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.angerskill_mc.addChild(this.angerskill_txt);
      }
   }
}

