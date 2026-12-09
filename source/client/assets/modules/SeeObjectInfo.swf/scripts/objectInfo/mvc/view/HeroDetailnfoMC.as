package objectInfo.mvc.view
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class HeroDetailnfoMC extends Sprite
   {
      
      public var txt_name:Label;
      
      public var txt_level:Label;
      
      public var txt_rebirth:Label;
      
      public var phyattack_mc:UISprite;
      
      public var phydefend_mc:UISprite;
      
      public var killattack_mc:UISprite;
      
      public var killdefend_mc:UISprite;
      
      public var magicattack_mc:UISprite;
      
      public var magicdefend_mc:UISprite;
      
      public var generalskill_mc:ToolTipArea;
      
      public var angerskill_mc:ToolTipArea;
      
      public var txt_skill1:Label;
      
      public var txt_skill2:Label;
      
      public var txt_stren:Label;
      
      public var txt_agile:Label;
      
      public var txt_intel:Label;
      
      public var strengthen_add_txt:Label;
      
      public var agile_add_txt:Label;
      
      public var intelligence_add_txt:Label;
      
      public var label_rebirth:Label;
      
      public function HeroDetailnfoMC()
      {
         super();
         this.createBg(156,22,3,4);
         this.createBg(156,22,3,28);
         this.createBg(156,22,3,52);
         this.createBg(156,54,3,107);
         this.createBg(156,56,3,183);
         this.createBg(156,38,3,260);
         this.createLabel(Globalization.getString("seeObj.13"),7,6,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_name = this.createLabel("",20,6,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",112);
         this.createLabel(Globalization.getString("seeObj.14"),7,30,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_level = this.createLabel("",20,30,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",112);
         this.label_rebirth = this.createLabel(Globalization.getString("seeObj.15"),7,54,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_rebirth = this.createLabel("",20,54,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],"center",112);
         var _loc1_:UISkin = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 60;
         _loc1_.y = 82;
         addChild(_loc1_);
         this.createLabel(Globalization.getString("trainHero.6"),12,85,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.getString("trainHero.7") + "：",7,108,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.getString("trainHero.8") + "：",7,124,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.getString("trainHero.9") + "：",7,140,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_stren = this.createLabel("",42,108,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_agile = this.createLabel("",42,124,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.txt_intel = this.createLabel("",42,140,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.strengthen_add_txt = this.createLabel("",68,108,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.agile_add_txt = this.createLabel("",68,124,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.intelligence_add_txt = this.createLabel("",68,140,TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 60;
         _loc1_.y = 159;
         addChild(_loc1_);
         this.createLabel(Globalization.tianfu,12,162,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.wugong + "：",7,184,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phyattack_mc = new UISprite();
         this.phyattack_mc.x = 41;
         this.phyattack_mc.y = 186;
         addChild(this.phyattack_mc);
         this.createLabel(Globalization.wufang + "：",92,184,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.phydefend_mc = new UISprite();
         this.phydefend_mc.x = 128;
         this.phydefend_mc.y = 186;
         addChild(this.phydefend_mc);
         this.createLabel(Globalization.bisha + "：",7,200,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killattack_mc = new UISprite();
         this.killattack_mc.x = 41;
         this.killattack_mc.y = 202;
         addChild(this.killattack_mc);
         this.createLabel(Globalization.bifang + "：",92,200,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.killdefend_mc = new UISprite();
         this.killdefend_mc.x = 128;
         this.killdefend_mc.y = 202;
         addChild(this.killdefend_mc);
         this.createLabel(Globalization.mogong + "：",7,218,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicattack_mc = new UISprite();
         this.magicattack_mc.x = 41;
         this.magicattack_mc.y = 220;
         addChild(this.magicattack_mc);
         this.createLabel(Globalization.mofang + "：",92,218,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.magicdefend_mc = new UISprite();
         this.magicdefend_mc.x = 128;
         this.magicdefend_mc.y = 220;
         addChild(this.magicdefend_mc);
         _loc1_ = UIManager.getUISkin("title_bg_2");
         _loc1_.width = 60;
         _loc1_.y = 235;
         addChild(_loc1_);
         this.createLabel(Globalization.jineng,12,238,TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.getString("trainHero.18") + "：",7,262,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.createLabel(Globalization.getString("trainHero.19") + "：",7,278,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.generalskill_mc = new ToolTipArea(80,20);
         this.generalskill_mc.x = 68;
         this.generalskill_mc.y = 262;
         addChild(this.generalskill_mc);
         this.txt_skill1 = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.generalskill_mc.addChild(this.txt_skill1);
         this.angerskill_mc = new ToolTipArea(80,20);
         this.angerskill_mc.x = 68;
         this.angerskill_mc.y = 278;
         addChild(this.angerskill_mc);
         this.txt_skill2 = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.angerskill_mc.addChild(this.txt_skill2);
      }
      
      private function createLabel(param1:String, param2:int, param3:int, param4:TextFormat, param5:Array, param6:String = "", param7:int = 0) : Label
      {
         var _loc8_:Label = new Label(param1,param4,param5);
         param6 != "" && (_loc8_.autoSize = "center");
         _loc8_.x = param2;
         _loc8_.y = param3;
         param7 && (_loc8_.width = param7);
         addChild(_loc8_);
         return _loc8_;
      }
      
      private function createBg(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:UISkin = UIManager.getUISkin("text_bg");
         _loc5_.setSize(param1,param2);
         _loc5_.x = param3;
         _loc5_.y = param4;
         addChild(_loc5_);
      }
   }
}

