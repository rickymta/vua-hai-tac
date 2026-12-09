package game.modules.user.view.HeroInfoBoard.heroInfoPanel.roleHeroTransfor
{
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.user.view.HeroInfoBoard.HeroInfoPanelBlockBackSkin;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill.SkillButton;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RoleHeroTransforWindow extends PopUpWindow
   {
      
      public static var NAME:String = "RoleHeroTransforWindow";
      
      private var innerControler:RoleHeroTranforWindowInnerControler;
      
      public var transforTimeLabel:Label;
      
      public var transforTimeValue:Label;
      
      public var needLevelLabel:Label;
      
      public var needLevelValue:Label;
      
      public var needShengWangLabel:Label;
      
      public var needShengWangValue:Label;
      
      public var needMoneyLabel:Label;
      
      public var needMoneyValue:Label;
      
      public var needExpLabel:Label;
      
      public var needExpValue:Label;
      
      public var needItemsLabel:Label;
      
      public var propertiesImproveLabel:Label;
      
      public var newSkillesLabel:Label;
      
      public var newNickNameLbel:Label;
      
      public var item1:Slot;
      
      public var item2:Slot;
      
      public var item1NeedNum:Label;
      
      public var item2NeedNum:Label;
      
      public var newNickNameValue:Label;
      
      public var skill1:SkillButton;
      
      public var skill2:SkillButton;
      
      public var strLabel:Label;
      
      public var strFrom:Label;
      
      public var agLabel:Label;
      
      public var agFrom:Label;
      
      public var intelLabel:Label;
      
      public var intelFrom:Label;
      
      public var strTo:Label;
      
      public var agTo:Label;
      
      public var intelTo:Label;
      
      public var ok:Button;
      
      public var cancle:Button;
      
      public var needsblockSkin:HeroInfoPanelBlockBackSkin;
      
      public var getsblockSkin:HeroInfoPanelBlockBackSkin;
      
      public var needsblockInnerSkin1:HeroInfoPanelBlockBackSkin;
      
      public var needsblockInnerSkin2:HeroInfoPanelBlockBackSkin;
      
      public var getsblockInnerSkin1:HeroInfoPanelBlockBackSkin;
      
      public var getsblockInnerSkin2:HeroInfoPanelBlockBackSkin;
      
      public var getsblockInnerSkin3:HeroInfoPanelBlockBackSkin;
      
      public var arrow1:UISkin;
      
      public var arrow2:UISkin;
      
      public var arrow3:UISkin;
      
      public function RoleHeroTransforWindow()
      {
         super(445,375);
         this.addUI();
         this.innerControler = new RoleHeroTranforWindowInnerControler();
         this.innerControler.ui = this;
      }
      
      private function addUI() : void
      {
         this.titleLabel.defaultTextFormat = TextFormatLib.format_0xFFF5CE_14px;
         this.titleLabel.filters = [FilterLib.glow_0x272727];
         this.title = Globalization.getString("hero.61");
         this.needsblockSkin = new HeroInfoPanelBlockBackSkin();
         this.needsblockSkin.x = 14;
         this.needsblockSkin.y = 52;
         this.needsblockSkin.width = 423;
         this.needsblockSkin.height = 140;
         this.addChild(this.needsblockSkin);
         this.needsblockSkin.tileString = Globalization.getString("hero.62");
         this.needsblockInnerSkin1 = new HeroInfoPanelBlockBackSkin("board_bg");
         this.needsblockInnerSkin1.x = 23;
         this.needsblockInnerSkin1.y = 82;
         this.needsblockInnerSkin1.width = 175;
         this.needsblockInnerSkin1.height = 104;
         this.addChild(this.needsblockInnerSkin1);
         this.needsblockInnerSkin1.tileString = "";
         this.needsblockInnerSkin2 = new HeroInfoPanelBlockBackSkin("board_bg");
         this.needsblockInnerSkin2.x = 196;
         this.needsblockInnerSkin2.y = 82;
         this.needsblockInnerSkin2.width = 230;
         this.needsblockInnerSkin2.height = 104;
         this.addChild(this.needsblockInnerSkin2);
         this.needsblockInnerSkin2.tileString = Globalization.getString("hero.63");
         this.getsblockSkin = new HeroInfoPanelBlockBackSkin();
         this.getsblockSkin.x = 14;
         this.getsblockSkin.y = 196;
         this.getsblockSkin.width = 423;
         this.getsblockSkin.height = 140;
         this.addChild(this.getsblockSkin);
         this.getsblockSkin.tileString = Globalization.getString("hero.64");
         this.getsblockInnerSkin1 = new HeroInfoPanelBlockBackSkin("board_bg");
         this.getsblockInnerSkin1.x = 23;
         this.getsblockInnerSkin1.y = 224;
         this.getsblockInnerSkin1.width = 133;
         this.getsblockInnerSkin1.height = 100;
         this.addChild(this.getsblockInnerSkin1);
         this.getsblockInnerSkin1.tileString = Globalization.getString("hero.65");
         this.getsblockInnerSkin2 = new HeroInfoPanelBlockBackSkin("board_bg");
         this.getsblockInnerSkin2.x = 155;
         this.getsblockInnerSkin2.y = 224;
         this.getsblockInnerSkin2.width = 152;
         this.getsblockInnerSkin2.height = 100;
         this.addChild(this.getsblockInnerSkin2);
         this.getsblockInnerSkin2.tileString = Globalization.getString("hero.66");
         this.getsblockInnerSkin3 = new HeroInfoPanelBlockBackSkin("board_bg");
         this.getsblockInnerSkin3.x = 307;
         this.getsblockInnerSkin3.y = 224;
         this.getsblockInnerSkin3.width = 120;
         this.getsblockInnerSkin3.height = 100;
         this.addChild(this.getsblockInnerSkin3);
         this.getsblockInnerSkin3.tileString = Globalization.getString("hero.67");
         this.arrow1 = UIManager.getUISkin("redRightArrow");
         this.arrow2 = UIManager.getUISkin("redRightArrow");
         this.arrow3 = UIManager.getUISkin("redRightArrow");
         if(this.arrow1)
         {
            this.arrow1.x = 107;
            this.arrow1.y = 251;
            this.addChild(this.arrow1);
         }
         if(this.arrow2)
         {
            this.arrow2.x = 107;
            this.arrow2.y = 276;
            this.addChild(this.arrow2);
         }
         if(this.arrow3)
         {
            this.arrow3.x = 107;
            this.arrow3.y = 300;
            this.addChild(this.arrow3);
         }
         this.transforTimeLabel = new Label(Globalization.getString("hero.53") + ":",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.transforTimeLabel.x = 161;
         this.transforTimeLabel.y = 30;
         this.transforTimeLabel.width = 45;
         this.addChild(this.transforTimeLabel);
         this.transforTimeValue = new Label("0",TextFormatLib.format_Verdana_0x00FF00_18px,[FilterLib.glow_0x272727]);
         this.transforTimeValue.x = 250;
         this.transforTimeValue.y = 26;
         this.transforTimeValue.width = 45;
         this.addChild(this.transforTimeValue);
         this.needLevelLabel = new Label(Globalization.getString("hero.68") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needLevelLabel.x = 41;
         this.needLevelLabel.y = 84;
         this.addChild(this.needLevelLabel);
         this.needLevelValue = new Label("30",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.needLevelValue.x = 119;
         this.needLevelValue.y = 84;
         this.addChild(this.needLevelValue);
         this.needShengWangLabel = new Label(Globalization.getString("hero.69") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needShengWangLabel.x = 41;
         this.needShengWangLabel.y = 108;
         this.addChild(this.needShengWangLabel);
         this.needShengWangValue = new Label("999",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.needShengWangValue.x = 100;
         this.needShengWangValue.y = 108;
         this.addChild(this.needShengWangValue);
         this.needMoneyLabel = new Label(Globalization.getString("hero.70") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needMoneyLabel.x = 41;
         this.needMoneyLabel.y = 132;
         this.addChild(this.needMoneyLabel);
         this.needMoneyValue = new Label("10000",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.needMoneyValue.x = 100;
         this.needMoneyValue.y = 132;
         this.addChild(this.needMoneyValue);
         this.needExpLabel = new Label(Globalization.getString("trainHero.34") + ":",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.needExpLabel.x = 41;
         this.needExpLabel.y = 156;
         this.addChild(this.needExpLabel);
         this.needExpValue = new Label("1000",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.needExpValue.x = 100;
         this.needExpValue.y = 156;
         this.addChild(this.needExpValue);
         this.item1 = new Slot();
         this.item1.x = 226;
         this.item1.y = 114;
         this.addChild(this.item1);
         this.item2 = new Slot();
         this.item2.x = 326;
         this.item2.y = 114;
         this.addChild(this.item2);
         this.item1NeedNum = new Label("x1",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.item1NeedNum.x = 278;
         this.item1NeedNum.y = 124;
         this.addChild(this.item1NeedNum);
         this.item2NeedNum = new Label("x1",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.item2NeedNum.x = 378;
         this.item2NeedNum.y = 124;
         this.addChild(this.item2NeedNum);
         this.newNickNameValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.newNickNameValue.x = 316;
         this.newNickNameValue.y = 264;
         this.addChild(this.newNickNameValue);
         this.skill1 = new SkillButton();
         this.skill1.x = 175;
         this.skill1.y = 255;
         this.addChild(this.skill1);
         this.skill1.selectedAble = false;
         this.skill2 = new SkillButton();
         this.skill2.x = 248;
         this.skill2.y = 255;
         this.addChild(this.skill2);
         this.skill2.selectedAble = false;
         this.strLabel = new Label(Globalization.getString("trainHero.7"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.strLabel.x = 43;
         this.strLabel.y = 245;
         this.addChild(this.strLabel);
         this.strFrom = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.strFrom.x = 81;
         this.strFrom.y = 245;
         this.addChild(this.strFrom);
         this.agLabel = new Label(Globalization.getString("trainHero.8"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.agLabel.x = 43;
         this.agLabel.y = 269;
         this.addChild(this.agLabel);
         this.agFrom = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.agFrom.x = 81;
         this.agFrom.y = 269;
         this.addChild(this.agFrom);
         this.intelLabel = new Label(Globalization.getString("trainHero.9"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.intelLabel.x = 43;
         this.intelLabel.y = 292;
         this.addChild(this.intelLabel);
         this.intelFrom = new Label("",TextFormatLib.format_verdana_0xffed89_12px,[FilterLib.glow_0x272727]);
         this.intelFrom.x = 81;
         this.intelFrom.y = 292;
         this.addChild(this.intelFrom);
         this.strTo = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.strTo.x = 122;
         this.strTo.y = 245;
         this.addChild(this.strTo);
         this.agTo = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.agTo.x = 122;
         this.agTo.y = 269;
         this.addChild(this.agTo);
         this.intelTo = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.intelTo.x = 122;
         this.intelTo.y = 292;
         this.addChild(this.intelTo);
         this.ok = new Button(Globalization.getString("Globalization.37"),null,83);
         this.ok.x = 117;
         this.ok.y = 338;
         this.ok.width = 83;
         this.ok.height = 28;
         this.addChild(this.ok);
         this.cancle = new Button(Globalization.getString("Globalization.38"),null,83);
         this.cancle.x = 236;
         this.cancle.y = 338;
         this.cancle.width = 83;
         this.cancle.height = 28;
         this.addChild(this.cancle);
      }
      
      private function removeUI() : void
      {
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.innerControler.refreshUI();
         GuideManager.getInstance().getRunningGuide(Step.TRANSFER,this);
      }
      
      override public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         if(this.innerControler)
         {
            this.innerControler.dispose();
            this.innerControler = null;
         }
      }
   }
}

