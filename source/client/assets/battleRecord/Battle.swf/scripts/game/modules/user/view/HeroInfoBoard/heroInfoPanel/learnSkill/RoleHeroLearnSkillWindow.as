package game.modules.user.view.HeroInfoBoard.heroInfoPanel.learnSkill
{
   import flash.geom.Point;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public final class RoleHeroLearnSkillWindow extends PopUpWindow
   {
      
      public static const NAME:String = "RoleHeroLearnSkillWindow";
      
      public var lastSelect:SkillButton;
      
      public var learnSkillBtn:Button;
      
      public var equipSkillBtn:Button;
      
      public var leftPageBtn:Button;
      
      public var rightPageBtn:Button;
      
      public var equipSkillLabel:Label;
      
      public var skillNameValue:Label;
      
      public var learnSkillMoneyLabel:Label;
      
      public var learnSkillMoneyValue:Label;
      
      public var equipSkillMoneyLabel:Label;
      
      public var equipSkillMoneyValue:Label;
      
      public var skillPageVlaue:Label;
      
      public var page:PageOfBox;
      
      public var skillItem:SkillButton;
      
      public var skillListContainer:UIBox;
      
      public var learnMoneySkin:UISkin;
      
      public var equipMoneySkin:UISkin;
      
      public var pageNumSkin:UISkin;
      
      public var skillListRowOneSkin:UISkin;
      
      public var skillListRowTwoSkin:UISkin;
      
      public var skillListBackSkin:UISkin;
      
      public var skillInfoSkin:UISkin;
      
      public var tab:TabPane;
      
      public function RoleHeroLearnSkillWindow()
      {
         var _loc1_:LearnAndEquipSkillInnerMediator = null;
         super(542,398);
         this.addUI();
         if(!AppFacade.instance.hasMediator(LearnAndEquipSkillInnerMediator.NAME))
         {
            _loc1_ = new LearnAndEquipSkillInnerMediator();
            _loc1_.setViewComponent(this);
            AppFacade.instance.registerMediator(_loc1_);
         }
      }
      
      private function addUI() : void
      {
         this.titleLabel.defaultTextFormat = TextFormatLib.format_0xFFF5CE_14px;
         this.titleLabel.filters = [FilterLib.glow_0x272727];
         this.title = Globalization.getString("hero.22");
         this.skillListBackSkin = UIManager.getUISkin("descBorder");
         this.skillListBackSkin.x = 14;
         this.skillListBackSkin.y = 130;
         this.skillListBackSkin.width = 514;
         this.skillListBackSkin.height = 216;
         this.addChild(this.skillListBackSkin);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("trainHero.19"),Globalization.getString("trainHero.18")],0,100);
         this.tab.x = 3;
         this.tab.y = 23;
         pane.addChild(this.tab);
         this.skillInfoSkin = UIManager.getUISkin("text_bg");
         this.skillInfoSkin.x = 11;
         this.skillInfoSkin.y = 65;
         this.skillInfoSkin.width = 504;
         this.skillInfoSkin.height = 57;
         this.addChild(this.skillInfoSkin);
         this.learnMoneySkin = UIManager.getUISkin("level_bg");
         this.learnMoneySkin.x = 107;
         this.learnMoneySkin.y = 357;
         this.learnMoneySkin.width = 139;
         this.learnMoneySkin.height = 19;
         this.addChild(this.learnMoneySkin);
         this.equipMoneySkin = UIManager.getUISkin("level_bg");
         this.equipMoneySkin.x = 298;
         this.equipMoneySkin.y = 356;
         this.equipMoneySkin.width = 139;
         this.equipMoneySkin.height = 19;
         this.addChild(this.equipMoneySkin);
         this.skillListRowOneSkin = UIManager.getUISkin("text_bg");
         this.skillListRowOneSkin.x = 19;
         this.skillListRowOneSkin.y = 161;
         this.skillListRowOneSkin.width = 504;
         this.skillListRowOneSkin.height = 59;
         this.addChild(this.skillListRowOneSkin);
         this.skillListRowTwoSkin = UIManager.getUISkin("text_bg");
         this.skillListRowTwoSkin.x = 20;
         this.skillListRowTwoSkin.y = 243;
         this.skillListRowTwoSkin.width = 504;
         this.skillListRowTwoSkin.height = 59;
         this.addChild(this.skillListRowTwoSkin);
         this.learnSkillBtn = new Button(Globalization.getString("hero.6"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.learnSkillBtn.x = 38;
         this.learnSkillBtn.y = 357;
         this.learnSkillBtn.width = 60;
         this.learnSkillBtn.height = 21;
         this.learnSkillBtn.setTextOffset(0,-2);
         this.addChild(this.learnSkillBtn);
         this.equipSkillBtn = new Button(Globalization.getString("hero.23"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.equipSkillBtn.x = 446;
         this.equipSkillBtn.y = 357;
         this.equipSkillBtn.width = 60;
         this.equipSkillBtn.height = 21;
         this.equipSkillBtn.setTextOffset(0,-2);
         this.addChild(this.equipSkillBtn);
         this.equipSkillLabel = new Label(Globalization.getString("hero.24"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.equipSkillLabel.x = 163;
         this.equipSkillLabel.y = 80;
         this.addChild(this.equipSkillLabel);
         this.skillNameValue = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.skillNameValue.x = 311;
         this.skillNameValue.y = 80;
         this.addChild(this.skillNameValue);
         this.skillItem = new SkillButton();
         this.skillItem.x = 246;
         this.skillItem.y = 70;
         this.addChild(this.skillItem);
         this.learnSkillMoneyLabel = new Label(Globalization.getString("hero.25"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.learnSkillMoneyLabel.x = 111;
         this.learnSkillMoneyLabel.y = 356;
         this.addChild(this.learnSkillMoneyLabel);
         this.learnSkillMoneyValue = new Label("0",TextFormatLib.format_verdana_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.learnSkillMoneyValue.x = 174;
         this.learnSkillMoneyValue.y = 356;
         this.addChild(this.learnSkillMoneyValue);
         this.equipSkillMoneyLabel = new Label(Globalization.getString("hero.26"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.equipSkillMoneyLabel.x = 304;
         this.equipSkillMoneyLabel.y = 356;
         this.addChild(this.equipSkillMoneyLabel);
         this.equipSkillMoneyValue = new Label("0",TextFormatLib.format_verdana_0xFFF600_12px,[FilterLib.glow_0x272727]);
         this.equipSkillMoneyValue.x = 365;
         this.equipSkillMoneyValue.y = 356;
         this.addChild(this.equipSkillMoneyValue);
         this.page = new PageOfBox(new Point(220,176));
         this.addChild(this.page);
         this.page.x = 33;
         this.page.y = 138;
      }
      
      private function removeUI() : void
      {
      }
      
      override public function dispose() : void
      {
         if(AppFacade.instance.hasMediator(LearnAndEquipSkillInnerMediator.NAME))
         {
            AppFacade.instance.removeMediator(LearnAndEquipSkillInnerMediator.NAME);
         }
      }
      
      override public function close() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
         super.close();
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         AppFacade.instance.sendNotification(NoticeConst.HERO_LEARN_SKILL_REFRESH,false);
         GuideManager.getInstance().getRunningGuide(Step.SKILL,this);
      }
   }
}

