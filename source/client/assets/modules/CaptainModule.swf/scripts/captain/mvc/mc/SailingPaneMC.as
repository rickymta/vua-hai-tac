package captain.mvc.mc
{
   import captain.mvc.view.AnswerMC;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.world.view.com.PortShip;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class SailingPaneMC extends Sprite
   {
      
      public var btn_sailing:Button;
      
      public var btn_goldSailing:Button;
      
      public var btn_cd:Button;
      
      public var txt_sailNum:Label;
      
      public var txt_costGold:Label;
      
      public var txt_returnTime:Label;
      
      public var txt_boat_name:Label;
      
      public var ship:PortShip;
      
      public var title_crewInfo:Label;
      
      public var title_sailing:Label;
      
      public var bg:Label;
      
      public var txt_getBelly:Label;
      
      public var title_adventure:Label;
      
      public var adventure_name:Label;
      
      public var title_adventureCont:Label;
      
      public var adventure_Info:Label;
      
      public var openPrize_bj:Label;
      
      public var mc_anwser1:AnswerMC;
      
      public var mc_anwser2:AnswerMC;
      
      public var mc_anwser3:AnswerMC;
      
      public var mc_anwser4:AnswerMC;
      
      public var txt_notice:Label;
      
      public var btn_page:PageNavigator;
      
      public var question_bg:Sprite;
      
      public function SailingPaneMC()
      {
         var _loc1_:UISkin = null;
         var _loc2_:Label = null;
         super();
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(540,190);
         _loc1_.x = 10;
         _loc1_.y = 0;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(186,23);
         _loc1_.x = 164;
         _loc1_.y = 48;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(186,23);
         _loc1_.x = 164;
         _loc1_.y = 88;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg");
         _loc1_.setSize(186,23);
         _loc1_.x = 164;
         _loc1_.y = 128;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(548,214);
         _loc1_.x = 11;
         _loc1_.y = 196;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("formation_bg");
         _loc1_.setSize(155,155);
         _loc1_.x = 22;
         _loc1_.y = 28;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("boat_head_bg");
         _loc1_.setSize(151,151);
         _loc1_.x = 24;
         _loc1_.y = 30;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("text_bg2");
         _loc1_.width = 155;
         _loc1_.x = 22;
         _loc1_.y = 28;
         addChild(_loc1_);
         this.txt_boat_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_boat_name.autoSize = "center";
         this.txt_boat_name.x = 22;
         this.txt_boat_name.y = 28;
         this.txt_boat_name.width = 155;
         addChild(this.txt_boat_name);
         this.btn_sailing = new Button("",TextFormatLib.format_0xFFB932_12px,114,UIManager.getMultiUISkin("btn_sail"));
         this.btn_sailing.x = 410;
         this.btn_sailing.y = 40;
         addChild(this.btn_sailing);
         this.btn_goldSailing = new Button("",TextFormatLib.format_0xFFB932_12px,114,UIManager.getMultiUISkin("btn_goldSail"));
         this.btn_goldSailing.x = 410;
         this.btn_goldSailing.y = 110;
         addChild(this.btn_goldSailing);
         this.txt_costGold = new Label("",TextFormatLib.format_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.txt_costGold.autoSize = "center";
         this.txt_costGold.x = 410;
         this.txt_costGold.y = 164;
         this.txt_costGold.width = 116;
         addChild(this.txt_costGold);
         _loc2_ = new Label(Globalization.getString("sail.19"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 178;
         _loc2_.y = 52;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.20"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 178;
         _loc2_.y = 92;
         addChild(_loc2_);
         _loc2_ = new Label(Globalization.getString("sail.21"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc2_.x = 178;
         _loc2_.y = 132;
         addChild(_loc2_);
         this.txt_notice = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.x = 200;
         this.txt_notice.y = 162;
         addChild(this.txt_notice);
         this.txt_getBelly = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_getBelly.x = 266;
         this.txt_getBelly.y = 52;
         addChild(this.txt_getBelly);
         this.txt_sailNum = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.txt_sailNum.x = 266;
         this.txt_sailNum.y = 92;
         addChild(this.txt_sailNum);
         this.txt_returnTime = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.txt_returnTime.x = 266;
         this.txt_returnTime.y = 132;
         addChild(this.txt_returnTime);
         this.title_sailing = new Label(Globalization.getString("sail.26"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title_sailing.autoSize = "center";
         this.title_sailing.x = 30;
         this.title_sailing.y = 2;
         this.title_sailing.width = 510;
         addChild(this.title_sailing);
         this.ship = new PortShip();
         this.ship.x = 104;
         this.ship.y = 155;
         addChild(this.ship);
         this.btn_cd = new Button("",TextFormatLib.format_0xFFB932_12px,15,UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.x = 345;
         this.btn_cd.y = 133;
         addChild(this.btn_cd);
         _loc1_ = UIManager.getUISkin("pane_bg_1");
         _loc1_.height = 170;
         _loc1_.x = 15;
         _loc1_.y = 232;
         addChild(_loc1_);
         this.title_adventure = new Label(Globalization.getString("sail.27"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title_adventure.autoSize = "center";
         this.title_adventure.x = 26;
         this.title_adventure.y = 198;
         this.title_adventure.width = 520;
         addChild(this.title_adventure);
         this.adventure_name = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.adventure_name.autoSize = "center";
         this.adventure_name.x = 30;
         this.adventure_name.y = 232;
         this.adventure_name.width = 140;
         addChild(this.adventure_name);
         this.openPrize_bj = new Label(Globalization.getString("sail.28"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.openPrize_bj.x = 390;
         this.openPrize_bj.y = 230;
         addChild(this.openPrize_bj);
         this.question_bg = new Sprite();
         this.question_bg.x = 30;
         this.question_bg.y = 270;
         addChild(this.question_bg);
         this.adventure_Info = new Label("",TextFormatLib.format_0xFFF5CE_12px,[FilterLib.glow_0x272727]);
         this.adventure_Info.wordWrap = true;
         this.adventure_Info.multiline = true;
         this.adventure_Info.width = 516;
         this.question_bg.addChild(this.adventure_Info);
         this.mc_anwser1 = new AnswerMC();
         this.mc_anwser1.y = 48;
         this.question_bg.addChild(this.mc_anwser1);
         this.mc_anwser2 = new AnswerMC();
         this.mc_anwser2.y = 75;
         this.question_bg.addChild(this.mc_anwser2);
         this.mc_anwser3 = new AnswerMC();
         this.mc_anwser3.x = 260;
         this.mc_anwser3.y = 48;
         this.question_bg.addChild(this.mc_anwser3);
         this.mc_anwser4 = new AnswerMC();
         this.mc_anwser4.x = 260;
         this.mc_anwser4.y = 75;
         this.question_bg.addChild(this.mc_anwser4);
         this.btn_page = new PageNavigator();
         this.btn_page.x = 215;
         this.btn_page.y = 100;
         this.question_bg.addChild(this.btn_page);
         var _loc3_:Label = new Label(Globalization.getString("sail.70"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 360;
         _loc3_.y = 100;
         this.question_bg.addChild(_loc3_);
      }
   }
}

