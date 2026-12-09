package game.modules.user.view.preciouseInherite
{
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.modules.user.HeroPreciouseInheritConst;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.progressBar.SkinableLabelProgressBar;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   
   public class HeroPreciouseInheriteUI extends PopUpWindow
   {
      
      public static const NAME:String = "HeroPreciouseInheriteUI";
      
      public var group_bg:UISkin;
      
      public var bg_hero_normal1:UISkin;
      
      public var bg_hero_normal2:UISkin;
      
      public var preciouseInfo:Label;
      
      public var line00bgSkin:UISkin;
      
      public var line10bgSkin:UISkin;
      
      public var line02:Label;
      
      public var line12:Label;
      
      public var detailInfoButton:Button;
      
      public var inheritButton:Button;
      
      public var radio1:RadioButton;
      
      public var radio2:RadioButton;
      
      public var fromSlot:ImageSelectAbleButton;
      
      public var toSlot:ImageSelectAbleButton;
      
      public var fromSplitSkin:UISkin;
      
      public var toSplitSkin:UISkin;
      
      public var fromHeartSkin:UISkin;
      
      public var toHeartSkin:UISkin;
      
      public var fromArrowSkin:UISkin;
      
      public var toArrowSkin:UISkin;
      
      public var fromLevelBefor:Label;
      
      public var fromLevelAfter:Label;
      
      public var toLevelBefor:Label;
      
      public var toLevelAfter:Label;
      
      public var leftHeroList:UISkin;
      
      public var rightHeroList:UISkin;
      
      public var SkinableLabelProgressBar1:SkinableLabelProgressBar;
      
      public var SkinableLabelProgressBar2:SkinableLabelProgressBar;
      
      public var arrowSkin1:UISkin;
      
      public var arrowSkin2:UISkin;
      
      public var leftHeroListName:Label;
      
      public var rightHeroLIstLabel:Label;
      
      public var inheritNumInfo:Label;
      
      public var leftList:HeroPageListComponent;
      
      public var rightList:HeroPageListComponent;
      
      private const w:uint = 586;
      
      private const h:uint = 380;
      
      public function HeroPreciouseInheriteUI()
      {
         super(this.w,this.h);
         this.addUI();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
      }
      
      private function addUI() : void
      {
         this.group_bg = UIManager.getUISkin("group_bg");
         this.group_bg.x = 142;
         this.group_bg.y = -4;
         this.group_bg.width = 295;
         this.group_bg.height = 328;
         this.pane.addChild(this.group_bg);
         this.bg_hero_normal1 = UIManager.getUISkin("bg_hero_normal");
         this.bg_hero_normal1.x = 159;
         this.bg_hero_normal1.y = 98;
         this.bg_hero_normal1.width = 258;
         this.bg_hero_normal1.height = 69;
         this.pane.addChild(this.bg_hero_normal1);
         this.bg_hero_normal2 = UIManager.getUISkin("bg_hero_normal");
         this.bg_hero_normal2.x = 159;
         this.bg_hero_normal2.y = 6;
         this.bg_hero_normal2.width = 259;
         this.bg_hero_normal2.height = 69;
         this.pane.addChild(this.bg_hero_normal2);
         this.preciouseInfo = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_0,TextFormatLib.format_0xff0000_12px,[FilterLib.glow_0x272727]);
         this.preciouseInfo.x = 242;
         this.preciouseInfo.y = 172;
         this.pane.addChild(this.preciouseInfo);
         this.line00bgSkin = UIManager.getUISkin("text_bg_2");
         this.line00bgSkin.x = 160;
         this.line00bgSkin.y = 197;
         this.line00bgSkin.width = 258;
         this.line00bgSkin.height = 28;
         this.pane.addChild(this.line00bgSkin);
         this.line10bgSkin = UIManager.getUISkin("text_bg_2");
         this.line10bgSkin.x = 160;
         this.line10bgSkin.y = 234;
         this.line10bgSkin.width = 259;
         this.line10bgSkin.height = 28;
         this.pane.addChild(this.line10bgSkin);
         this.line02 = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_1 + "1/0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line02.x = 280;
         this.line02.y = 201;
         this.pane.addChild(this.line02);
         this.line12 = new Label(StringUtil.substitute(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_2,0),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.line12.x = 280;
         this.line12.y = 238;
         this.pane.addChild(this.line12);
         this.detailInfoButton = new Button(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_3,null,120,UIManager.getMultiUISkin("button_big"));
         this.detailInfoButton.x = 188;
         this.detailInfoButton.y = 285;
         this.detailInfoButton.width = 70;
         this.detailInfoButton.height = 28;
         this.pane.addChild(this.detailInfoButton);
         this.inheritButton = new Button(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_4,null,120,UIManager.getMultiUISkin("button_big"));
         this.inheritButton.x = 304;
         this.inheritButton.y = 285;
         this.inheritButton.width = 70;
         this.inheritButton.height = 28;
         this.pane.addChild(this.inheritButton);
         this.radio1 = new RadioButton(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_5,TextFormatLib.format_0xFFB932_12px,"heroPreciouseInheritGroup",false,UIManager.getMultiUISkin("btn_radio2"));
         this.radio1.x = 177;
         this.radio1.y = 201;
         this.radio1.width = 86;
         this.radio1.height = 18;
         this.pane.addChild(this.radio1);
         this.radio1.isCheck = true;
         this.radio2 = new RadioButton(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_6,TextFormatLib.format_0xFFB932_12px,"heroPreciouseInheritGroup",false,UIManager.getMultiUISkin("btn_radio2"));
         this.radio2.x = 177;
         this.radio2.y = 239;
         this.radio2.width = 74;
         this.radio2.height = 18;
         this.pane.addChild(this.radio2);
         this.fromSlot = new ImageSelectAbleButton();
         this.fromSlot.x = 172;
         this.fromSlot.y = 16;
         this.pane.addChild(this.fromSlot);
         this.toSlot = new ImageSelectAbleButton();
         this.toSlot.x = 172;
         this.toSlot.y = 106;
         this.pane.addChild(this.toSlot);
         this.fromSplitSkin = UIManager.getUISkin("line2");
         this.fromSplitSkin.x = 235;
         this.fromSplitSkin.y = 37;
         this.fromSplitSkin.width = 165;
         this.fromSplitSkin.height = 2;
         this.pane.addChild(this.fromSplitSkin);
         this.toSplitSkin = UIManager.getUISkin("line2");
         this.toSplitSkin.x = 235;
         this.toSplitSkin.y = 129;
         this.toSplitSkin.width = 162;
         this.toSplitSkin.height = 2;
         this.pane.addChild(this.toSplitSkin);
         this.fromHeartSkin = UIManager.getUISkin("hero_heart_preciouse");
         this.fromHeartSkin.x = 237;
         this.fromHeartSkin.y = 14;
         this.fromHeartSkin.width = 25;
         this.fromHeartSkin.height = 22;
         this.pane.addChild(this.fromHeartSkin);
         this.toHeartSkin = UIManager.getUISkin("hero_heart_preciouse");
         this.toHeartSkin.x = 237;
         this.toHeartSkin.y = 104;
         this.toHeartSkin.width = 25;
         this.toHeartSkin.height = 23;
         this.pane.addChild(this.toHeartSkin);
         this.toArrowSkin = UIManager.getUISkin("arrow_small");
         this.toArrowSkin.x = 319;
         this.toArrowSkin.y = 105;
         this.toArrowSkin.width = 17;
         this.toArrowSkin.height = 22;
         this.pane.addChild(this.toArrowSkin);
         this.fromLevelBefor = new Label("LV.0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.fromLevelBefor.x = 269;
         this.fromLevelBefor.y = 14;
         this.pane.addChild(this.fromLevelBefor);
         this.toLevelBefor = new Label("Lv.0",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.toLevelBefor.x = 269;
         this.toLevelBefor.y = 106;
         this.pane.addChild(this.toLevelBefor);
         this.toLevelAfter = new Label("Lv.0",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.toLevelAfter.x = 337;
         this.toLevelAfter.y = 106;
         this.pane.addChild(this.toLevelAfter);
         this.leftHeroList = UIManager.getUISkin("pane_bg");
         this.leftHeroList.x = 9;
         this.leftHeroList.y = -4;
         this.leftHeroList.width = 123;
         this.leftHeroList.height = 328;
         this.pane.addChild(this.leftHeroList);
         this.rightHeroList = UIManager.getUISkin("pane_bg");
         this.rightHeroList.x = 447;
         this.rightHeroList.y = -4;
         this.rightHeroList.width = 123;
         this.rightHeroList.height = 327;
         this.pane.addChild(this.rightHeroList);
         this.SkinableLabelProgressBar1 = new SkinableLabelProgressBar(UIManager.getUISkin("proV_red_preciouse"),null,UIManager.getUISkin("pro_preciouse_bar"),new Point(-27,-5),140);
         this.SkinableLabelProgressBar1.x = 265;
         this.SkinableLabelProgressBar1.y = 48;
         this.SkinableLabelProgressBar1.setLabelPara(TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.pane.addChild(this.SkinableLabelProgressBar1);
         this.SkinableLabelProgressBar2 = new SkinableLabelProgressBar(UIManager.getUISkin("proV_red_preciouse"),null,UIManager.getUISkin("pro_preciouse_bar"),new Point(-27,-5),140);
         this.SkinableLabelProgressBar2.x = 265;
         this.SkinableLabelProgressBar2.y = 141;
         this.SkinableLabelProgressBar2.setLabelPara(TextFormatLib.format_0xFFFFFF_9px,[FilterLib.glow_0x272727]);
         this.pane.addChild(this.SkinableLabelProgressBar2);
         this.arrowSkin1 = UIManager.getUISkin("arrow_down2");
         this.arrowSkin1.x = 204;
         this.arrowSkin1.y = 72;
         this.arrowSkin1.width = 49;
         this.arrowSkin1.height = 27;
         this.pane.addChild(this.arrowSkin1);
         this.arrowSkin2 = UIManager.getUISkin("arrow_down2");
         this.arrowSkin2.x = 319;
         this.arrowSkin2.y = 72;
         this.arrowSkin2.width = 49;
         this.arrowSkin2.height = 27;
         this.pane.addChild(this.arrowSkin2);
         this.leftHeroListName = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_29,TextFormatLib.format_0xFFEEC6_12px,[FilterLib.glow_0x272727]);
         this.leftHeroListName.x = 43;
         this.leftHeroListName.y = -2;
         this.pane.addChild(this.leftHeroListName);
         this.rightHeroLIstLabel = new Label(HeroPreciouseInheritConst.PRECIOUSE_INHERIT_30,TextFormatLib.format_0xFFEEC6_12px,[FilterLib.glow_0x272727]);
         this.rightHeroLIstLabel.x = 483;
         this.rightHeroLIstLabel.y = -2;
         this.pane.addChild(this.rightHeroLIstLabel);
         this.leftList = new HeroPageListComponent();
         this.leftList.x = 18;
         this.leftList.y = -1;
         this.pane.addChild(this.leftList);
         this.rightList = new HeroPageListComponent();
         this.rightList.x = 456;
         this.rightList.y = -1;
         this.pane.addChild(this.rightList);
      }
      
      private function removeUI() : void
      {
      }
   }
}

