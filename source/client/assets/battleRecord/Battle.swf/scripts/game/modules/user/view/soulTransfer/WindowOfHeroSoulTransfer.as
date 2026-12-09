package game.modules.user.view.soulTransfer
{
   import flash.display.Bitmap;
   import game.manager.UIManager;
   import game.modules.user.HeroSoulTansferStringConst;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.equipList.HeroStandAnimationWithToolTip;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.TipAbleLabel;
   import game.modules.user.view.ToolTipArea;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   
   public class WindowOfHeroSoulTransfer extends PopUpWindow
   {
      
      public static const NAME:String = "WindowOfHeroSoulTransfer";
      
      public static const w:uint = 760;
      
      public static const h:uint = 450;
      
      public var mainBack:UISkin;
      
      public var line_uiskin_11:UISkin;
      
      public var line_uiskin_12:UISkin;
      
      public var line_uiskin_21:UISkin;
      
      public var line_uiskin_22:UISkin;
      
      public var line_uiskin_31:UISkin;
      
      public var line_uiskin_32:UISkin;
      
      public var line_uiskin_01:UISkin;
      
      public var line_uiskin_02:UISkin;
      
      public var preStand:HeroStandAnimationWithToolTip;
      
      public var afterStand:HeroStandAnimationWithToolTip;
      
      public var line11:Label;
      
      public var line12:Label;
      
      public var line13:Label;
      
      public var line14:Label;
      
      public var line21:Label;
      
      public var line22:Label;
      
      public var line23:Label;
      
      public var line24:Label;
      
      public var line31:Label;
      
      public var line32:Label;
      
      public var line33:Label;
      
      public var line34:Label;
      
      public var line41:Label;
      
      public var line42:TipAbleLabel;
      
      public var line43:Label;
      
      public var line44:TipAbleLabel;
      
      public var line45:Label;
      
      public var line46:TipAbleLabel;
      
      public var line47:Label;
      
      public var line48:TipAbleLabel;
      
      public var line51:Label;
      
      public var line52:TipAbleLabel;
      
      public var line53:Label;
      
      public var line54:TipAbleLabel;
      
      public var line55:Label;
      
      public var line56:TipAbleLabel;
      
      public var line57:Label;
      
      public var line58:TipAbleLabel;
      
      public var line61:Label;
      
      public var line62:TipAbleLabel;
      
      public var line63:Label;
      
      public var line64:TipAbleLabel;
      
      public var line65:Label;
      
      public var line66:TipAbleLabel;
      
      public var line67:Label;
      
      public var line68:TipAbleLabel;
      
      public var needSoul:Label;
      
      public var needpreciouse:Label;
      
      public var ok:Button;
      
      public var haogandu:UISkin;
      
      public var soulIcon:Bitmap;
      
      public var line7_back11:UISkin;
      
      public var line7_back12:UISkin;
      
      public var line7_back21:UISkin;
      
      public var line7_back22:UISkin;
      
      private var line_uiskin_42:UISkin;
      
      private var line_uiskin_41:UISkin;
      
      public var line7_needRebirth:Label;
      
      public var line7_needSoul:Label;
      
      public var line7_soulIcon:Bitmap;
      
      public var line7_costBely:Label;
      
      public var line7_costYueLi:Label;
      
      public var line7_needRebirthName:Label;
      
      public var line7_costBelyName:Label;
      
      public var line7_costSoulName:Label;
      
      public var line7_costYueLiName:Label;
      
      public var preTransferName:Label;
      
      public var afterTransferName:Label;
      
      public var uiskin_arrow1:UISkin;
      
      public var uiskin_arrow2:UISkin;
      
      private var uiskin_arrow3:UISkin;
      
      public var propertyBlockName11:HeroSoulTransferUIBlock;
      
      public var propertyBlockName12:HeroSoulTransferUIBlock;
      
      public var propertyBlockName21:HeroSoulTransferUIBlock;
      
      public var propertyBlockName22:HeroSoulTransferUIBlock;
      
      public var propertyBlockName31:HeroSoulTransferUIBlock;
      
      public var propertyBlockName32:HeroSoulTransferUIBlock;
      
      public var preNormalSkillName:Label;
      
      public var preNormalSkillNameValue:Label;
      
      public var afterNormalSkillName:Label;
      
      public var afterNormalSkillNameValue:Label;
      
      public var preKillSkillName:Label;
      
      public var preKillSkillNameValue:Label;
      
      public var afterKillSkillName:Label;
      
      public var afterKillSkillNameValue:Label;
      
      public var preSimpleSkillTipArea:ToolTipArea;
      
      public var preKillSkillTipArea:ToolTipArea;
      
      public var afterSimpleSkillTipArea:ToolTipArea;
      
      public var afterKillSkillTipArea:ToolTipArea;
      
      public var soulTipArea:ToolTipArea;
      
      public var priciouseTipArea:ToolTipArea;
      
      public function WindowOfHeroSoulTransfer()
      {
         super();
         this.isLive = false;
         this.setSize(w,h);
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.mainBack = UIManager.getUISkin("hero_soul_transfer_line_main_big_back");
         this.mainBack.x = 5;
         this.mainBack.y = -5;
         this.pane.addChild(this.mainBack);
         this.line_uiskin_11 = UIManager.getUISkin("descBorder");
         this.line_uiskin_11.x = 204;
         this.line_uiskin_11.y = 59;
         this.line_uiskin_11.width = 140;
         this.line_uiskin_11.height = 62;
         this.pane.addChild(this.line_uiskin_11);
         this.line_uiskin_12 = UIManager.getUISkin("descBorder");
         this.line_uiskin_12.x = 403;
         this.line_uiskin_12.y = 59;
         this.line_uiskin_12.width = 140;
         this.line_uiskin_12.height = 62;
         this.pane.addChild(this.line_uiskin_12);
         this.line_uiskin_31 = UIManager.getUISkin("descBorder");
         this.line_uiskin_31.x = 206;
         this.line_uiskin_31.y = 140;
         this.line_uiskin_31.width = 140;
         this.line_uiskin_31.height = 62;
         this.pane.addChild(this.line_uiskin_31);
         this.line_uiskin_32 = UIManager.getUISkin("descBorder");
         this.line_uiskin_32.x = 405;
         this.line_uiskin_32.y = 140;
         this.line_uiskin_32.width = 140;
         this.line_uiskin_32.height = 62;
         this.pane.addChild(this.line_uiskin_32);
         this.line_uiskin_41 = UIManager.getUISkin("descBorder");
         this.line_uiskin_41.x = 206;
         this.line_uiskin_41.y = 224;
         this.line_uiskin_41.width = 140;
         this.line_uiskin_41.height = 42;
         this.pane.addChild(this.line_uiskin_41);
         this.line_uiskin_42 = UIManager.getUISkin("descBorder");
         this.line_uiskin_42.x = 405;
         this.line_uiskin_42.y = 224;
         this.line_uiskin_42.width = 140;
         this.line_uiskin_42.height = 42;
         this.pane.addChild(this.line_uiskin_42);
         this.propertyBlockName11 = new HeroSoulTransferUIBlock();
         this.propertyBlockName11.x = 231;
         this.propertyBlockName11.y = 35;
         this.pane.addChild(this.propertyBlockName11);
         this.propertyBlockName11.directionToLeft();
         this.propertyBlockName11.text = HeroSoulTansferStringConst.soulTransfer_40;
         this.propertyBlockName12 = new HeroSoulTransferUIBlock();
         this.propertyBlockName12.x = 478;
         this.propertyBlockName12.y = 35;
         this.pane.addChild(this.propertyBlockName12);
         this.propertyBlockName12.text = HeroSoulTansferStringConst.soulTransfer_40;
         this.propertyBlockName21 = new HeroSoulTransferUIBlock();
         this.propertyBlockName21.x = 231;
         this.propertyBlockName21.y = 118;
         this.pane.addChild(this.propertyBlockName21);
         this.propertyBlockName21.directionToLeft();
         this.propertyBlockName21.text = HeroSoulTansferStringConst.soulTransfer_41;
         this.propertyBlockName22 = new HeroSoulTransferUIBlock();
         this.propertyBlockName22.x = 478;
         this.propertyBlockName22.y = 118;
         this.pane.addChild(this.propertyBlockName22);
         this.propertyBlockName22.text = HeroSoulTansferStringConst.soulTransfer_41;
         this.propertyBlockName31 = new HeroSoulTransferUIBlock();
         this.propertyBlockName31.x = 231;
         this.propertyBlockName31.y = 200;
         this.pane.addChild(this.propertyBlockName31);
         this.propertyBlockName31.directionToLeft();
         this.propertyBlockName31.text = HeroSoulTansferStringConst.soulTransfer_42;
         this.propertyBlockName32 = new HeroSoulTransferUIBlock();
         this.propertyBlockName32.x = 478;
         this.propertyBlockName32.y = 200;
         this.pane.addChild(this.propertyBlockName32);
         this.propertyBlockName32.text = HeroSoulTansferStringConst.soulTransfer_42;
         this.line_uiskin_01 = UIManager.getUISkin("hero_soul_transfer_line_back");
         this.line_uiskin_01.x = 11;
         this.line_uiskin_01.y = 4;
         this.line_uiskin_01.width = 212;
         this.line_uiskin_01.height = 337;
         this.pane.addChild(this.line_uiskin_01);
         this.line_uiskin_02 = UIManager.getUISkin("hero_soul_transfer_line_back");
         this.line_uiskin_02.x = 528;
         this.line_uiskin_02.y = 4;
         this.line_uiskin_02.width = 212;
         this.line_uiskin_02.height = 337;
         this.pane.addChild(this.line_uiskin_02);
         this.preStand = new HeroStandAnimationWithToolTip();
         this.preStand.x = 55;
         this.preStand.y = 86;
         this.pane.addChild(this.preStand);
         this.afterStand = new HeroStandAnimationWithToolTip();
         this.afterStand.x = 582;
         this.afterStand.y = 86;
         this.pane.addChild(this.afterStand);
         this.preNormalSkillName = new Label(HeroSoulTansferStringConst.soulTransfer_6,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.preNormalSkillName.x = 212;
         this.preNormalSkillName.y = 226;
         this.pane.addChild(this.preNormalSkillName);
         this.preNormalSkillNameValue = new Label(" ",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.preNormalSkillNameValue.x = 272;
         this.preNormalSkillNameValue.y = 226;
         this.pane.addChild(this.preNormalSkillNameValue);
         this.preKillSkillName = new Label(HeroSoulTansferStringConst.soulTransfer_7,TextFormatLib.cyanBlue_12px,[FilterLib.glow_0x272727]);
         this.preKillSkillName.x = 212;
         this.preKillSkillName.y = 245;
         this.pane.addChild(this.preKillSkillName);
         this.preKillSkillNameValue = new Label(" ",TextFormatLib.cyanBlue_12px,[FilterLib.glow_0x272727]);
         this.preKillSkillNameValue.x = 272;
         this.preKillSkillNameValue.y = 245;
         this.pane.addChild(this.preKillSkillNameValue);
         this.afterNormalSkillName = new Label(HeroSoulTansferStringConst.soulTransfer_6,TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.afterNormalSkillName.x = 410;
         this.afterNormalSkillName.y = 227;
         this.pane.addChild(this.afterNormalSkillName);
         this.afterNormalSkillNameValue = new Label(" ",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727]);
         this.afterNormalSkillNameValue.x = 470;
         this.afterNormalSkillNameValue.y = 227;
         this.pane.addChild(this.afterNormalSkillNameValue);
         this.afterKillSkillName = new Label(HeroSoulTansferStringConst.soulTransfer_7,TextFormatLib.cyanBlue_12px,[FilterLib.glow_0x272727]);
         this.afterKillSkillName.x = 410;
         this.afterKillSkillName.y = 245;
         this.pane.addChild(this.afterKillSkillName);
         this.afterKillSkillNameValue = new Label(" ",TextFormatLib.cyanBlue_12px,[FilterLib.glow_0x272727]);
         this.afterKillSkillNameValue.x = 470;
         this.afterKillSkillNameValue.y = 245;
         this.pane.addChild(this.afterKillSkillNameValue);
         this.preSimpleSkillTipArea = new ToolTipArea(120,24);
         this.preSimpleSkillTipArea.x = 212;
         this.preSimpleSkillTipArea.y = 226;
         this.pane.addChild(this.preSimpleSkillTipArea);
         this.preKillSkillTipArea = new ToolTipArea(120,24);
         this.preKillSkillTipArea.x = 212;
         this.preKillSkillTipArea.y = 245;
         this.pane.addChild(this.preKillSkillTipArea);
         this.afterSimpleSkillTipArea = new ToolTipArea(120,24);
         this.afterSimpleSkillTipArea.x = 410;
         this.afterSimpleSkillTipArea.y = 227;
         this.pane.addChild(this.afterSimpleSkillTipArea);
         this.afterKillSkillTipArea = new ToolTipArea(120,24);
         this.afterKillSkillTipArea.x = 410;
         this.afterKillSkillTipArea.y = 245;
         this.pane.addChild(this.afterKillSkillTipArea);
         this.line11 = new Label(HeroSoulTansferStringConst.soulTransfer_36,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line11.x = 212;
         this.line11.y = 61;
         this.pane.addChild(this.line11);
         this.line12 = new Label("99 ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line12.x = 282;
         this.line12.y = 61;
         this.pane.addChild(this.line12);
         this.line13 = new Label(HeroSoulTansferStringConst.soulTransfer_36,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line13.x = 407;
         this.line13.y = 61;
         this.pane.addChild(this.line13);
         this.line14 = new Label("99",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line14.x = 478;
         this.line14.y = 61;
         this.pane.addChild(this.line14);
         this.line21 = new Label(HeroSoulTansferStringConst.soulTransfer_8,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line21.x = 212;
         this.line21.y = 81;
         this.pane.addChild(this.line21);
         this.line22 = new Label("99() ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line22.x = 282;
         this.line22.y = 81;
         this.pane.addChild(this.line22);
         this.line23 = new Label(HeroSoulTansferStringConst.soulTransfer_8,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line23.x = 407;
         this.line23.y = 81;
         this.pane.addChild(this.line23);
         this.line24 = new Label("99( ) ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line24.x = 478;
         this.line24.y = 81;
         this.pane.addChild(this.line24);
         this.line31 = new Label(HeroSoulTansferStringConst.soulTransfer_9,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line31.x = 212;
         this.line31.y = 100;
         this.pane.addChild(this.line31);
         this.line32 = new Label("99(  ) ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line32.x = 282;
         this.line32.y = 100;
         this.pane.addChild(this.line32);
         this.line33 = new Label(HeroSoulTansferStringConst.soulTransfer_9,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line33.x = 407;
         this.line33.y = 100;
         this.pane.addChild(this.line33);
         this.line34 = new Label("99(  ) ",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line34.x = 478;
         this.line34.y = 100;
         this.pane.addChild(this.line34);
         this.line41 = new Label(HeroSoulTansferStringConst.soulTransfer_10,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line41.x = 212;
         this.line41.y = 143;
         this.pane.addChild(this.line41);
         this.line43 = new Label(HeroSoulTansferStringConst.soulTransfer_11,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line43.x = 278;
         this.line43.y = 143;
         this.pane.addChild(this.line43);
         this.line45 = new Label(HeroSoulTansferStringConst.soulTransfer_10,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line45.x = 407;
         this.line45.y = 143;
         this.pane.addChild(this.line45);
         this.line47 = new Label(HeroSoulTansferStringConst.soulTransfer_11,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line47.x = 474;
         this.line47.y = 143;
         this.pane.addChild(this.line47);
         this.line51 = new Label(HeroSoulTansferStringConst.soulTransfer_14,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line51.x = 212;
         this.line51.y = 163;
         this.pane.addChild(this.line51);
         this.line53 = new Label(HeroSoulTansferStringConst.soulTransfer_15,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line53.x = 278;
         this.line53.y = 163;
         this.pane.addChild(this.line53);
         this.line55 = new Label(HeroSoulTansferStringConst.soulTransfer_14,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line55.x = 407;
         this.line55.y = 163;
         this.pane.addChild(this.line55);
         this.line57 = new Label(HeroSoulTansferStringConst.soulTransfer_15,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line57.x = 474;
         this.line57.y = 163;
         this.pane.addChild(this.line57);
         this.line61 = new Label(HeroSoulTansferStringConst.soulTransfer_12,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line61.x = 212;
         this.line61.y = 182;
         this.pane.addChild(this.line61);
         this.line63 = new Label(HeroSoulTansferStringConst.soulTransfer_13,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line63.x = 278;
         this.line63.y = 182;
         this.pane.addChild(this.line63);
         this.line65 = new Label(HeroSoulTansferStringConst.soulTransfer_12,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line65.x = 407;
         this.line65.y = 182;
         this.pane.addChild(this.line65);
         this.line67 = new Label(HeroSoulTansferStringConst.soulTransfer_13,TextFormatLib.format_0xb9975b_12,[FilterLib.glow_0x272727]);
         this.line67.x = 474;
         this.line67.y = 182;
         this.pane.addChild(this.line67);
         this.line42 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line42.x = 246;
         this.line42.y = 143;
         this.pane.addChild(this.line42);
         this.line42.text = "S";
         this.line44 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line44.x = 313;
         this.line44.y = 143;
         this.pane.addChild(this.line44);
         this.line44.text = "S";
         this.line46 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line46.x = 442;
         this.line46.y = 143;
         this.pane.addChild(this.line46);
         this.line46.text = "S";
         this.line48 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line48.x = 510;
         this.line48.y = 143;
         this.pane.addChild(this.line48);
         this.line48.text = "S";
         this.line52 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line52.x = 246;
         this.line52.y = 163;
         this.pane.addChild(this.line52);
         this.line52.text = "S";
         this.line54 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line54.x = 313;
         this.line54.y = 163;
         this.pane.addChild(this.line54);
         this.line54.text = "S";
         this.line56 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line56.x = 442;
         this.line56.y = 163;
         this.pane.addChild(this.line56);
         this.line56.text = "S";
         this.line58 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line58.x = 510;
         this.line58.y = 163;
         this.pane.addChild(this.line58);
         this.line58.text = "S";
         this.line62 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line62.x = 246;
         this.line62.y = 182;
         this.pane.addChild(this.line62);
         this.line62.text = "S";
         this.line64 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line64.x = 313;
         this.line64.y = 182;
         this.pane.addChild(this.line64);
         this.line64.text = "S";
         this.line66 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line66.x = 442;
         this.line66.y = 182;
         this.pane.addChild(this.line66);
         this.line66.text = "S";
         this.line68 = new TipAbleLabel("S",TextFormatLib.format_0xFFFFFF_12px);
         this.line68.x = 510;
         this.line68.y = 182;
         this.pane.addChild(this.line68);
         this.line68.text = "S";
         this.needSoul = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needSoul.x = 58;
         this.needSoul.y = 34;
         this.pane.addChild(this.needSoul);
         this.needpreciouse = new Label(HeroSoulTansferStringConst.soulTransfer_17,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needpreciouse.x = 58;
         this.needpreciouse.y = 60;
         this.pane.addChild(this.needpreciouse);
         this.ok = new Button(HeroSoulTansferStringConst.soulTransfer_18,null,120,UIManager.getMultiUISkin("button_big"));
         this.ok.x = 338;
         this.ok.y = 354;
         this.ok.width = 76;
         this.ok.height = 30;
         this.pane.addChild(this.ok);
         this.haogandu = UIManager.getUISkin("hero_heart_preciouse");
         this.haogandu.x = 33;
         this.haogandu.y = 58;
         this.haogandu.width = 25;
         this.haogandu.height = 22;
         this.pane.addChild(this.haogandu);
         this.soulIcon = new Bitmap();
         this.soulIcon.x = 32;
         this.soulIcon.y = 28;
         this.pane.addChild(this.soulIcon);
         this.soulTipArea = new ToolTipArea(71,24);
         this.soulTipArea.x = 33;
         this.soulTipArea.y = 34;
         this.pane.addChild(this.soulTipArea);
         this.priciouseTipArea = new ToolTipArea(71,24);
         this.priciouseTipArea.x = 33;
         this.priciouseTipArea.y = 58;
         this.pane.addChild(this.priciouseTipArea);
         this.line7_back11 = UIManager.getUISkin("descBorder");
         this.line7_back11.x = 212;
         this.line7_back11.y = 276;
         this.line7_back11.width = 134;
         this.line7_back11.height = 28;
         this.pane.addChild(this.line7_back11);
         this.line7_back12 = UIManager.getUISkin("descBorder");
         this.line7_back12.x = 404;
         this.line7_back12.y = 276;
         this.line7_back12.width = 134;
         this.line7_back12.height = 28;
         this.pane.addChild(this.line7_back12);
         this.line7_back21 = UIManager.getUISkin("descBorder");
         this.line7_back21.x = 213;
         this.line7_back21.y = 314;
         this.line7_back21.width = 134;
         this.line7_back21.height = 28;
         this.pane.addChild(this.line7_back21);
         this.line7_back22 = UIManager.getUISkin("descBorder");
         this.line7_back22.x = 404;
         this.line7_back22.y = 314;
         this.line7_back22.width = 134;
         this.line7_back22.height = 28;
         this.pane.addChild(this.line7_back22);
         this.line7_needRebirth = new Label("8",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.line7_needRebirth.x = 270;
         this.line7_needRebirth.y = 281;
         this.pane.addChild(this.line7_needRebirth);
         this.line7_needSoul = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.line7_needSoul.x = 462;
         this.line7_needSoul.y = 281;
         this.pane.addChild(this.line7_needSoul);
         this.line7_soulIcon = new Bitmap();
         this.line7_soulIcon.x = 510;
         this.line7_soulIcon.y = 276;
         this.pane.addChild(this.line7_soulIcon);
         this.line7_costBely = new Label("9000",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.line7_costBely.x = 270;
         this.line7_costBely.y = 318;
         this.pane.addChild(this.line7_costBely);
         this.line7_costYueLi = new Label("2000",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.line7_costYueLi.x = 462;
         this.line7_costYueLi.y = 318;
         this.pane.addChild(this.line7_costYueLi);
         this.line7_needRebirthName = new Label(HeroSoulTansferStringConst.soulTransfer_19,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line7_needRebirthName.x = 215;
         this.line7_needRebirthName.y = 281;
         this.pane.addChild(this.line7_needRebirthName);
         this.line7_costBelyName = new Label(HeroSoulTansferStringConst.soulTransfer_38,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line7_costBelyName.x = 216;
         this.line7_costBelyName.y = 318;
         this.pane.addChild(this.line7_costBelyName);
         this.line7_costSoulName = new Label(HeroSoulTansferStringConst.soulTransfer_21,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line7_costSoulName.x = 409;
         this.line7_costSoulName.y = 281;
         this.pane.addChild(this.line7_costSoulName);
         this.line7_costYueLiName = new Label(HeroSoulTansferStringConst.soulTransfer_22,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line7_costYueLiName.x = 409;
         this.line7_costYueLiName.y = 318;
         this.pane.addChild(this.line7_costYueLiName);
         this.preTransferName = new Label("befor name",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.preTransferName.x = 101;
         this.preTransferName.y = 103;
         this.pane.addChild(this.preTransferName);
         this.afterTransferName = new Label("after name",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.afterTransferName.x = 606;
         this.afterTransferName.y = 94;
         this.pane.addChild(this.afterTransferName);
         this.uiskin_arrow1 = UIManager.getUISkin("arrow");
         this.uiskin_arrow1.x = 361;
         this.uiskin_arrow1.y = 66;
         this.uiskin_arrow1.width = 27;
         this.uiskin_arrow1.height = 49;
         this.pane.addChild(this.uiskin_arrow1);
         this.uiskin_arrow2 = UIManager.getUISkin("arrow");
         this.uiskin_arrow2.x = 361;
         this.uiskin_arrow2.y = 145;
         this.uiskin_arrow2.width = 27;
         this.uiskin_arrow2.height = 49;
         this.pane.addChild(this.uiskin_arrow2);
         this.uiskin_arrow3 = UIManager.getUISkin("arrow");
         this.uiskin_arrow3.x = 361;
         this.uiskin_arrow3.y = 220;
         this.uiskin_arrow3.width = 27;
         this.uiskin_arrow3.height = 49;
         this.pane.addChild(this.uiskin_arrow3);
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.removeTip();
         super.dispose();
      }
   }
}

