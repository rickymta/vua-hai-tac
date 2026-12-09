package copy.mediator
{
   import copy.components.CopyFormationIconList;
   import copy.components.CopyHeroPanel;
   import copy.config.CopyConfig;
   import copy.proxy.*;
   import copy.view.BossInfoPane;
   import copy.view.CopyFormationPane;
   import copy.view.MonsterInfoWin;
   import copy.view.RaidersPane;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.formation.FormationData;
   import game.data.formation.FormationManager;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailDataForWatch;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.skill.HeroSkillInfoADT;
   import game.modules.formation.commands.CommandsType;
   import game.modules.guide.view.GuideArrow;
   import game.modules.seeObjectInfo.command.OtherHeroGiftInfoADT;
   import game.modules.vassal.proxy.ConquerVassalProxy;
   import game.modules.world.view.tips.MobilityTipsWindow;
   import game.mvc.NoticeConst;
   import game.xmlParsers.copy.Army;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.PersonSlot;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class MonsterInfoWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "MonsterInfoWinMediator";
      
      public static var isNPC:Boolean = false;
      
      private var _ui:MonsterInfoWin;
      
      private var bossInfoPane:BossInfoPane;
      
      public function MonsterInfoWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._ui = param1 as MonsterInfoWin;
         this._ui.showHander = this.showHander;
         this._ui.closeHander = this.closeHandler;
         this._ui.formationPane.formationsIconList.addEventListener("upFormationGrade",this.upFormationGrade_Handler);
         this._ui.formationPane.formationsIconList.addEventListener("useFormation",this.useFormation_Handler);
         this._ui.formationPane.heroPanel.addEventListener("underHeroFormation",this.underFormation_Handler);
         this._ui.formationPane.formationGroup.addEventListener("underHeroFormation",this.underFormation_Handler);
         this._ui.formationPane.formationGroup.addEventListener("addHeroFormation",this.addHeroToFormation_Handler);
         this._ui.formationPane.formationGroup.addEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
         this._ui.formationPane.formationsIconList.addEventListener("selectedFormationChange",this.selectedFormationChange_Handler);
         this._ui.infoPane.addEventListener("showBossInfo",this.showBossInfo_Handler);
         this._ui.infoPane.addEventListener("startPK",this.startPK_Handler);
         this._ui.infoPane.addEventListener("updateHeroFormation",this.updateHeroFormation_Handler);
         this._ui.formationPane.formationsIconList.addEventListener("updateSelectedFormationID",this.updateSelectedFormationID_Handler);
         this._ui.formationPane.heroPanel.addEventListener("delHeroBench",this.delHeroBench_Handler);
         this._ui.formationPane.mySubstitutionIcon.perSonHero.addEventListener("underFormatHeroFormation",this.underFormatHeroFormationBench_Handler);
         this._ui.raidersPane.addEventListener(RaidersPane.PLAY_BATTLE_RECORD,this.playBattleRecordHandler);
         this._ui.formationPane.heroPanel.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
         this._ui.formationPane.heroPanel.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
         this._ui.formationPane.mySubstitutionIcon.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
         this._ui.formationPane.mySubstitutionIcon.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
         this._ui.infoPane.monsterInfoMC.skipMovieCB.addEventListener(MouseEvent.CLICK,this.skipMovie_Handler);
      }
      
      private function skipMovie_Handler(param1:Event) : void
      {
         CopyManager.skipMovie = !CopyManager.skipMovie;
      }
      
      private function playBattleRecordHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_PLAY_BATTLE_RECORD,param1.data);
      }
      
      private function checkOpenSwitchEnum() : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step4))
         {
            this._ui.openSwithEnum4();
            CopyFormationIconList(this._ui.formationPane.formationsIconList).upgrade = MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step38);
         }
      }
      
      private function closeHandler() : void
      {
         this.bossInfoPane && PopUpCenter.disposeWindow(this.bossInfoPane);
         this.bossInfoPane = null;
         MainData.getInstance().userData.unBindSetter("cur_formation",this.setCurFormation);
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         var _loc4_:FormationData = null;
         var _loc2_:int = this._ui.formationPane.formationsIconList.selectedFormationID;
         var _loc3_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         if(isNPC)
         {
            this.freshFormationDetailInfoLayout(_loc2_);
         }
         else
         {
            _loc4_ = MainData.getInstance().ownFormationsData.getFormationDataByID(_loc2_);
            this._ui.formationPane.formationGroup.setData(_loc4_);
         }
      }
      
      private function startDragHandler(param1:Event) : void
      {
         this._ui.formationPane.formationGroup.setDragState();
      }
      
      private function showHander(param1:*) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step4))
         {
            sendNotification(NoticeConst.CS_COPY_REPLAYLIST,param1);
         }
         var _loc2_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         _loc2_.armyID = param1;
         var _loc3_:Army = _loc2_.getArmy();
         this._ui.title = "LV." + _loc3_.level + "  " + _loc3_.name;
         var _loc4_:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         if(Config.battelDebug == true || Boolean(_loc3_.defeated) && Boolean(_loc4_.getCopyCanSkipMovie()))
         {
            this._ui.infoPane.monsterInfoMC.skipMovieCB.visible = true;
            this.getProxy().canSkipMovie = true;
         }
         else
         {
            this._ui.infoPane.monsterInfoMC.skipMovieCB.visible = false;
            this.getProxy().canSkipMovie = false;
         }
         if(_loc3_.maxNum == 0)
         {
            this._ui.infoPane.monsterInfoMC.btn_forcePK.visible = false;
            this._ui.infoPane.monsterInfoMC.btn_startPK.enabled = true;
         }
         else
         {
            _loc3_.currentNum = _loc3_.maxNum - _loc2_.serverDefeat;
            if(_loc2_.userDefeat)
            {
               this._ui.infoPane.monsterInfoMC.btn_forcePK.visible = false;
               this._ui.infoPane.monsterInfoMC.btn_startPK.enabled = true;
            }
            else if(_loc2_.serverDefeat < _loc3_.maxNum)
            {
               this._ui.infoPane.monsterInfoMC.btn_forcePK.visible = false;
               this._ui.infoPane.monsterInfoMC.btn_startPK.enabled = true;
            }
            else
            {
               this._ui.infoPane.monsterInfoMC.btn_forcePK.visible = true;
               this._ui.infoPane.monsterInfoMC.btn_startPK.enabled = false;
            }
         }
         this.checkOpenSwitchEnum();
         checkDataAvialable(this.onDataChecked);
      }
      
      private function onDataChecked() : void
      {
         var _loc1_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         this._ui.infoPane.setBossData(_loc1_.getArmy());
         this._ui.infoPane.monsterInfoMC.btn_startPK.visible = true;
         isNPC = _loc1_.isNPCArmy();
         if(_loc1_.isNPCArmy())
         {
            NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).formationList = _loc1_.getArmy().npcFormID;
         }
         var _loc2_:String = FormationManager.getFormationBaseInfoByID(_loc1_.getMonstersquad().formID).name;
         this._ui.infoPane.setBossFormationInfo(_loc1_.getMonstersquad().monsterID,_loc2_);
         this.freshHeroGroupData();
         MainData.getInstance().userData.bindSetter("cur_formation",this.setCurFormation);
         this.freshFormationsData();
         if(CopyConfig.copyType == CopyConfig.ELITE)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,facade.retrieveMediator(EliteCopyMapMediator.NAME).getViewComponent().map);
         }
         else if(CopyConfig.copyType == CopyConfig.HERO)
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,facade.retrieveMediator(HeroCopyMapMediator.NAME).getViewComponent().map);
         }
         else
         {
            sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,facade.retrieveMediator(CopyMapMediator.NAME).getViewComponent().map);
         }
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         if(_loc1_.needGuide())
         {
            sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.RIGHT,viewComponent,Globalization.getString("copy.36"),[490,410]]);
         }
      }
      
      private function startPK_Handler(param1:Event) : void
      {
         var _loc8_:EliteCopyInfoProxy = null;
         var _loc9_:EliteCopyChooserProxy = null;
         var _loc10_:HeroCopyInfoProxy = null;
         var _loc11_:HeroCopyChooserProxy = null;
         var _loc12_:String = null;
         var _loc2_:UseFormationProxy = facade.retrieveProxy(UseFormationProxy.NAME) as UseFormationProxy;
         if(!_loc2_.curFormationHasHero())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.37"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_center
            });
            return;
         }
         var _loc3_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         var _loc4_:ConquerVassalProxy = facade.retrieveProxy(ConquerVassalProxy.NAME) as ConquerVassalProxy;
         if(CopyConfig.copyType == CopyConfig.NORMAL && !_loc4_.formationHeroHasEnoughBloodPackage())
         {
            sendNotification(NoticeConst.BLOOD_OVER);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.38"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_center
            });
            return;
         }
         if(_loc4_.getUserExecution() < _loc3_.getArmy().mobilityCost && MainData.getInstance().userData.copy_execution == 0)
         {
            PopUpCenter.addPopUp(Guid.getUID(),new MobilityTipsWindow(),true,true);
            return;
         }
         if(CopyConfig.copyType == CopyConfig.ELITE)
         {
            _loc8_ = facade.retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
            if(_loc8_.coins <= 0)
            {
               _loc9_ = facade.retrieveProxy(EliteCopyChooserProxy.NAME) as EliteCopyChooserProxy;
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.40"),_loc9_.getBuyCoinGold()),this.buyFailTimeAndAttack,null,0,true);
               return;
            }
         }
         else if(CopyConfig.copyType == CopyConfig.HERO)
         {
            _loc10_ = facade.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
            _loc11_ = facade.retrieveProxy(HeroCopyChooserProxy.NAME) as HeroCopyChooserProxy;
            _loc12_ = HeroDataUtil.indexHeroNameBytid(CopyManager.getHeroCopy(_loc11_.currentHeroCopyID).hidRequired);
            if(!_loc2_.isHeroInFormation(_loc11_.requiredHero))
            {
               PopUpCenter.alertWin(StringUtil.substitute(Globalization.getString("heroCopy.3"),_loc12_),null,null,true).label.setTextFormat(TextFormatLib.format_0x00FF00_12px,1,_loc12_.length + 1);
               return;
            }
            if(_loc10_.coins <= 0)
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("copy.40"),_loc10_.getBuyCoinGold()),this.buyFailTimeAndAttack,null,0,true);
               return;
            }
         }
         var _loc5_:AbstractCopyInfoProxy = this.getProxy();
         var _loc6_:String = _loc5_.checkArmyCanAttackable(_loc3_.getArmy().id);
         if(_loc6_ != "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("copy.41"),_loc6_),
               "textFormat":TextFormatLib.format_0xFF0000_12px_center
            });
            return;
         }
         if(MainData.getInstance().userData.fight_cdtime > TimeManager.getInstance().getTime() / 1000)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("copy.42"),
               "textFormat":TextFormatLib.format_0xFF0000_12px_center
            });
            return;
         }
         if(!_loc3_.getArmy().visited)
         {
            _loc3_.getArmy().visited = true;
            if(_loc3_.getArmy().clickTalkID)
            {
               sendNotification(NoticeConst.START_TALK,_loc3_.getArmy().clickTalkID);
            }
         }
         var _loc7_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         if(isNPC)
         {
            if(_loc7_.isFullBySquadID(_loc7_.cur_formation))
            {
               sendNotification(NoticeConst.CS_COPY_BATTLE,[_loc5_.copyID,_loc3_.armyID,_loc7_.cur_formation,_loc7_.getFormationDataBySquadID(_loc7_.cur_formation).heroList]);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copy.43"),
                  "textForamt":TextFormatLib.format_0xFF0000_12px_center
               });
            }
         }
         else if(CopyConfig.copyType == CopyConfig.ELITE)
         {
            sendNotification(NoticeConst.CS_Elite_COPY_BATTLE,[_loc3_.armyID]);
         }
         else if(CopyConfig.copyType == CopyConfig.HERO)
         {
            sendNotification(NoticeConst.CS_HERO_COPY_BATTLE,[_loc3_.armyID]);
         }
         else
         {
            sendNotification(NoticeConst.CS_COPY_BATTLE,[_loc5_.copyID,_loc3_.armyID]);
         }
      }
      
      private function buyFailTimeAndAttack() : void
      {
         var _loc1_:EliteCopyInfoProxy = null;
         var _loc2_:HeroCopyInfoProxy = null;
         if(CopyConfig.copyType == CopyConfig.ELITE)
         {
            _loc1_ = this.getProxy() as EliteCopyInfoProxy;
            _loc1_.addCoin(true);
         }
         else if(CopyConfig.copyType == CopyConfig.HERO)
         {
            _loc2_ = this.getProxy() as HeroCopyInfoProxy;
            _loc2_.addCoin(true);
         }
      }
      
      private function showBossInfo_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         this.bossInfoPane = this.bossInfoPane || new BossInfoPane();
         var _loc3_:HeroSkillInfoADT = new HeroSkillInfoADT();
         _loc3_.htid = _loc2_;
         var _loc4_:HeroDetailDataForWatch = new HeroDetailDataForWatch({"htid":_loc2_});
         var _loc5_:OtherHeroGiftInfoADT = _loc4_.giftProperty;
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
         PopUpCenter.addPopUp(BossInfoPane.NAME,this.bossInfoPane,true);
      }
      
      private function upFormationGrade_Handler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_FORMATION_INCREASELV,param1.data,CommandsType.COPY_FORMATION);
      }
      
      private function selectedFormationChange_Handler(param1:DataEvent) : void
      {
         this.freshFormationDetailInfoLayout(int(param1.data));
      }
      
      private function addHeroToFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc8_:String = null;
         var _loc2_:int = CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID;
         var _loc4_:int = int(param1.data.split("_")[0]);
         if(isNPC)
         {
            _loc3_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).getFormationDataBySquadID(_loc2_).heroList;
         }
         else
         {
            _loc3_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
         }
         var _loc5_:int = int(param1.data.split("_")[1]);
         var _loc6_:int = 0;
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
         else if(this.isUserHero(int(_loc8_)))
         {
            return;
         }
         _loc3_[_loc4_] = _loc5_;
         var _loc7_:int = int(MainData.getInstance().ownFormationsData.benchId[_loc2_]);
         if(!isNPC)
         {
            param1.data = param1.data.split("_")[1];
            if(_loc7_ == int(param1.data))
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc3_,
                  "benchId":0
               },CommandsType.COPY_FORMATION);
            }
            else
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc3_,
                  "benchId":_loc7_
               },CommandsType.COPY_FORMATION);
            }
            this._ui.formationPane.mySubstitutionIcon.delHeroFormat_Handler(param1);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_);
         }
      }
      
      private function underFormation_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         param1.stopImmediatePropagation();
         if(this.isUserHero(int(param1.data)))
         {
            return;
         }
         var _loc2_:int = CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID;
         if(isNPC)
         {
            _loc3_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).getFormationDataBySquadID(_loc2_).heroList;
         }
         else
         {
            _loc3_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
         }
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
         var _loc5_:int = int(MainData.getInstance().ownFormationsData.benchId[_loc2_]);
         if(!isNPC)
         {
            if(_loc5_ == int(param1.data))
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc3_,
                  "benchId":0
               },CommandsType.COPY_FORMATION);
            }
            else
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc3_,
                  "benchId":_loc5_
               },CommandsType.COPY_FORMATION);
            }
            this._ui.formationPane.mySubstitutionIcon.delHeroFormat_Handler(param1);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_);
         }
      }
      
      private function updateHeroFormation_Handler(param1:DataEvent) : void
      {
         var _loc4_:Array = null;
         var _loc10_:Array = null;
         param1.stopImmediatePropagation();
         var _loc2_:int = CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID;
         var _loc3_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         var _loc5_:int = int(param1.data.split("_")[0]);
         var _loc6_:int = int(param1.data.split("_")[1]);
         if(isNPC)
         {
            _loc10_ = _loc3_.getNPCPosesBysquadID(_loc2_);
            if(_loc10_.indexOf(_loc6_) != -1)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("copy.44"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            _loc4_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).getFormationDataBySquadID(_loc2_).heroList;
         }
         else
         {
            _loc4_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
         }
         var _loc7_:int = int(_loc4_[_loc5_]);
         var _loc8_:int = int(_loc4_[_loc6_]);
         _loc4_[_loc6_] = _loc7_;
         _loc4_[_loc5_] = _loc8_;
         var _loc9_:int = int(MainData.getInstance().ownFormationsData.benchId[_loc2_]);
         if(!isNPC)
         {
            if(_loc9_ == int(param1.data.split("_")[1]))
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc4_,
                  "benchId":0
               },CommandsType.COPY_FORMATION);
            }
            else
            {
               sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
                  "fid":_loc2_,
                  "formations":_loc4_,
                  "benchId":_loc9_
               },CommandsType.COPY_FORMATION);
            }
            this._ui.formationPane.mySubstitutionIcon.delHeroFormat_Handler(param1);
         }
         else
         {
            this.freshFormationDetailInfoLayout(_loc2_);
         }
      }
      
      private function updateSelectedFormationID_Handler(param1:DataEvent) : void
      {
         this._ui.formationPane.mySubstitutionIcon.selectedFormationUpdate(param1.data);
      }
      
      private function delHeroBench_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         this._ui.formationPane.mySubstitutionIcon.delHeroFormat_Handler(param1);
         this.freshFormationDetailInfoLayout(CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID);
         var _loc2_:int = CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID;
         var _loc4_:int = int(param1.data.split("_")[0]);
         if(isNPC)
         {
            _loc3_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).getFormationDataBySquadID(_loc2_).heroList;
         }
         else
         {
            _loc3_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
         }
         sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
            "fid":_loc2_,
            "formations":_loc3_,
            "benchId":0
         },CommandsType.COPY_FORMATION);
      }
      
      private function underFormatHeroFormationBench_Handler(param1:DataEvent) : void
      {
         var _loc3_:Array = null;
         this._ui.formationPane.mySubstitutionIcon.delHeroFormat_Handler(param1);
         this.freshFormationDetailInfoLayout(CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID);
         var _loc2_:int = CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID;
         var _loc4_:int = int(param1.data.split("_")[0]);
         if(isNPC)
         {
            _loc3_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).getFormationDataBySquadID(_loc2_).heroList;
         }
         else
         {
            _loc3_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
         }
         sendNotification(NoticeConst.CS_FORMATION_UPDATE,{
            "fid":_loc2_,
            "formations":_loc3_,
            "benchId":0
         },CommandsType.COPY_FORMATION);
      }
      
      private function useFormation_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         if(isNPC)
         {
            NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME)).cur_formation = int(param1.data);
            this.setCurFormation(int(param1.data));
         }
         else
         {
            _loc2_ = int(param1.data);
            _loc3_ = UseFormationProxy(facade.retrieveProxy(UseFormationProxy.NAME)).getFormationHeroListByFid(_loc2_);
            sendNotification(NoticeConst.CS_FORMATION_USE,{
               "fid":param1.data,
               "formations":_loc3_
            },CommandsType.COPY_FORMATION);
         }
      }
      
      private function setCurFormation(param1:int) : void
      {
         var _loc4_:String = null;
         CopyFormationIconList(this._ui.formationPane.formationsIconList).setCurFormation(param1);
         var _loc2_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         var _loc3_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         if(isNPC)
         {
            _loc4_ = _loc3_.getFormationDataBySquadID(_loc3_.cur_formation).name;
            this._ui.infoPane.setNPCHeroFormationInfo(_loc3_.getFormationDataBySquadID(_loc3_.cur_formation),_loc3_.getNPCPosesBysquadID(_loc3_.cur_formation),_loc3_.getCanUsePosesBysquadID(_loc3_.cur_formation));
         }
         else
         {
            this._ui.infoPane.setHeroFormationInfo(_loc2_.getCurFormation());
         }
      }
      
      private function freshHeroGroupData() : void
      {
         CopyFormationPane(this._ui.formationPane).setHeroListData(MainData.getInstance().groupData.list);
      }
      
      private function freshFormationsData() : void
      {
         var _loc1_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         var _loc2_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         if(isNPC)
         {
            CopyFormationPane(this._ui.formationPane).setNPCFormationListData(_loc2_.formationList,_loc2_.cur_formation,_loc2_.getCanUsePosesBysquadID(_loc2_.cur_formation));
            this.freshFormationDetailInfoLayout(_loc2_.cur_formation);
         }
         else
         {
            CopyFormationPane(this._ui.formationPane).setFormationListData(MainData.getInstance().ownFormationsData.formationsList,MainData.getInstance().userData.cur_formation);
            this.freshFormationDetailInfoLayout(MainData.getInstance().userData.cur_formation);
         }
         this.setFormationInfo();
      }
      
      public function setFormationInfo() : void
      {
         var _loc3_:String = null;
         var _loc1_:ArmyDataProxy = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
         var _loc2_:NPCFormationProxy = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
         if(isNPC)
         {
            _loc3_ = _loc2_.getFormationDataBySquadID(_loc2_.cur_formation).name;
            this._ui.infoPane.setNPCHeroFormationInfo(_loc2_.getFormationDataBySquadID(_loc2_.cur_formation),_loc2_.getNPCPosesBysquadID(_loc2_.cur_formation),_loc2_.getCanUsePosesBysquadID(_loc2_.cur_formation));
         }
         else
         {
            this._ui.infoPane.setHeroFormationInfo(_loc1_.getCurFormation());
         }
      }
      
      private function freshFormationDetailInfoLayout(param1:int) : void
      {
         var _loc2_:FormationData = null;
         var _loc3_:NPCFormationProxy = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         if(isNPC)
         {
            _loc3_ = NPCFormationProxy(facade.retrieveProxy(NPCFormationProxy.NAME));
            _loc2_ = _loc3_.getFormationDataBySquadID(param1);
            if(_loc2_ != null)
            {
               CopyFormationPane(this._ui.formationPane).setCurNPCFormationDetailInfo(_loc3_.getNPCPosesBysquadID(param1),_loc3_.getCanUsePosesBysquadID(param1),_loc2_);
               _loc4_ = _loc2_.heroList.slice();
               for each(_loc5_ in _loc3_.getNPCPosesBysquadID(param1))
               {
                  _loc4_[_loc5_] = "0";
               }
               CopyHeroPanel(this._ui.formationPane.heroPanel).addIconForFormationHero(_loc4_);
            }
         }
         else
         {
            _loc2_ = MainData.getInstance().ownFormationsData.getFormationDataByID(param1);
            if(_loc2_ != null)
            {
               CopyFormationPane(this._ui.formationPane).setCurFormationDetailInfo(_loc2_);
               CopyHeroPanel(this._ui.formationPane.heroPanel).addIconForFormationHero(_loc2_.heroList);
            }
         }
         this.setFormationInfo();
      }
      
      public function isUserHero(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().groupData.roleModle.hid);
         if(_loc2_ == param1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("formation.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return true;
         }
         return false;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().ownFormationsData];
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_FORMATION_UPDATE,NoticeConst.SC_FORMATION_INCREASELV,NoticeConst.SC_COPY_REPLAYLIST,NoticeConst.BUY_FAILTIME_AND_ATTACK,OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step4)];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ArmyDataProxy = null;
         var _loc3_:Array = null;
         var _loc4_:AbstractCopyInfoProxy = null;
         var _loc5_:Boolean = false;
         if(param1.getType() != CommandsType.COPY_FORMATION)
         {
            return;
         }
         switch(param1.getName())
         {
            case NoticeConst.SC_FORMATION_UPDATE:
               this.freshFormationDetailInfoLayout(CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID);
               break;
            case NoticeConst.SC_FORMATION_INCREASELV:
               CopyFormationIconList(this._ui.formationPane.formationsIconList).updateExperence();
               this.freshFormationDetailInfoLayout(CopyFormationIconList(this._ui.formationPane.formationsIconList).selectedFormationID);
               break;
            case NoticeConst.SC_COPY_REPLAYLIST:
               _loc2_ = facade.retrieveProxy(ArmyDataProxy.NAME) as ArmyDataProxy;
               _loc3_ = param1.getBody() as Array;
               this._ui.raidersPane.setNoneGroupData(_loc3_[0],_loc3_[1],_loc2_.getArmy().name,MainData.getInstance().userData.group_id);
               _loc4_ = this.getProxy();
               _loc5_ = Boolean(_loc4_.checkArmyCanAttackable(_loc2_.armyID) == "ok");
               MonsterInfoWin(viewComponent).setTabEnable(_loc5_);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step4):
               MonsterInfoWin(viewComponent).openSwithEnum4();
               break;
            case NoticeConst.BUY_FAILTIME_AND_ATTACK:
               this.startPK_Handler(null);
         }
      }
      
      private function getProxy() : AbstractCopyInfoProxy
      {
         switch(CopyConfig.copyType)
         {
            case CopyConfig.HERO:
               return facade.retrieveProxy(HeroCopyInfoProxy.NAME) as AbstractCopyInfoProxy;
            case CopyConfig.ELITE:
               return facade.retrieveProxy(EliteCopyInfoProxy.NAME) as AbstractCopyInfoProxy;
            default:
               return facade.retrieveProxy(CopyInfoProxy.NAME) as AbstractCopyInfoProxy;
         }
      }
   }
}

