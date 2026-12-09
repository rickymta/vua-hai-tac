package mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroGiftInfoADT;
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.modules.formation.commands.CommandsType;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.Monstersquad;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import gameData.FormationDataOfTowerFight;
   import gameData.IniDataOfTowerFightMediator;
   import gameData.NPCHeroData;
   import gameData.SmallLevelData;
   import gameData.requestStruck.RequestAddTowerFightTime;
   import gameData.requestStruck.RequestFightADT;
   import gameData.requestStruck.RequestGetNPCList;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.control.window.WindowModel;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import proxy.TowerFightProxy;
   import util.DisplayHelper;
   import util.Globalization;
   import view.BossInfoPaneOfTowerFight;
   import view.MonsterInfoWinOfTowerFight;
   import view.NPCChoosePannelOfTowerFight;
   import view.RaidersPaneOfTowerFight;
   import view.components.CopyFormationIconListOfTowerFight;
   
   public class TowerFightChoosePannelMediator extends Mediator
   {
      
      public static const NAME:String = "TowerFightChoosePannelMediator";
      
      private var isNPC:Boolean;
      
      private var npcChoosePannel:NPCChoosePannelOfTowerFight;
      
      private var constainer:UISprite;
      
      public var smallLevelData:SmallLevelData;
      
      private var towerFormation:FormationDataOfTowerFight;
      
      public var monsteridList:Array;
      
      public var npcBlood:uint;
      
      public var npcLevel:uint;
      
      public var tip:UISkin;
      
      public var clickOK:Boolean;
      
      private var npcWinClose:Boolean;
      
      private var formationWinClose:Boolean;
      
      private var skinMovie:Boolean;
      
      private var bossInfoPane:BossInfoPaneOfTowerFight;
      
      public function TowerFightChoosePannelMediator()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this.tip = UIManager.getUISkin("towerFightFullTip");
      }
      
      override public function onRemove() : void
      {
         this.npcChoosePannel = null;
         this.constainer = null;
         this.smallLevelData = null;
         this.towerFormation = null;
      }
      
      private function onTapBarChange(param1:Event = null) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:TowerFightProxy = null;
         if(this.npcChoosePannel)
         {
            this.npcChoosePannel.effectMc.visible = false;
            this.npcChoosePannel.effectMc.stop();
         }
         if(this.ui.tabBar.selectedIndex == 0)
         {
            DisplayHelper.removeFromStage(this.tip);
            this.refreshInfoPage();
         }
         else if(this.ui.tabBar.selectedIndex == 1)
         {
            this.refershFormationPage();
            this.freshFormationDetailInfoLayout(this.currentSelectedFormationid);
            this.checkTip();
            if(this.isNPC)
            {
               this.npcChoosePannel.effectMc.visible = true;
               this.npcChoosePannel.effectMc.play();
            }
         }
         else
         {
            _loc2_ = uint(this.smallLevelData.arymid);
            _loc3_ = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
            _loc3_.requestReplayList(_loc2_);
            DisplayHelper.removeFromStage(this.tip);
         }
      }
      
      private function refreshInfoPage() : void
      {
         var _loc2_:FormationData = null;
         var _loc1_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         var _loc3_:int = this.currentSelectedFormationid;
         if(_loc3_ <= 0)
         {
            _loc3_ = int(MainData.getInstance().userData.cur_formation);
         }
         _loc2_ = this.smallLevelData.getFormationdata(_loc3_);
         this.ui.infoPane.setHeroFormationInfo(_loc2_);
         if(_loc1_.canAttack(uint(this.smallLevelData.bigLevelid),uint(this.smallLevelData.id)))
         {
            this.ui.infoPane.monsterInfoMC.btn_startPK.visible = true;
         }
         else
         {
            this.ui.infoPane.monsterInfoMC.btn_startPK.visible = false;
         }
         this.ui.infoPane.setBossData(this.smallLevelData.armyData);
         var _loc4_:Monstersquad = CopyManager.getMonstersquad(this.smallLevelData.armyData.monstersquadID);
         var _loc5_:String = FormationManager.getFormationBaseInfoByID(_loc4_.formID).name;
         this.ui.infoPane.setBossFormationInfo(_loc4_.monsterID,_loc5_);
         if(this.smallLevelData.isPassed)
         {
            this.ui.infoPane.monsterInfoMC.txt_exp.text = "0";
            this.ui.infoPane.monsterInfoMC.txt_experience.text = "0";
            this.ui.infoPane.monsterInfoMC.txt_yuansu.text = "0";
            this.ui.infoPane.monsterInfoMC.txt_nengliang.text = "0";
            this.ui.infoPane.monsterInfoMC.txt_emoyinzi.text = "0";
         }
         else
         {
            this.ui.infoPane.monsterInfoMC.txt_exp.text = String(this.smallLevelData.canGetBelly);
            this.ui.infoPane.monsterInfoMC.txt_experience.text = String(this.smallLevelData.canGetExperience);
            this.ui.infoPane.monsterInfoMC.txt_yuansu.text = String(this.smallLevelData.rewardElementStone);
            this.ui.infoPane.monsterInfoMC.txt_nengliang.text = String(this.smallLevelData.rewardEnergyStone);
            this.ui.infoPane.monsterInfoMC.txt_emoyinzi.text = String(this.smallLevelData.rewardDemonKernel);
         }
      }
      
      private function refreshNPCSelectedState(param1:Array = null) : void
      {
         this.smallLevelData.resetNPCSelectedState();
         if(param1)
         {
            this.smallLevelData.setNPCSelected(param1);
         }
         else
         {
            this.smallLevelData.setNPCSelected(this.currentSelectedFormation.heroList);
         }
         if(this.npcChoosePannel)
         {
            this.npcChoosePannel.refreshUI();
         }
      }
      
      private function refershFormationPage() : void
      {
         var _loc1_:int = int(MainData.getInstance().userData.cur_formation);
         var _loc2_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc1_);
         this.ui.formationPane.setFormationListData(MainData.getInstance().ownFormationsData.formationsList,MainData.getInstance().userData.cur_formation);
         this.ui.formationPane.setHeroListData(MainData.getInstance().groupData.list);
         var _loc3_:uint = uint(this.currentSelectedFormationid);
         var _loc4_:FormationData = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc3_);
         this.currentSelectedFormation.level = _loc4_.level;
         this.ui.formationPane.setCurFormationDetailInfo(this.currentSelectedFormation);
      }
      
      public function indexNPCData(param1:uint) : NPCHeroData
      {
         var _loc2_:NPCHeroData = null;
         if(this.smallLevelData)
         {
            _loc2_ = this.smallLevelData.indexNPC(param1);
         }
         return _loc2_;
      }
      
      override public function getViewComponent() : Object
      {
         var _loc1_:Boolean = false;
         if(this.viewComponent != null)
         {
            if(PopUpCenter.containsWin(MonsterInfoWinOfTowerFight.NAME))
            {
               PopUpCenter.removePopUp(MonsterInfoWinOfTowerFight.NAME);
            }
            this.viewComponent = null;
         }
         if(this.viewComponent == null)
         {
            this.viewComponent = new MonsterInfoWinOfTowerFight();
            (this.viewComponent as PopUpWindow).closeHander = this.onFormationWinClosed;
            if(this.isNPC)
            {
               this.viewComponent.x = 280;
               this.viewComponent.y = 180;
               _loc1_ = false;
            }
            else
            {
               _loc1_ = true;
            }
            PopUpCenter.addPopUp(MonsterInfoWinOfTowerFight.NAME,this.viewComponent as WindowModel,_loc1_,true);
         }
         return this.viewComponent;
      }
      
      private function onViewClose() : void
      {
         this.sendNotification(TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.SHOW_TOWER_FIGHT_CHOOSE_PANNEL,NoticeConst.SC_FORMATION_INCREASELV,TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL,TowerFightNotifications.SMALL_LEVEL_NPC_LIST_GOLD_REFRESHED,TowerFightNotifications.QUIT_TOWER,NoticeConst.SC_FORMATION_UPDATE,TowerFightNotifications.TOWER_FIGHT_BATTLE_REPLAY_LIST_RETURN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:int = 0;
         var _loc4_:FormationData = null;
         var _loc5_:Array = null;
         var _loc6_:IniDataOfTowerFightMediator = null;
         var _loc7_:VIPData = null;
         var _loc8_:FormationData = null;
         var _loc9_:uint = 0;
         var _loc10_:int = 0;
         switch(param1.getName())
         {
            case TowerFightNotifications.QUIT_TOWER:
               if(PopUpCenter.containsWin("MonsterInfoWinOfTowerFight"))
               {
                  PopUpCenter.removePopUp("MonsterInfoWinOfTowerFight");
               }
               this.setViewComponent(null);
               break;
            case NoticeConst.SC_FORMATION_UPDATE:
               this.refreshInfoPage();
               _loc3_ = int(MainData.getInstance().ownFormationsData.benchId[int(param1.getBody())]);
               if(_loc3_ == 0)
               {
                  this.ui.formationPane.formationBench.delHeroBench();
               }
               else
               {
                  this.ui.formationPane.formationBench.heroIntoBattle(_loc3_);
               }
               if(this.currentSelectedFormation != null)
               {
                  this.ui.formationPane.setCurFormationDetailInfo(this.currentSelectedFormation);
                  this.ui.formationPane.heroPanel.addIconForFormationHero(this.currentSelectedFormation.heroList,this.currentSelectedFormationid);
               }
            case NoticeConst.SC_FORMATION_INCREASELV:
               _loc4_ = this.currentSelectedFormation;
               _loc4_.level = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc4_.formationID).level;
               this.ui.formationPane.setCurFormationDetailInfo(_loc4_);
               break;
            case TowerFightNotifications.SMALL_LEVEL_NPC_LIST_GOLD_REFRESHED:
               this.smallLevelData.resetNPCSelectedState();
               this.smallLevelData.setNPCSelected(this.currentSelectedFormation.heroList);
               if(this.npcChoosePannel)
               {
                  this.npcChoosePannel.refresh(this.smallLevelData.npcDataList);
               }
               _loc2_ = uint(this.ui.formationPane.formationsIconList.selectedFormationID);
               this.onTapBarChange();
               break;
            case TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL:
               this.ui.tabBar.removeEventListener(TabEvent.Tab_IndexChange,this.onTapBarChange);
               PopUpCenter.removePopUp(MonsterInfoWinOfTowerFight.NAME);
               this.removeHandler();
               DisplayHelper.removeFromStage(this.tip);
               if(this.npcChoosePannel)
               {
                  this.npcChoosePannel.allowClose = true;
                  this.npcChoosePannel.closeHander = null;
                  PopUpCenter.removePopUp(NPCChoosePannelOfTowerFight.NAME);
                  this.npcChoosePannel.effectMc.stop();
                  this.npcChoosePannel.effectMc = null;
                  this.npcChoosePannel = null;
               }
               if(AppFacade.instance.hasMediator(TowerFightChoosePannelMediator.NAME))
               {
                  AppFacade.instance.removeMediator(TowerFightChoosePannelMediator.NAME);
               }
               break;
            case TowerFightNotifications.TOWER_FIGHT_BATTLE_REPLAY_LIST_RETURN:
               _loc5_ = param1.getBody() as Array;
               this.ui.raidersPane.setNoneGroupData(_loc5_[0],_loc5_[1],this.smallLevelData.armyData.name,MainData.getInstance().userData.group_id);
               MonsterInfoWinOfTowerFight(viewComponent).setTabEnable(true);
               break;
            case TowerFightNotifications.SHOW_TOWER_FIGHT_CHOOSE_PANNEL:
               this.clickOK = false;
               _loc6_ = param1.getBody() as IniDataOfTowerFightMediator;
               if(_loc6_)
               {
                  this.smallLevelData = _loc6_.data as SmallLevelData;
                  this.smallLevelData.isNPCMode && this.smallLevelData.iniNPCData();
                  this.constainer = _loc6_.root;
                  this.isNPC = this.smallLevelData.isNPCMode;
                  if(this.isNPC)
                  {
                     this.monsteridList = CopyManager.getMonstersquad(this.smallLevelData.armyData.monstersquadID).monsterID;
                     _loc9_ = 0;
                     _loc10_ = 0;
                     while(_loc10_ < this.monsteridList.length)
                     {
                        if(uint(this.monsteridList[_loc10_]) > 0)
                        {
                           _loc9_ = uint(this.monsteridList[_loc10_]);
                           break;
                        }
                        _loc10_++;
                     }
                     this.npcBlood = HeroDataUtil.indexMonserterHp(_loc9_);
                     this.npcLevel = HeroDataUtil.indexHeroLevel(_loc9_);
                  }
                  else
                  {
                     this.smallLevelData.copyAllFromMainData();
                  }
                  _loc2_ = uint(MainData.getInstance().userData.cur_formation);
                  _loc8_ = this.smallLevelData.getFormationdata(_loc2_);
                  if(this.isNPC)
                  {
                     this.smallLevelData.setNPCSelected(_loc8_.heroList);
                  }
                  if(this.smallLevelData.isNPCMode)
                  {
                     this.getViewComponent();
                     this.addNPCChoosePannel();
                     this.ui.tabBar.selectedIndex = 1;
                     this.refershFormationPage();
                     this.freshFormationDetailInfoLayout(0);
                     this.checkTip();
                  }
                  else
                  {
                     this.getViewComponent();
                     this.ui.tabBar.selectedIndex = 0;
                     this.refreshInfoPage();
                  }
                  if(this.npcChoosePannel)
                  {
                     this.npcChoosePannel.refreshBtn.addEventListener(MouseEvent.CLICK,this.onRefreshNPCClick);
                  }
                  CopyFormationIconListOfTowerFight(this.ui.formationPane.formationsIconList).setCurFormation(_loc2_);
                  this.ui.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.onTapBarChange);
                  this.addHandler();
                  _loc7_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
                  if(Config.battelDebug == true || this.smallLevelData.isPassed && Boolean(_loc7_.getCopyCanSkipMovie()))
                  {
                     this.ui.infoPane.monsterInfoMC.skipMovieCB.visible = true;
                     this.smallLevelData.canSkipMovie = true;
                     this.skinMovie = true;
                  }
                  else
                  {
                     this.ui.infoPane.monsterInfoMC.skipMovieCB.visible = false;
                     this.ui.infoPane.monsterInfoMC.skipMovieCB.isCheck = false;
                     this.smallLevelData.canSkipMovie = false;
                  }
                  break;
               }
               throw new Error("");
         }
      }
      
      protected function onRefreshNPCClick(param1:MouseEvent) : void
      {
         var _loc2_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         var _loc3_:uint = _loc2_.towerData.refreshNPCGoldCost;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("towerfight.4"),_loc3_),this.onRefreshNPC,null,0,true);
      }
      
      private function onRefreshNPC() : void
      {
         var _loc3_:String = null;
         var _loc1_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         var _loc2_:RequestGetNPCList = new RequestGetNPCList();
         _loc2_.bigid = uint(this.smallLevelData.bigLevelid);
         _loc2_.smallid = uint(this.smallLevelData.id);
         _loc2_.goldCost = _loc1_.towerData.refreshNPCGoldCost;
         if(_loc2_.goldCost > MainData.getInstance().userData.gold_num)
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("towerfight.5"),_loc2_.goldCost);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
         else
         {
            _loc1_.requestGetNPCList(_loc2_);
         }
      }
      
      private function addNPCChoosePannel() : void
      {
         if(this.npcChoosePannel)
         {
            if(PopUpCenter.confirmWin(NPCChoosePannelOfTowerFight.NAME))
            {
               this.npcChoosePannel.closeHander = null;
               PopUpCenter.removePopUp(NPCChoosePannelOfTowerFight.NAME);
            }
         }
         this.npcChoosePannel = new NPCChoosePannelOfTowerFight();
         this.npcChoosePannel.refresh(this.smallLevelData.npcDataList);
         this.npcChoosePannel.x = 385 - 35;
         this.npcChoosePannel.y = 35;
         this.npcChoosePannel.layerName.text = this.smallLevelData.name;
         this.npcChoosePannel.closeHander = this.onNPCChooseWinClosed;
         PopUpCenter.addPopUp(NPCChoosePannelOfTowerFight.NAME,this.npcChoosePannel,false,false);
      }
      
      private function onNPCChooseWinClosed() : void
      {
         this.npcWinClose = true;
         this.sendNotification(TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL);
      }
      
      private function onFormationWinClosed() : void
      {
         this.formationWinClose = true;
         this.sendNotification(TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL);
      }
      
      private function addHandler() : void
      {
         this.ui.formationPane.formationGroup.addEventListener("addNPCHero",this.addHeroToFormation_Handler);
         this.ui.formationPane.formationsIconList.addEventListener("upFormationGrade",this.upFormationGrade_Handler);
         this.ui.formationPane.formationsIconList.addEventListener("useFormation",this.useFormation_Handler);
         this.ui.formationPane.heroPanel.addEventListener("underHeroFormation",this.underHeroFormation_Handler);
         this.ui.formationPane.formationGroup.addEventListener("underHeroFormation",this.underHeroFormation_Handler);
         this.ui.formationPane.formationGroup.addEventListener("addHeroFormation",this.addHeroToFormation_Handler);
         this.ui.formationPane.formationGroup.addEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
         this.ui.formationPane.formationsIconList.addEventListener("selectedFormationChange",this.selectedFormationChange_Handler);
         this.ui.formationPane.addEventListener("underFormatHeroFormation",this.underBenchHeroFormation_Handler);
         this.ui.formationPane.heroPanel.addEventListener("delHeroBench",this.delHeroHandler);
         this.ui.infoPane.addEventListener("showBossInfo",this.showBossInfo_Handler);
         this.ui.infoPane.addEventListener("startPK",this.startPK_Handler);
         this.ui.infoPane.addEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
         this.ui.formationPane.formationBench.addEventListener("benchHeroFormation",this.underFormation_Handler);
         this.ui.raidersPane.addEventListener(RaidersPaneOfTowerFight.PLAY_BATTLE_RECORD,this.playBattleRecordHandler);
         this.ui.formationPane.heroPanel.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
         this.ui.formationPane.heroPanel.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
         this.ui.infoPane.monsterInfoMC.skipMovieCB.addEventListener(MouseEvent.CLICK,this.skipMovie_Handler);
         if(this.npcChoosePannel)
         {
            this.npcChoosePannel.addEventListener("addHeroFormation",this.addHeroToFormation_Handler);
            this.npcChoosePannel.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.npcChoosePannel.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.npcChoosePannel.addEventListener("showBossInfo",this.showBossInfo_Handler);
         }
      }
      
      private function delHeroHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         this.ui.formationPane.formationBench.updateBench(0);
      }
      
      private function removeHandler() : void
      {
         if(this.ui)
         {
            this.ui.formationPane.formationGroup.removeEventListener("addNPCHero",this.addHeroToFormation_Handler);
            this.ui.formationPane.formationsIconList.removeEventListener("upFormationGrade",this.upFormationGrade_Handler);
            this.ui.formationPane.formationsIconList.removeEventListener("useFormation",this.useFormation_Handler);
            this.ui.formationPane.heroPanel.removeEventListener("underHeroFormation",this.underFormation_Handler);
            this.ui.formationPane.formationGroup.removeEventListener("underHeroFormation",this.underFormation_Handler);
            this.ui.formationPane.formationGroup.removeEventListener("addHeroFormation",this.addHeroToFormation_Handler);
            this.ui.formationPane.formationGroup.removeEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
            this.ui.formationPane.formationsIconList.removeEventListener("selectedFormationChange",this.selectedFormationChange_Handler);
            this.ui.infoPane.removeEventListener("showBossInfo",this.showBossInfo_Handler);
            this.ui.infoPane.removeEventListener("startPK",this.startPK_Handler);
            this.ui.infoPane.removeEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
            this.ui.raidersPane.removeEventListener(RaidersPaneOfTowerFight.PLAY_BATTLE_RECORD,this.playBattleRecordHandler);
            this.ui.formationPane.formationBench.removeEventListener("benchHeroFormation",this.underFormation_Handler);
            this.ui.formationPane.heroPanel.removeEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.ui.formationPane.heroPanel.removeEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.ui.infoPane.monsterInfoMC.skipMovieCB.removeEventListener(MouseEvent.CLICK,this.skipMovie_Handler);
         }
         if(this.npcChoosePannel)
         {
            this.npcChoosePannel.removeEventListener("addHeroFormation",this.addHeroToFormation_Handler);
            this.npcChoosePannel.removeEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
            this.npcChoosePannel.removeEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
            this.npcChoosePannel.removeEventListener("showBossInfo",this.showBossInfo_Handler);
         }
      }
      
      private function startPK_Handler(param1:Event) : void
      {
         var _loc3_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:uint = 0;
         var _loc10_:String = null;
         this.clickOK = true;
         var _loc2_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         if(_loc2_)
         {
            if(!_loc2_.towerData.canEnterBigLevel(uint(this.smallLevelData.bigLevelid)))
            {
               return;
            }
         }
         if(_loc2_.towerData.challenge_left_num <= 0)
         {
            _loc8_ = int(_loc2_.towerData.buyNumCostInfo.getGoldCostWithNum(_loc2_.towerData.buy_challenge_times + 1));
            _loc9_ = _loc2_.towerData.MaxValue;
            if(_loc8_ > _loc9_)
            {
               _loc8_ = int(_loc9_);
            }
            if(_loc2_.towerData.leftBuyBattleTimeNum > 0)
            {
               if(_loc8_ <= MainData.getInstance().userData.gold_num)
               {
                  _loc10_ = StringUtil.substitute(Globalization.getString("towerfight.6"),_loc8_);
                  PopUpCenter.confirmWin(_loc10_,this.chooseGoldRefresh,null,0,true);
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("towerfight.7"),
                     "textFormat":TextFormatLib.format_0xff0000_12px
                  });
               }
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("towerfight.57"),
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
            }
            return;
         }
         var _loc4_:FormationData = this.smallLevelData.getFormationdata(this.currentSelectedFormationid);
         _loc3_ = _loc4_.heroList;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         while(_loc6_ < _loc3_.length)
         {
            if(_loc3_[_loc6_] != 0)
            {
               _loc5_++;
            }
            _loc6_++;
         }
         if(_loc5_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("towerfight.8"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
            return;
         }
         var _loc7_:RequestFightADT = new RequestFightADT();
         if(this.isNPC)
         {
            if(this.smallLevelData.npcMaxUse < _loc5_)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("towerfight.9"),
                  "textFormat":TextFormatLib.format_0xff0000_12px
               });
               return;
            }
            _loc7_.isNPC = true;
            _loc7_.targetid = uint(this.smallLevelData.id);
            _loc7_.bigLevelid = uint(this.smallLevelData.bigLevelid);
            _loc7_.heroes = _loc3_;
            _loc7_.formationid = _loc4_.formationID;
         }
         else
         {
            _loc7_.targetid = uint(this.smallLevelData.id);
            _loc7_.bigLevelid = uint(this.smallLevelData.bigLevelid);
         }
         _loc7_.passed = this.smallLevelData.isPassed;
         if(this.smallLevelData.canSkipMovie && this.skinMovie)
         {
            _loc7_.skipMovie = true;
         }
         this.sendNotification(TowerFightNotifications.TOWER_FIGHT_ATTACK,_loc7_);
         this.sendNotification(TowerFightNotifications.REMOVE_TOWER_FIGHT_CHOOSE_PANNEL);
      }
      
      private function chooseGoldRefresh() : void
      {
         var _loc1_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         var _loc2_:uint = _loc1_.towerData.buyNumCostInfo.getGoldCostWithNum(_loc1_.towerData.buy_challenge_times + 1);
         var _loc3_:uint = _loc1_.towerData.MaxValue;
         if(_loc2_ > _loc3_)
         {
            _loc2_ = _loc3_;
         }
         var _loc4_:RequestAddTowerFightTime = new RequestAddTowerFightTime();
         _loc4_.bellyCost = _loc1_.towerData.buyNumCostInfo.getBellyCostWithNum(_loc1_.towerData.buy_challenge_times + 1);
         _loc4_.goldCost = _loc1_.towerData.buyNumCostInfo.getGoldCostWithNum(_loc1_.towerData.buy_challenge_times + 1);
         if(MainData.getInstance().userData.gold_num >= _loc2_)
         {
            _loc1_.requestAddTowerFightTime(_loc4_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("towerfight.10"),
               "textFormat":TextFormatLib.format_0xff0000_12px
            });
         }
      }
      
      private function skipMovie_Handler(param1:Event) : void
      {
         this.skinMovie = this.ui.infoPane.monsterInfoMC.skipMovieCB.isCheck;
      }
      
      private function playBattleRecordHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.data);
      }
      
      public function get currentSelectedFormationid() : int
      {
         var _loc1_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         if(_loc1_ <= 0)
         {
            _loc1_ = int(MainData.getInstance().userData.cur_formation);
         }
         return _loc1_;
      }
      
      public function get currentSelectedFormation() : FormationData
      {
         return this.smallLevelData.getFormationdata(this.currentSelectedFormationid);
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         var _loc3_:FormationData = null;
         var _loc2_:int = this.currentSelectedFormationid;
         if(this.isNPC)
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            this.refreshNPCSelectedState();
         }
         else
         {
            _loc3_ = this.smallLevelData.getFormationdata(_loc2_);
            this.ui.formationPane.formationGroup.setData(_loc3_);
         }
      }
      
      private function startDragHandler(param1:Event) : void
      {
         this.ui.formationPane.formationGroup.setDragState();
      }
      
      private function showBossInfo_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(this.bossInfoPane)
         {
            PopUpCenter.removePopUp(BossInfoPaneOfTowerFight.NAME);
            this.bossInfoPane = null;
         }
         this.bossInfoPane = this.bossInfoPane || new BossInfoPaneOfTowerFight();
         var _loc3_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc3_.htid = _loc2_;
         var _loc4_:NPCHeroData = this.indexNPCData(_loc2_);
         if(_loc4_)
         {
            _loc3_.killSkill.id = _loc4_.skill;
         }
         var _loc5_:HeroGiftInfoADT = new HeroGiftInfoADT();
         _loc5_.ini(_loc2_,HeroDataUtil.getHeroLevel(_loc2_));
         var _loc6_:Array = [];
         if(_loc3_.nomalSkill.id != 0)
         {
            _loc6_.push(_loc3_.nomalSkill);
         }
         if(_loc3_.killSkill.id != 0)
         {
            _loc6_.push(_loc3_.killSkill);
         }
         this.bossInfoPane.setData(_loc2_,HeroDataUtil.indexHeroNameBytid(_loc2_),HeroDataUtil.indexHeroLevel(_loc2_),HeroDataUtil.indexHeroDesc(_loc2_),_loc6_,HeroDataUtil.indexHeroDevilApple(_loc2_),_loc5_);
         PopUpCenter.addPopUp(BossInfoPaneOfTowerFight.NAME,this.bossInfoPane,true);
      }
      
      private function upFormationGrade_Handler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_FORMATION_INCREASELV,param1.data,CommandsType.TOWER_FIGHT_FORMATION);
      }
      
      private function selectedFormationChange_Handler(param1:DataEvent) : void
      {
         this.freshFormationDetailInfoLayout(int(param1.data));
         this.refreshNPCSelectedState();
         this.ui.formationPane.formationBench.addSp();
         this.ui.formationPane.formationBench.fid = int(param1.data);
         var _loc2_:int = int(MainData.getInstance().ownFormationsData.benchId[int(param1.data)]);
         if(_loc2_ == 0)
         {
            this.ui.formationPane.formationBench.delHeroBench();
         }
         else
         {
            this.ui.formationPane.formationBench.heroIntoBattle(_loc2_);
         }
      }
      
      private function addNPCToFormation_handle(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc8_:String = null;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         var _loc2_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         var _loc4_:int = int(param1.data.split("_")[0]);
         _loc3_ = this.currentSelectedFormation.heroList;
         var _loc5_:int = int(param1.data.split("_")[1]);
         var _loc6_:uint = 0;
         _loc6_ = 0;
         while(_loc6_ < _loc3_.length)
         {
            if(_loc3_[_loc6_] == _loc5_)
            {
               break;
            }
            _loc6_++;
         }
         if(_loc6_ == _loc4_)
         {
            return;
         }
         _loc8_ = _loc3_[_loc4_];
         if(_loc6_ < _loc3_.length)
         {
            _loc3_[_loc6_] = _loc8_;
         }
         _loc3_[_loc4_] = _loc5_;
         var _loc7_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc7_)
         {
            _loc9_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc9_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc10_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc10_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
      }
      
      private function checkTip() : void
      {
         var _loc1_:uint = 0;
         var _loc2_:Array = this.currentSelectedFormation.heroList;
         var _loc3_:uint = _loc2_.length;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            if(int(_loc2_[_loc4_]) > 0)
            {
               _loc1_++;
            }
            _loc4_++;
         }
         if(_loc1_ == 5)
         {
            DisplayHelper.removeFromStage(this.tip);
            this.ui.addChild(this.tip);
            this.tip.x = this.ui.tabBar.getChildAt(0).x - 76;
            this.tip.y = this.ui.tabBar.getChildAt(0).y + 23;
         }
         else
         {
            DisplayHelper.removeFromStage(this.tip);
         }
      }
      
      private function addHeroToFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc9_:String = null;
         var _loc10_:Array = null;
         var _loc11_:Array = null;
         var _loc2_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         var _loc4_:int = int(param1.data.split("_")[0]);
         _loc3_ = this.currentSelectedFormation.heroList;
         if(!this.isNPC && this.isRoleHero(_loc3_[_loc4_]))
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc5_:int = int(param1.data.split("_")[1]);
         var _loc6_:int = int(MainData.getInstance().ownFormationsData.benchId[_loc2_]);
         if(_loc5_ == _loc6_)
         {
            _loc6_ = 0;
         }
         var _loc7_:uint = 0;
         _loc7_ = 0;
         while(_loc7_ < _loc3_.length)
         {
            if(_loc3_[_loc7_] == _loc5_)
            {
               break;
            }
            _loc7_++;
         }
         if(_loc7_ == _loc4_)
         {
            return;
         }
         _loc9_ = _loc3_[_loc4_];
         if(_loc7_ < _loc3_.length)
         {
            _loc3_[_loc7_] = _loc9_;
         }
         _loc3_[_loc4_] = _loc5_;
         var _loc8_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc8_)
         {
            _loc10_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc10_,
               "benchId":_loc6_
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc11_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            if(!this.isRoleHero(_loc11_[_loc4_]))
            {
               if(this.isNpcHero(_loc5_))
               {
                  if(int(_loc11_[_loc4_]) != 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("houseDecoration.17"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                  }
                  _loc11_[_loc4_] = 0;
               }
            }
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc11_,
               "benchId":_loc6_
            },CommandsType.COPY_FORMATION);
         }
         if(this.isNPC)
         {
            this.refreshNPCSelectedState();
         }
         this.checkTip();
      }
      
      public function isNpcHero(param1:*) : Boolean
      {
         var _loc2_:Vector.<uint> = MainData.getInstance().groupData.idList;
         if(_loc2_.indexOf(param1) == -1)
         {
            return true;
         }
         return false;
      }
      
      private function SpliteNPC(param1:FormationData) : Array
      {
         var _loc6_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = param1.heroList;
         var _loc4_:Vector.<uint> = MainData.getInstance().groupData.idList;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = int(_loc3_[_loc5_]);
            if(_loc4_.indexOf(_loc6_) >= 0)
            {
               _loc2_.push(_loc6_);
            }
            else
            {
               _loc2_.push(0);
            }
            _loc5_++;
         }
         return _loc2_;
      }
      
      private function needSendToServer(param1:FormationData) : Boolean
      {
         var _loc8_:int = 0;
         var _loc2_:Array = [];
         var _loc3_:Array = param1.heroList;
         var _loc4_:Vector.<uint> = MainData.getInstance().groupData.idList;
         var _loc5_:uint = uint(MainData.getInstance().groupData.roleModle.hid);
         var _loc6_:Boolean = false;
         var _loc7_:int = 0;
         while(_loc7_ < _loc3_.length)
         {
            _loc8_ = int(_loc3_[_loc7_]);
            if(_loc8_ > 0 && _loc4_.indexOf(_loc8_) < 0)
            {
               _loc2_.push(_loc8_);
            }
            if(_loc5_ == _loc8_)
            {
               _loc6_ = true;
            }
            _loc7_++;
         }
         if(_loc2_.length > 0 || !_loc6_)
         {
            return false;
         }
         return true;
      }
      
      public function underBenchHeroFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         param1.stopImmediatePropagation();
         if(!this.isNPC && this.isRoleHero(int(param1.data)))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         _loc3_ = this.currentSelectedFormation.heroList;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] == param1.data)
            {
               _loc3_[_loc4_] = 0;
               break;
            }
            _loc4_++;
         }
         var _loc5_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc5_)
         {
            _loc6_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc6_,
               "benchId":0
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc7_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc7_,
               "benchId":0
            },CommandsType.COPY_FORMATION);
         }
         if(this.isNPC)
         {
            this.refreshNPCSelectedState();
         }
         this.checkTip();
      }
      
      public function underHeroFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         param1.stopImmediatePropagation();
         if(!this.isNPC && this.isRoleHero(int(param1.data)))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         _loc3_ = this.currentSelectedFormation.heroList;
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] == param1.data)
            {
               _loc3_[_loc4_] = 0;
               break;
            }
            _loc4_++;
         }
         var _loc5_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc5_)
         {
            _loc6_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc6_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc7_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc7_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
         if(this.isNPC)
         {
            this.refreshNPCSelectedState();
         }
         this.checkTip();
      }
      
      private function underFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:Array = null;
         param1.stopImmediatePropagation();
         if(!this.isNPC && this.isRoleHero(int(param1.data)))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:int = this.ui.formationPane.formationsIconList.selectedFormationID;
         _loc3_ = this.currentSelectedFormation.heroList;
         _loc4_ = 0;
         while(_loc4_ < _loc3_.length)
         {
            if(_loc3_[_loc4_] == param1.data)
            {
               _loc3_[_loc4_] = 0;
               break;
            }
            _loc4_++;
         }
         var _loc5_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc5_)
         {
            _loc6_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc6_,
               "benchId":int(param1.data)
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc7_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            _loc4_ = 0;
            while(_loc4_ < _loc7_.length)
            {
               if(_loc7_[_loc4_] == param1.data)
               {
                  _loc7_[_loc4_] = 0;
                  break;
               }
               _loc4_++;
            }
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc7_,
               "benchId":int(param1.data)
            },CommandsType.COPY_FORMATION);
         }
         if(this.isNPC)
         {
            this.refreshNPCSelectedState();
         }
         this.checkTip();
      }
      
      private function updateHeroFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc9_:Array = null;
         var _loc10_:Array = null;
         param1.stopImmediatePropagation();
         var _loc2_:int = this.currentSelectedFormationid;
         var _loc4_:int = int(param1.data.split("_")[0]);
         var _loc5_:int = int(param1.data.split("_")[1]);
         _loc3_ = this.currentSelectedFormation.heroList;
         var _loc6_:int = int(_loc3_[_loc4_]);
         var _loc7_:int = int(_loc3_[_loc5_]);
         _loc3_[_loc5_] = _loc6_;
         _loc3_[_loc4_] = _loc7_;
         var _loc8_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(!this.isNPC || _loc8_)
         {
            this.ui.formationPane.setCurFormationDetailInfo(this.currentSelectedFormation);
            this.ui.formationPane.setHeroListData(MainData.getInstance().groupData.list);
            _loc9_ = this.SpliteNPC(this.currentSelectedFormation);
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc9_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_,false);
            _loc10_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_).heroList.slice();
            sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
               "fid":_loc2_,
               "formations":_loc10_,
               "benchId":MainData.getInstance().ownFormationsData.benchId[_loc2_]
            },CommandsType.COPY_FORMATION);
         }
         if(this.isNPC)
         {
            this.refreshNPCSelectedState(_loc3_);
         }
      }
      
      private function useFormation_Handler(param1:DataEvent) : void
      {
         var _loc2_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         var _loc3_:FormationDataOfTowerFight = _loc2_.formationdata;
         _loc3_.setToByid(int(param1.data));
         var _loc4_:int = int(param1.data);
         var _loc5_:Array = this.currentSelectedFormation.heroList;
         var _loc6_:Array = this.SpliteNPC(this.currentSelectedFormation);
         if(this.isNPC)
         {
            this.refreshNPCSelectedState(this.currentSelectedFormation.heroList);
         }
         var _loc7_:Boolean = this.needSendToServer(this.currentSelectedFormation);
         if(_loc7_)
         {
            sendNotification(NoticeConst.CS_FORMATION_USE,{
               "fid":param1.data,
               "formations":_loc6_
            },CommandsType.COPY_FORMATION);
         }
         this.ui.infoPane.setHeroFormationInfo(this.currentSelectedFormation);
         CopyFormationIconListOfTowerFight(this.ui.formationPane.formationsIconList).setCurFormation(int(param1.data));
      }
      
      private function freshFormationDetailInfoLayout(param1:int, param2:Boolean = true) : void
      {
         var _loc3_:FormationData = null;
         _loc3_ = this.currentSelectedFormation;
         if(_loc3_ != null)
         {
            this.ui.formationPane.setCurFormationDetailInfo(_loc3_);
            this.ui.formationPane.heroPanel.addIconForFormationHero(_loc3_.heroList,this.currentSelectedFormationid);
         }
         this.ui.infoPane.setHeroFormationInfo(_loc3_);
      }
      
      public function setFormationInfo() : void
      {
      }
      
      public function isRoleHero(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.hid);
         if(_loc2_ == param1)
         {
            return true;
         }
         return false;
      }
      
      private function refershNPCListUI() : void
      {
      }
      
      private function hideNPCListUI() : void
      {
      }
      
      private function get ui() : MonsterInfoWinOfTowerFight
      {
         return this.viewComponent as MonsterInfoWinOfTowerFight;
      }
   }
}

