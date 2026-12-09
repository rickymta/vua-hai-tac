package choiceness.mvc.mediator
{
   import choiceness.mvc.command.ServiceChallengeCommand;
   import choiceness.mvc.proxy.PeakFightState;
   import choiceness.mvc.proxy.ServiceChallengeProxy;
   import choiceness.mvc.proxy.UserFightInfo;
   import choiceness.mvc.view.CheerUsersWin;
   import choiceness.mvc.view.LookReplayInfoWin;
   import choiceness.mvc.view.ServiceChallengeBattleInfo;
   import choiceness.mvc.view.ServiceChallengeScene;
   import choiceness.mvc.view.donate.SeeGiftWin;
   import choiceness.mvc.view.ui.ButtonLine;
   import choiceness.mvc.view.ui.KingPeakMatchRuleWin;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.events.BaseEvent;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.utils.CountTimer;
   import mx.resources.ResourceManager;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class ServiceChallengeMediator extends PirateMediator
   {
      
      public static const NAME:String = "choiceness.interService.ServiceChallengeMediator";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      public static var curArea:int = 0;
      
      private var openModuleName:String = "";
      
      private var curID:int;
      
      private var cur_round:int;
      
      private var cout:CountTimer;
      
      public function ServiceChallengeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
         this.view.btn_back.addEventListener(MouseEvent.CLICK,this.leaveSceneHandler);
         this.view.box.addEventListener(MouseEvent.CLICK,this.openModuleHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).txt_state.addEventListener(MouseEvent.CLICK,this.seeFinalBattleHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.CHEER_USER,this.cheerUserHandler);
         ServiceChallengeBattleInfo(param1.challengeBattle).addEventListener(ButtonLine.LOOK_USER_FIGHTINFO,this.seeFightInfoHandler);
         this.view.btn_rule.addEventListener(MouseEvent.CLICK,this.openBattleRuleHandler);
         this.view.btn_support.addEventListener(MouseEvent.CLICK,this.showSupportInfoHandler);
         this.view.btn_score.addEventListener(MouseEvent.CLICK,this.showMyFightInfoHandler);
         this.view.btn_updateFightInfo.addEventListener(MouseEvent.CLICK,this.updateFightHandler);
         this.view.btn_clearCD.addEventListener(MouseEvent.CLICK,this.clearCDHandler);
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
            var _loc1_:int = getCDLastTime();
            if(_loc1_ > 0)
            {
               sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_CLEARCD);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"冷却时间已完成",
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         },null,0,true);
      }
      
      private function updateFightHandler(param1:MouseEvent) : void
      {
         var _loc2_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc3_:int = int(MainData.getInstance().peakFightData.id);
         var _loc4_:int = PeakFightState.getCurrState(_loc3_);
         var _loc5_:Object = _loc2_.getUserInfoData();
         var _loc6_:Boolean = _loc5_.is_eliminated == 1;
         var _loc7_:Boolean = _loc5_.is_promotion == 0;
         if(Boolean(this.cout) && this.cout.nextTime > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.72"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc7_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.26"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc6_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.68"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.view.btn_updateFightInfo.enabled = false;
         sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO);
      }
      
      private function showMyFightInfoHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_MYFIGHTINFO);
      }
      
      private function showSupportInfoHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS);
      }
      
      private function openBattleRuleHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(KingPeakMatchRuleWin.NAME))
         {
            PopUpCenter.removePopUp(KingPeakMatchRuleWin.NAME);
         }
         PopUpCenter.addPopUp(KingPeakMatchRuleWin.NAME,new KingPeakMatchRuleWin(),false,true);
      }
      
      private function openModuleHandler(param1:MouseEvent) : void
      {
         if(param1.target.name == ModuleName.module_PetSceneSprite)
         {
            this.openModuleName = param1.target.name;
            sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_LEAVE);
         }
         else
         {
            openModule(param1.target.name);
         }
      }
      
      private function seeFinalBattleHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().peakFightData.id);
         var _loc3_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc4_:int = _loc3_.getCurRank();
         var _loc5_:Boolean = false;
         if(curArea == 5)
         {
            if(_loc4_ > 6)
            {
               _loc5_ = _loc3_.checkTimeBySee(7);
            }
         }
         else if(_loc4_ >= 5)
         {
            _loc5_ = _loc3_.checkTimeBySee(5);
         }
         if(_loc5_)
         {
            _loc3_.getUserFightInfoByIndex(curArea,0,2,32,this.cur_round);
         }
      }
      
      private function leaveSceneHandler(param1:MouseEvent) : void
      {
         this.openModuleName = "";
         sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_LEAVE);
      }
      
      private function closeHandler() : void
      {
         this.closeUpdateInfoCount();
         ServiceChallengeProxy(facade.retrieveProxy(ServiceChallengeProxy.NAME)).dispose();
      }
      
      private function showHandler(param1:Object) : void
      {
         curArea = int(param1);
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_ENTER);
         var _loc1_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc2_:int = PeakFightState.getCurrState(MainData.getInstance().peakFightData.id);
         if(_loc2_ < 8)
         {
            openModule(ModuleName.KING_PEAK_CHAT_MODULE,false,{
               "x":630,
               "y":655
            });
         }
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         var _loc4_:String = _loc1_.getEndTimeByRank(7);
         var _loc5_:Date = ServiceChallengeState.parseStringToTime(_loc4_);
         _loc5_.seconds += 1 * 24 * 60 * 60;
         _loc5_.hours = 0;
         _loc5_.minutes = 0;
         _loc5_.seconds = 0;
         var _loc6_:Number = _loc5_.getTime();
         if(_loc3_ < _loc6_)
         {
            openModule(ModuleName.KINGPEAK_RANK_WINDOW,false,{
               "x":30,
               "y":-5
            },false,false);
         }
      }
      
      private function seeFightInfoHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         _loc4_.getUserFightInfoByIndex(curArea,_loc2_,_loc3_ * 2,32 / _loc3_,this.cur_round);
      }
      
      private function showReplay(param1:Array) : void
      {
         var _loc2_:Array = param1;
         if(_loc2_.length <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","peakFightRank.62"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(LookReplayInfoWin.NAME))
         {
            PopUpCenter.removePopUp(LookReplayInfoWin.NAME);
         }
         PopUpCenter.addPopUp(LookReplayInfoWin.NAME,new LookReplayInfoWin(),false,true,_loc2_);
      }
      
      private function cheerUserHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:int = int(param1.data.split("_")[1]);
         var _loc4_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         _loc4_.getCheerNumData(curArea,_loc2_,_loc3_ * 2,32 / _loc3_,0);
      }
      
      private function popCheerUserWin(param1:int, param2:int, param3:Array) : void
      {
         var users:Array;
         var user1:UserFightInfo;
         var user2:UserFightInfo;
         var cheerID:int;
         var proxy:ServiceChallengeProxy = null;
         var cheerWin:CheerUsersWin = null;
         var index:int = param1;
         var rank:int = param2;
         var cheerNumArr:Array = param3;
         proxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         if(!proxy.checkTimeBeforeAtStopCheerTime())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         users = proxy.getUserinfoByIndex(index,rank * 2,(curArea == 5 ? 4 : 32) / rank,this.cur_round);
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
         cheerID = proxy.getCheerID(rank);
         cheerWin = new CheerUsersWin();
         cheerWin.setData(cheerNumArr,user1,user2,proxy.getCheerNeedBelly(),cheerID,rank * 2,proxy.getCheerPrizeID(),proxy.getSelfUserFightInfo() == null);
         cheerWin.addEventListener(DataEvent.DATA,function confirmCheerHandler(param1:BaseEvent):void
         {
            var _loc2_:Dictionary = new Dictionary();
            _loc2_[32] = 0;
            _loc2_[16] = 1;
            _loc2_[8] = 2;
            _loc2_[4] = 3;
            _loc2_[2] = 4;
            _loc2_[1] = 5;
            if(curArea < 5)
            {
               if(!proxy.checkState(_loc2_[rank]))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":ResourceManager.getInstance().getString("Globalization","ServiceChallenge.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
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
            if(PopUpCenter.containsWin(CheerUsersWin.NAME))
            {
               PopUpCenter.removePopUp(CheerUsersWin.NAME);
            }
            sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_CHEER,{
               "curArea":curArea,
               "uid":int(param1.data.uid),
               "rank":rank,
               "round":cur_round,
               "server_id":param1.data.server_id,
               "battleID":index + 1,
               "selectID":param1.data.selectID
            });
         });
         if(PopUpCenter.containsWin(CheerUsersWin.NAME))
         {
            PopUpCenter.removePopUp(CheerUsersWin.NAME);
         }
         PopUpCenter.addPopUp(CheerUsersWin.NAME,cheerWin,false,true);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_KINGPEAK_CHOICENESS_CHEER,NoticeConst.CS_KINGPEAK_CHOICENESS_LEAVE,NoticeConst.CS_KINGPEAK_CHOICENESS_GETFIGHTRSULT,NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS,NoticeConst.CS_KINGPEAK_CHOICENESS_CLEARCD,NoticeConst.CS_KINGPEAK_CHOICENESS_ENTER,NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS,NoticeConst.CS_KINGPEAK_CHOICENESS_MYFIGHTINFO,NoticeConst.CS_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO,NoticeConst.CS_KINGPEAK_CHOICENESS_GETGIFT,NoticeConst.CS_KINGPEAK_CHOICENESS_SEEGIFT);
         facade.removeProxy(ServiceChallengeProxy.NAME);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(ServiceChallengeCommand,NoticeConst.CS_KINGPEAK_CHOICENESS_CHEER,NoticeConst.CS_KINGPEAK_CHOICENESS_LEAVE,NoticeConst.CS_KINGPEAK_CHOICENESS_GETFIGHTRSULT,NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS,NoticeConst.CS_KINGPEAK_CHOICENESS_CLEARCD,NoticeConst.CS_KINGPEAK_CHOICENESS_ENTER,NoticeConst.CS_KINGPEAK_CHOICENESS_GET_MYCHEERS,NoticeConst.CS_KINGPEAK_CHOICENESS_MYFIGHTINFO,NoticeConst.CS_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO,NoticeConst.CS_KINGPEAK_CHOICENESS_GETGIFT,NoticeConst.CS_KINGPEAK_CHOICENESS_SEEGIFT);
         facade.registerProxy(new ServiceChallengeProxy());
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:CheerUsersWin = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:ServiceChallengeProxy = null;
         var _loc7_:Object = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc10_:ServiceChallengeProxy = null;
         var _loc11_:Object = null;
         var _loc12_:Array = null;
         var _loc13_:Object = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Array = null;
         var _loc20_:Object = null;
         var _loc21_:int = 0;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_KINGPEAK_CHOICENESS_ENTER:
               sendNotification(NoticeConst.CS_KINGPEAK_CHOICENESS_GETFIGHTRSULT,{"curArea":curArea});
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_CHEER:
               _loc3_ = PopUpCenter.getWinByName(CheerUsersWin.NAME) as CheerUsersWin;
               if(_loc3_)
               {
                  _loc3_.updateCheerInfo(int(_loc2_));
               }
               if(curArea == 5)
               {
                  _loc6_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
                  _loc6_.getMyCheerData();
               }
               break;
            case NoticeConst.STAGE_RESIZE:
               this.view.resize();
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_LEAVE:
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.KING_PEAK_CHAT_MODULE))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.KING_PEAK_CHAT_MODULE,ModuleParams.act_Close));
               }
               if(ModuleManager.instance.chkModuleIsOpen(ModuleName.KINGPEAK_RANK_WINDOW))
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.KINGPEAK_RANK_WINDOW,ModuleParams.act_Close));
               }
               GameScene.closeScene(GameScene.KINGPEAKSERVICE);
               if(this.openModuleName == ModuleName.module_PetSceneSprite)
               {
                  GameScene.enterScene(GameScene.PETFARM);
               }
               else
               {
                  GameScene.enterScene(GameScene.KINGPEAKMAINSENCE);
               }
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_GETFIGHTRSULT:
               this.cur_round = SENCE_GOOD;
               this.updateSenceState();
               this.updateCDInfo();
               _loc4_ = int(MainData.getInstance().userData.uid);
               _loc5_ = int(Config.serverID.replace("game",""));
               _loc6_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
               _loc7_ = _loc6_.getGoodFightResult();
               _loc8_ = _loc6_.getBadFightResult()["info_32"];
               _loc9_ = int(_loc8_.length);
               _loc21_ = 0;
               while(_loc21_ < _loc9_)
               {
                  if(UserFightInfo(_loc8_[_loc21_]).uid == _loc4_ && UserFightInfo(_loc8_[_loc21_]).server_id == _loc5_)
                  {
                     this.cur_round = SENCE_BAD;
                     _loc7_ = _loc6_.getBadFightResult();
                  }
                  _loc21_++;
               }
               this.view.challengeBattle.setData(_loc7_,_loc6_.getCurRank(),curArea);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_SENDFIGHTRSULT:
               _loc10_ = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
               _loc11_ = _loc10_.getGoodFightResult();
               ServiceChallengeBattleInfo(viewComponent.challengeBattle).setData(_loc11_,_loc10_.getCurRank(),curArea);
               this.updateSenceState();
               this.updateCDInfo();
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_FRESHSENCESTATE:
               this.updateSenceState();
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_CLEARCD:
            case NoticeConst.SC_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO:
               this.updateCDInfo();
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_SHOWREPLAY:
               _loc12_ = _loc2_.data;
               this.showReplay(_loc12_);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_MYFIGHTINFO:
               _loc13_ = _loc2_.data;
               this.showFightInfo(_loc13_);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":"更新战斗力成功",
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_CHEERNUM:
               this.updateCheerNum();
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_GETGIFT:
               _loc14_ = int(_loc2_[0]);
               _loc15_ = int(_loc2_[1]);
               _loc16_ = int(_loc2_[2]);
               this.updateUserPop(_loc14_,_loc15_,_loc16_);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_GETCHEERNUM:
               _loc17_ = int(_loc2_.index);
               _loc18_ = int(_loc2_.rank);
               _loc19_ = _loc2_.arr;
               this.popCheerUserWin(_loc17_,_loc18_,_loc19_);
               break;
            case NoticeConst.SC_KINGPEAK_CHOICENESS_SEEGIFT:
               _loc20_ = _loc2_.data;
               if(PopUpCenter.containsWin(SeeGiftWin.NAME))
               {
                  PopUpCenter.removePopUp(SeeGiftWin.NAME);
               }
               PopUpCenter.addPopUp(SeeGiftWin.NAME,new SeeGiftWin(),false,true,_loc20_);
         }
      }
      
      private function updateUserPop(param1:int, param2:int, param3:int) : void
      {
         this.view.challengeBattle.updateUserPop(param1,param2,param3);
      }
      
      private function updateCheerNum() : void
      {
         this.view.challengeBattle.updateCheerNum();
      }
      
      private function showFightInfo(param1:Object) : void
      {
         openModule(ModuleName.KINGPEAK_MATCHMASS_MODULE,false,param1);
      }
      
      public function updateCDInfo() : void
      {
         var _loc1_:int = this.getCDLastTime();
         if(_loc1_ > 0)
         {
            this.cout = this.cout || new CountTimer();
            this.cout.showType = CountTimer.showType_minutes_seconds;
            this.cout.addEventListener(CountTimer.EVENT_TIMER,this.timeChangeHandler);
            this.cout.start(_loc1_);
            this.view.txt_updateCD.visible = true;
            this.view.btn_clearCD.visible = true;
            this.view.btn_updateFightInfo.enabled = false;
         }
         else
         {
            this.closeUpdateInfoCount();
            this.view.txt_updateCD.visible = false;
            this.view.btn_clearCD.visible = false;
            this.view.btn_updateFightInfo.enabled = true;
         }
      }
      
      private function getCDLastTime() : int
      {
         var proxy:ServiceChallengeProxy = null;
         var lastTime:Number = NaN;
         var now:Number = NaN;
         var currID:int = 0;
         var xml:XML = null;
         var times:Array = null;
         var cdTime:int = 0;
         var leftTime:int = 0;
         proxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         lastTime = proxy.getLastTime();
         now = Number(TimeManager.getInstance().getTime());
         currID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == currID)[0];
         times = String(xml.@cd_time_fresh).split("|");
         cdTime = int(times[2]);
         leftTime = cdTime - (now / 1000 - lastTime);
         return leftTime;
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
            this.view.txt_updateCD.visible = false;
            this.view.btn_clearCD.visible = false;
            this.view.btn_updateFightInfo.enabled = true;
            return;
         }
         if(!viewComponent)
         {
            return;
         }
         this.view.txt_updateCD.text = this.cout.nextTimeFormat;
      }
      
      private function updateSenceState() : void
      {
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc12_:Array = null;
         var _loc1_:int = PeakFightState.getCurrState(MainData.getInstance().peakFightData.id);
         var _loc2_:String = "";
         var _loc3_:String = "";
         var _loc4_:ServiceChallengeProxy = facade.retrieveProxy(ServiceChallengeProxy.NAME) as ServiceChallengeProxy;
         var _loc5_:Boolean = _loc4_.getGoodFightResult().info_1.length > 0 && _loc4_.getBadFightResult().info_1.length > 0;
         if(_loc1_ <= -1)
         {
            return;
         }
         if(_loc1_ > -7 || _loc5_)
         {
            _loc3_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.7");
         }
         else
         {
            _loc10_ = _loc4_.getStartTimeByRank(int(_loc1_));
            if(_loc1_ == 5)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.8");
            }
            else if(_loc1_ == 4)
            {
               _loc2_ = ResourceManager.getInstance().getString("Globalization","ServiceChallenge.9");
            }
            else
            {
               _loc12_ = [32,16,8,4,2,1];
               _loc2_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.10"),_loc12_[_loc1_]);
            }
            _loc11_ = PeakFightState.getcurTimeStr(MainData.getInstance().peakFightData.id,_loc1_);
            if(!_loc4_.checkTimeInStartPK())
            {
               _loc3_ = StringUtil.substitute(ResourceManager.getInstance().getString("Globalization","ServiceChallenge.11"),_loc11_,_loc2_);
            }
         }
         var _loc6_:Object = _loc4_.getUserInfoData();
         var _loc7_:Boolean = _loc6_.is_eliminated != 1;
         var _loc8_:Boolean = _loc6_.is_promotion == 1;
         this.view.btn_updateFightInfo.visible = _loc1_ <= 7 && _loc1_ > -1 && _loc7_ && _loc8_;
         var _loc9_:int = int(MainData.getInstance().peakFightData.id);
         this.view.setData(_loc9_.toString(),_loc3_,_loc4_.getCurRound() >= 9,_loc9_.toString(),curArea);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_KINGPEAK_CHOICENESS_CHEER,NoticeConst.SC_KINGPEAK_CHOICENESS_LEAVE,NoticeConst.SC_KINGPEAK_CHOICENESS_ENTER,NoticeConst.STAGE_RESIZE,NoticeConst.SC_KINGPEAK_CHOICENESS_GETFIGHTRSULT,NoticeConst.SC_KINGPEAK_CHOICENESS_SENDFIGHTRSULT,NoticeConst.SC_KINGPEAK_CHOICENESS_CLEARCD,NoticeConst.SC_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO,NoticeConst.SC_KINGPEAK_CHOICENESS_SHOWREPLAY,NoticeConst.SC_KINGPEAK_CHOICENESS_MYFIGHTINFO,NoticeConst.SC_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO,NoticeConst.SC_KINGPEAK_CHOICENESS_CHEERNUM,NoticeConst.SC_KINGPEAK_CHOICENESS_GETGIFT,NoticeConst.SC_KINGPEAK_CHOICENESS_GETCHEERNUM,NoticeConst.SC_KINGPEAK_CHOICENESS_SEEGIFT];
      }
      
      public function get view() : ServiceChallengeScene
      {
         return getViewComponent() as ServiceChallengeScene;
      }
   }
}

