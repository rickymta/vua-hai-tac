package interService.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.events.BaseEvent;
   import game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import interService.command.ServiceChallengeCommand;
   import interService.proxy.ServiceChallengeProxy;
   import interService.proxy.UserFightInfo;
   import interService.view.CheerUsersWin;
   import interService.view.LookReplayInfoWin;
   import interService.view.ServiceChallengeBattleInfo;
   import interService.view.ServiceChallengeScene;
   import interService.view.ui.BattleProgress;
   import interService.view.ui.ButtonLine;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   
   public class ServiceChallengeMediator extends PirateMediator
   {
      
      public static const NAME:String = "interService.ServiceChallengeMediator";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      private var openModuleName:String = "";
      
      private var curID:int;
      
      private var cur_round:int;
      
      private var cout:CountTimer;
      
      public function ServiceChallengeMediator(param1:Object = null)
      {
         super(NAME,param1);
         ServiceChallengeScene(param1).showHandler = this.showHandler;
         ServiceChallengeScene(param1).closeHandler = this.closeHandler;
         ServiceChallengeScene(param1).btn_back.addEventListener(MouseEvent.CLICK,this.leaveSceneHandler);
         ServiceChallengeScene(param1).btn_good.addEventListener(MouseEvent.CLICK,this.showGoodInfoHandler);
         ServiceChallengeScene(param1).btn_bad.addEventListener(MouseEvent.CLICK,this.showBadInfoHandler);
         ServiceChallengeScene(param1).box.addEventListener(MouseEvent.CLICK,this.openModuleHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).txt_state.addEventListener(MouseEvent.CLICK,this.seeFinalBattleHandler);
         ServiceChallengeScene(param1).pro_battle.addEventListener(BattleProgress.STARTPK,this.startPKHandler);
         ServiceChallengeScene(param1).pro_battle.addEventListener(BattleProgress.OVERPK,this.overPKHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.CHEER_USER,this.cheerUserHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.seeFightInfoHandler);
         ServiceChallengeScene(param1).btn_rule.addEventListener(MouseEvent.CLICK,this.openBattleRuleHandler);
         ServiceChallengeScene(param1).btn_support.addEventListener(MouseEvent.CLICK,this.showSupportInfoHandler);
         ServiceChallengeScene(param1).btn_score.addEventListener(MouseEvent.CLICK,this.showMyFightInfoHandler);
         ServiceChallengeScene(param1).btn_updateFightInfo.addEventListener(MouseEvent.CLICK,this.updateFightHandler);
         ServiceChallengeScene(param1).btn_clearCD.addEventListener(MouseEvent.CLICK,this.clearCDHandler);
      }
      
      private function clearCDHandler(param1:MouseEvent) : void
      {
         var needGold:int = 0;
         var event:MouseEvent = param1;
         var proxy:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         needGold = proxy.getClearCDNeedGold();
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Globalization.93"),needGold),function confirmHandler():void
         {
            if(needGold > MainData.getInstance().userData.gold_num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Globalization.214"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_SERVICECHALLENGE_CLEARCD);
         },null,0,true);
      }
      
      private function updateFightHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc3_:UserFightInfo = _loc2_.getSelfUserFightInfo();
         var _loc4_:int = int(ServiceChallengeState.getQualifierProcessState(this.curID)) * 2;
         if(Boolean(this.cout) && this.cout.nextTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.72"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!MainData.getInstance().serviceChallengeData.isSigned)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.26"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!_loc3_ || _loc3_.final_rank > _loc4_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.68"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_SERVICECHALLENGE_UPDATEUSERFIGHTINFO);
      }
      
      private function showMyFightInfoHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         if(_loc2_.getCurRound() >= 9)
         {
            openModule(ModuleName.MODULE_MATCHMYGAIN,true);
         }
         else
         {
            openModule(ModuleName.MODULE_MATCHMASS,true);
         }
      }
      
      private function showSupportInfoHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SERVICECHALLENGE_GET_MYCHEERS);
      }
      
      private function openBattleRuleHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_MATCHRULE);
      }
      
      private function startPKHandler(param1:Event) : void
      {
         var _loc3_:ServiceChallengeProxy = null;
         var _loc4_:String = null;
         var _loc5_:int = 0;
         var _loc2_:String = ServiceChallengeState.getQualifierProcessState(this.curID);
         if(int(_loc2_) == 1)
         {
            _loc3_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
            _loc4_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            _loc5_ = int(MainData.getInstance().serviceChallengeData.showID);
            ServiceChallengeScene(viewComponent).challengeBattle.txt_state.htmlText = "<b>" + _loc4_ + "</b>";
            ServiceChallengeScene(viewComponent).challengeBattle.txt_state.visible = true;
            ServiceChallengeScene(viewComponent).setData(this.curID.toString(),_loc4_,_loc3_.getCurRound() >= 9,_loc5_.toString());
         }
         else
         {
            ServiceChallengeScene(viewComponent).challengeBattle.txt_state.visible = false;
         }
         ServiceChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc2_),false,true);
      }
      
      private function overPKHandler(param1:Event) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc3_:Object = this.cur_round == SENCE_GOOD ? _loc2_.getGoodFightResult() : _loc2_.getBadFightResult();
         var _loc4_:String = ServiceChallengeState.getQualifierProcessState(this.curID);
         var _loc5_:Boolean = !_loc2_.checkTimeInStartPK();
         (_loc5_) && ServiceChallengeBattleInfo(viewComponent.challengeBattle).updateBoxStateByRank(int(_loc4_),_loc5_,true);
         this.updateSenceState();
      }
      
      private function showBadInfoHandler(param1:MouseEvent) : void
      {
         if(this.cur_round == SENCE_BAD)
         {
            return;
         }
         this.cur_round = SENCE_BAD;
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         ServiceChallengeBattleInfo(viewComponent.challengeBattle).setData(_loc2_.getBadFightResult(),_loc2_.getCurRank());
      }
      
      private function showGoodInfoHandler(param1:MouseEvent) : void
      {
         if(this.cur_round == SENCE_GOOD)
         {
            return;
         }
         this.cur_round = SENCE_GOOD;
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         ServiceChallengeBattleInfo(viewComponent.challengeBattle).setData(_loc2_.getGoodFightResult(),_loc2_.getCurRank());
      }
      
      private function openModuleHandler(param1:MouseEvent) : void
      {
         if(param1.target.name == ModuleName.module_PetSceneSprite)
         {
            this.openModuleName = param1.target.name;
            sendNotification(NoticeConst.CS_SERVICECHALLENGE_LEAVE);
         }
         else
         {
            openModule(param1.target.name);
         }
      }
      
      private function seeFinalBattleHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         if(_loc2_.getCurRank() != 1)
         {
            return;
         }
         var _loc3_:Array = _loc2_.getUserFightInfoByIndex(0,2,32,this.cur_round);
         var _loc4_:UserFightInfo = _loc3_[0];
         var _loc5_:UserFightInfo = _loc3_[1];
         if(!_loc4_ || _loc4_.uid == 0 || !_loc5_ || _loc5_.uid == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.addPopUp(LookReplayInfoWin.NAME,new LookReplayInfoWin(),true,true,_loc3_);
      }
      
      private function leaveSceneHandler(param1:MouseEvent) : void
      {
         this.openModuleName = "";
         sendNotification(NoticeConst.CS_SERVICECHALLENGE_LEAVE);
      }
      
      private function closeHandler() : void
      {
         this.closeUpdateInfoCount();
         ServiceChallengeProxy(facade.retrieveProxy(ServiceChallengeProxy.NAME)).dispose();
      }
      
      private function showHandler(param1:Object) : void
      {
         this.curID = int(param1);
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_SERVICECHALLENGE_ENTER);
      }
      
      private function seeFightInfoHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Array = _loc4_.getUserFightInfoByIndex(_loc2_,_loc3_ * 2,32 / _loc3_,this.cur_round);
         var _loc6_:UserFightInfo = _loc5_[0];
         var _loc7_:UserFightInfo = _loc5_[1];
         if(!_loc6_ || _loc6_.uid == 0 || !_loc7_ || _loc7_.uid == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         PopUpCenter.addPopUp(LookReplayInfoWin.NAME,new LookReplayInfoWin(),true,true,_loc5_);
      }
      
      private function cheerUserHandler(param1:DataEvent) : void
      {
         var index:int;
         var users:Array;
         var user1:UserFightInfo;
         var user2:UserFightInfo;
         var cheerID:int;
         var proxy:ServiceChallengeProxy = null;
         var rank:int = 0;
         var cheerWin:CheerUsersWin = null;
         var event:DataEvent = param1;
         event.stopImmediatePropagation();
         proxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         if(!proxy.checkTimeBeforeAtStopCheerTime())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         index = int(event.data.split("_")[0]);
         rank = int(event.data.split("_")[1]);
         users = proxy.getUserFightInfoByIndex(index,rank * 2,32 / rank,this.cur_round);
         user1 = users[0];
         user2 = users[1];
         if(!user1 || user1.uid == 0 || !user2 || user2.uid == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         cheerWin = new CheerUsersWin();
         cheerID = proxy.getCheerID(rank);
         cheerWin.setData(user1,user2,proxy.getCheerNeedBelly(),cheerID,rank * 2,proxy.getCheerPrizeID(),proxy.getSelfUserFightInfo() == null);
         cheerWin.addEventListener(DataEvent.DATA,function confirmCheerHandler(param1:BaseEvent):void
         {
            if(!proxy.checkState(rank))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(!proxy.checkTimeBeforeAtStopCheerTime())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().userData.belly_num < proxy.getCheerNeedBelly())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.6"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            cheerWin.btn_cheer.enabled = false;
            sendNotification(NoticeConst.CS_SERVICECHALLENGE_CHEER,{
               "uid":int(param1.data.uid),
               "rank":rank,
               "round":cur_round,
               "server_id":param1.data.server_id
            });
         });
         PopUpCenter.addPopUp(CheerUsersWin.NAME,cheerWin,true,true);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_SERVICECHALLENGE_CHEER,NoticeConst.CS_SERVICECHALLENGE_LEAVE,NoticeConst.CS_SERVICECHALLENGE_ENTER,NoticeConst.CS_SERVICECHALLENGE_GETFIGHTRSULT,NoticeConst.CS_SERVICECHALLENGE_GET_MYCHEERS,NoticeConst.CS_SERVICECHALLENGE_CLEARCD);
         facade.removeProxy(ServiceChallengeProxy.NAME);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(ServiceChallengeCommand,NoticeConst.CS_SERVICECHALLENGE_CHEER,NoticeConst.CS_SERVICECHALLENGE_LEAVE,NoticeConst.CS_SERVICECHALLENGE_ENTER,NoticeConst.CS_SERVICECHALLENGE_GETFIGHTRSULT,NoticeConst.CS_SERVICECHALLENGE_GET_MYCHEERS,NoticeConst.CS_SERVICECHALLENGE_CLEARCD);
         facade.registerProxy(new ServiceChallengeProxy());
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:CheerUsersWin = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ServiceChallengeProxy = null;
         var _loc7_:Object = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_SERVICECHALLENGE_ENTER:
               sendNotification(NoticeConst.CS_SERVICECHALLENGE_GETFIGHTRSULT);
               break;
            case NoticeConst.SC_SERVICECHALLENGE_CHEER:
               _loc3_ = PopUpCenter.getWinByName(CheerUsersWin.NAME) as CheerUsersWin;
               _loc3_.updateCheerInfo(int(_loc2_));
               break;
            case NoticeConst.STAGE_RESIZE:
               ServiceChallengeScene(viewComponent).resize();
               break;
            case NoticeConst.SC_SERVICECHALLENGE_LEAVE:
               GameScene.closeScene(GameScene.SERVICE_CHALLENGE);
               if(this.openModuleName != "")
               {
                  GameScene.enterScene(GameScene.PETFARM);
                  this.openModuleName = "";
               }
               break;
            case NoticeConst.SC_SERVICECHALLENGE_GETFIGHTRSULT:
               this.cur_round = SENCE_GOOD;
               ServiceChallengeScene(viewComponent).btn_good.isCheck = true;
               this.updateSenceState();
               this.updateCDInfo();
               _loc4_ = int(MainData.getInstance().userData.uid);
               _loc5_ = int(Config.serverID.replace("game",""));
               _loc6_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
               _loc7_ = _loc6_.getGoodFightResult();
               _loc8_ = _loc6_.getBadFightResult()["info_32"];
               _loc9_ = int(_loc8_.length);
               _loc10_ = 0;
               while(_loc10_ < _loc9_)
               {
                  if(UserFightInfo(_loc8_[_loc10_]).uid == _loc4_ && UserFightInfo(_loc8_[_loc10_]).server_id == _loc5_)
                  {
                     this.cur_round = SENCE_BAD;
                     _loc7_ = _loc6_.getBadFightResult();
                     ServiceChallengeScene(viewComponent).btn_bad.isCheck = true;
                  }
                  _loc10_++;
               }
               ServiceChallengeScene(viewComponent).challengeBattle.setData(_loc7_,_loc6_.getCurRank());
               break;
            case NoticeConst.SC_SERVICECHALLENGE_SENDFIGHTRSULT:
               _loc6_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
               if(int(param1.getBody()) == this.cur_round)
               {
                  _loc7_ = this.cur_round == SENCE_GOOD ? _loc6_.getGoodFightResult() : _loc6_.getBadFightResult();
                  ServiceChallengeBattleInfo(viewComponent.challengeBattle).setData(_loc7_,_loc6_.getCurRank());
                  this.updateSenceState();
               }
               break;
            case NoticeConst.SC_SERVICECHALLENGE_FRESHSENCESTATE:
               this.updateSenceState();
               break;
            case NoticeConst.SC_SERVICECHALLENGE_CLEARCD:
            case NoticeConst.SC_SERVICECHALLENGE_UPDATEUSERFIGHTINFO:
               this.updateCDInfo();
         }
      }
      
      public function updateCDInfo() : void
      {
         var _loc1_:ServiceWarUpdateFightInfoProxy = facade.retrieveProxy(ServiceWarUpdateFightInfoProxy.NAME) as ServiceWarUpdateFightInfoProxy;
         var _loc2_:int = int(_loc1_.leftTime());
         if(_loc2_ > 0)
         {
            this.cout = this.cout || new CountTimer();
            this.cout.showType = CountTimer.showType_minutes_seconds;
            this.cout.addEventListener(CountTimer.EVENT_TIMER,this.timeChangeHandler);
            this.cout.start(_loc2_);
            ServiceChallengeScene(viewComponent).txt_updateCD.visible = true;
            ServiceChallengeScene(viewComponent).btn_clearCD.visible = true;
         }
         else
         {
            this.closeUpdateInfoCount();
            ServiceChallengeScene(viewComponent).txt_updateCD.visible = false;
            ServiceChallengeScene(viewComponent).btn_clearCD.visible = false;
         }
      }
      
      private function closeUpdateInfoCount() : void
      {
         this.cout && this.cout.stop();
         this.cout && this.cout.removeEventListener(CountTimer.EVENT_TIMER,this.timeChangeHandler);
         this.cout = null;
      }
      
      private function timeChangeHandler(param1:Event) : void
      {
         if(!this.cout)
         {
            return;
         }
         if(this.cout.nextTime <= 0)
         {
            this.closeUpdateInfoCount();
            ServiceChallengeScene(viewComponent).txt_updateCD.visible = false;
            ServiceChallengeScene(viewComponent).btn_clearCD.visible = false;
            return;
         }
         if(!viewComponent)
         {
            return;
         }
         ServiceChallengeScene(viewComponent).txt_updateCD.text = this.cout.nextTimeFormat;
      }
      
      private function updateSenceState() : void
      {
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc1_:String = ServiceChallengeState.getQualifierProcessState(this.curID);
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Boolean = _loc4_.getGoodFightResult().info_1.length > 0 && _loc4_.getBadFightResult().info_1.length > 0;
         if(_loc1_ == ServiceChallengeState.STATE_PROMOTION_OVER || _loc5_)
         {
            _loc3_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
            ServiceChallengeScene(viewComponent).pro_battle.visible = false;
            ServiceChallengeScene(viewComponent).btn_updateFightInfo.visible = false;
         }
         else
         {
            _loc7_ = _loc4_.getStartTimeByRank(int(_loc1_));
            if(_loc1_ == ServiceChallengeState.STATE_1)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
            }
            else if(_loc1_ == ServiceChallengeState.STATE_2)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.9");
            }
            else
            {
               _loc2_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.10"),_loc1_);
            }
            _loc8_ = ServiceChallengeState.parseStringToTimeByType(_loc7_,ServiceChallengeState.TYPE_DAY_HOURS_MINITE);
            ServiceChallengeScene(viewComponent).pro_battle.setData(_loc7_,_loc4_.getBattleGapTime());
            ServiceChallengeScene(viewComponent).pro_battle.visible = true;
            if(!_loc4_.checkTimeInStartPK())
            {
               _loc3_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.11"),_loc8_,_loc2_);
            }
            ServiceChallengeScene(viewComponent).btn_updateFightInfo.visible = true;
         }
         var _loc6_:int = int(MainData.getInstance().serviceChallengeData.showID);
         ServiceChallengeScene(viewComponent).setData(this.curID.toString(),_loc3_,_loc4_.getCurRound() >= 9,_loc6_.toString());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SERVICECHALLENGE_CHEER,NoticeConst.SC_SERVICECHALLENGE_LEAVE,NoticeConst.SC_SERVICECHALLENGE_ENTER,NoticeConst.STAGE_RESIZE,NoticeConst.SC_SERVICECHALLENGE_GETFIGHTRSULT,NoticeConst.SC_SERVICECHALLENGE_SENDFIGHTRSULT,NoticeConst.SC_SERVICECHALLENGE_CLEARCD,NoticeConst.SC_SERVICECHALLENGE_UPDATEUSERFIGHTINFO];
      }
   }
}

