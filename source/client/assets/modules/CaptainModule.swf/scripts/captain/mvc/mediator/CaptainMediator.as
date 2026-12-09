package captain.mvc.mediator
{
   import captain.mvc.AnswerQuestEvent;
   import captain.mvc.commands.CaptainCommand;
   import captain.mvc.commands.VassalCommand;
   import captain.mvc.proxy.AnswerPrizeProxy;
   import captain.mvc.proxy.CaptainProxy;
   import captain.mvc.proxy.Captaion_Connect_Proxy;
   import captain.mvc.proxy.VassalDataProxy;
   import captain.mvc.proxy.VassalProxy;
   import captain.mvc.view.CaptainWin;
   import captain.mvc.view.SailingPanel;
   import captain.mvc.view.TrainSlot;
   import captain.mvc.view.VassalsPanel;
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.events.PageNavigatorEvent;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.rooms.IQuestionInterface;
   import game.rooms.QuestionManager;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.templates.Template_CaptainRoom;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class CaptainMediator extends PirateMediator
   {
      
      public static const NAME:String = "VassalMediator";
      
      public function CaptainMediator(param1:Object = null)
      {
         super(NAME,param1);
         CaptainWin(param1).showHander = this.showHandler;
         CaptainWin(param1).closeHander = this.closeHander;
         VassalsPanel(param1.vassalPane).addEventListener(TrainSlot.TRAIN_VASSAL,this.trainVassal_Handler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.RELEASE_VASSAL,this.releaseVassal_Handler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.RESIST_MASTER,this.resistMaster_Handler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.ADDFRIEND,this.addFriendHandler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.CHAT,this.chatHandler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.SHOW_USERINFO,this.showUserInfo_Handler);
         VassalsPanel(param1.vassalPane).addEventListener(VassalsPanel.SHOW_GUILDINFO,this.showGuildInfo_Handler);
         SailingPanel(param1.sailPane).addEventListener(SailingPanel.SAILBYGOLD,this.sailByGold_Handler);
         SailingPanel(param1.sailPane).addEventListener(SailingPanel.SAIL,this.sail_Handler);
         SailingPanel(param1.sailPane).addEventListener(SailingPanel.DELSAILCD,this.clearCDTime_Handler);
         SailingPanel(param1.sailPane).addEventListener(AnswerQuestEvent.ANSWER,this.answerQuestion_Handler);
         SailingPanel(param1.sailPane).sailMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         if(param1.currentPage == 0)
         {
            return;
         }
         var _loc2_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         var _loc3_:int = _loc2_.getQuestionIDByIndex(param1.currentPage - 1);
         this.freshQuestionData(_loc3_);
      }
      
      private function closeHander() : void
      {
         GuideManager.getInstance().nextStep(Step.SAIL);
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
      }
      
      private function showGuildInfo_Handler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_GUILD_GETGUILDINFOBYID,param1.data);
      }
      
      private function showUserInfo_Handler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[param1.data,UserBaseInfoGroup.instance.getUNameByUID(int(param1.data))]);
      }
      
      private function chatHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CHAT_PRIVATECHAT,[param1.data,UserBaseInfoGroup.instance.getUNameByUID(int(param1.data))]);
      }
      
      private function addFriendHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.ADD_FRIEND_BYID,param1.data);
      }
      
      private function resistMaster_Handler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_VASSAL_CONQUER,param1.data);
      }
      
      private function answerQuestion_Handler(param1:AnswerQuestEvent) : void
      {
         sendNotification(NoticeConst.CS_CAPTAIN_ANSWERQUESTION,{
            "qID":param1.questID,
            "chooseID":param1.answer,
            "index":param1.index
         });
      }
      
      private function clearCDTime_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_CAPTAIN_CLEARSAILCD);
      }
      
      private function sail_Handler(param1:Event) : void
      {
         var _loc2_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         var _loc3_:int = _loc2_.getReturnSailTime() - int(TimeManager.getInstance().getTime() / 1000);
         if(MainData.getInstance().userData.curSeaPort == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.9"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc3_ > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.10"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc2_.getSailNum() == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.11"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_CAPTAIN_SAIL);
      }
      
      private function sailByGold_Handler(param1:Event) : void
      {
         var _loc2_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         var _loc3_:int = _loc2_.getSailNeedGold();
         var _loc4_:int = int(VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getGoldSailMaxNum());
         if(_loc4_ <= MainData.getInstance().captainData.gold_sail_times)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().userData.curSeaPort == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc3_ > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.14"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_CAPTAIN_SAILBYGOLD);
      }
      
      private function showHandler(param1:Object) : void
      {
         MainData.getInstance().captainData.bindSetter("cd_time",this.cdTimeChange);
         MainData.getInstance().captainData.bindSetter("changed_question",this.questionChange);
         MainData.getInstance().captainData.bindSetter("sail_times",this.sail_timesChange);
         MainData.getInstance().captainData.bindSetter("gold_sail_times",this.sail_timesChange);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step37))
         {
            SailingPanel(viewComponent.sailPane).sailMC.btn_sailing.visible = true;
            SailingPanel(viewComponent.sailPane).sailMC.btn_goldSailing.visible = true;
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23))
         {
            sendNotification(NoticeConst.CS_GETVASSALSDATA);
         }
         else
         {
            checkDataAvialable(this.checkOver);
         }
      }
      
      private function checkOver() : void
      {
         var _loc3_:VassalDataProxy = null;
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23))
         {
            CaptainWin(viewComponent).updateVassalTab();
            _loc3_ = VassalDataProxy(facade.retrieveProxy(VassalDataProxy.NAME));
            VassalsPanel(viewComponent.vassalPane).setData(_loc3_.getVassalList(),_loc3_.getTrainList(),_loc3_.getMaster());
         }
         var _loc1_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         this.sail_timesChange(null);
         var _loc2_:int = _loc1_.getQuestionsLen();
         this.freshQuestionData(_loc1_.getQuestionIDByIndex(_loc2_ - 1));
         SailingPanel(viewComponent.sailPane).sailMC.btn_page.init(_loc2_,_loc2_);
         GuideManager.getInstance().getRunningGuide(Step.SAIL,viewComponent);
      }
      
      private function sail_timesChange(param1:Object) : void
      {
         var _loc2_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         SailingPanel(viewComponent.sailPane).setSailInfo(_loc2_.getSailgetBelly(),_loc2_.getSailNeedGold(),_loc2_.getMaxSailNum(),_loc2_.getSailNum(),MainData.getInstance().shipData.boat_type,_loc2_.getGoldSailNum(),MainData.getInstance().shipData.boadName,Template_CaptainRoom(RoomManager.instance.getRoomTemplate(RoomsLib.CAPTAIN_ROOM)).baseSailnum);
      }
      
      private function questionChange(param1:Object) : void
      {
         var _loc2_:CaptainProxy = CaptainProxy(facade.retrieveProxy(CaptainProxy.NAME));
         var _loc3_:int = _loc2_.getQuestionsLen();
         var _loc4_:int = _loc2_.getQuestionIDByIndex(_loc3_ - 1);
         this.freshQuestionData(_loc4_);
         SailingPanel(viewComponent.sailPane).sailMC.btn_page.visible = _loc3_ != 0;
         SailingPanel(viewComponent.sailPane).sailMC.question_bg.visible = _loc3_ != 0;
         SailingPanel(viewComponent.sailPane).sailMC.btn_page.init(_loc3_,_loc3_);
      }
      
      private function freshQuestionData(param1:int) : void
      {
         var _loc2_:AnswerPrizeProxy = AnswerPrizeProxy(facade.retrieveProxy(AnswerPrizeProxy.NAME));
         var _loc3_:IQuestionInterface = QuestionManager.instance.getQuestionByQuestionID(param1);
         SailingPanel(viewComponent.sailPane).setAdventureData(_loc3_,_loc2_.canShowPrize(),_loc2_.getQuestiongPrizeInfos(_loc3_.id));
      }
      
      private function cdTimeChange(param1:Object) : void
      {
         SailingPanel(viewComponent.sailPane).setEndCDTime(int(param1));
      }
      
      private function masterChange() : void
      {
         var _loc1_:VassalDataProxy = VassalDataProxy(facade.retrieveProxy(VassalDataProxy.NAME));
         VassalsPanel(viewComponent.vassalPane).updateMaster(_loc1_.getMaster());
      }
      
      private function changeVassal_Handler(param1:Object) : void
      {
         var _loc2_:VassalDataProxy = null;
         if(param1 == null)
         {
            return;
         }
         if(param1[0] == -1)
         {
            VassalsPanel(viewComponent.vassalPane).removeVassalByID(param1[1]);
         }
         else
         {
            _loc2_ = VassalDataProxy(facade.retrieveProxy(VassalDataProxy.NAME));
            VassalsPanel(viewComponent.vassalPane).setData(_loc2_.getVassalList(),_loc2_.getTrainList(),_loc2_.getMaster());
         }
      }
      
      private function releaseVassal_Handler(param1:DataEvent) : void
      {
         var event:DataEvent = param1;
         var proxy:VassalDataProxy = facade.retrieveProxy(VassalDataProxy.NAME) as VassalDataProxy;
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("sail.15"),proxy.getVassalByID(int(event.data)).uname),function confirmRelease():void
         {
            sendNotification(NoticeConst.CS_VASSAL_RELIEVE,event.data);
         },null,0,true);
      }
      
      private function trainVassal_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = VassalsPanel(viewComponent.vassalPane).selectedVassalID;
         var _loc3_:VassalDataProxy = VassalDataProxy(facade.retrieveProxy(VassalDataProxy.NAME));
         if(_loc2_ == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(_loc3_.isMaster(_loc2_))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("sail.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc4_:int = _loc3_.getVassalLeftTrainNumByID(VassalsPanel(viewComponent.vassalPane).selectedVassalID);
         if(_loc4_ <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("sail.17"),_loc3_.getMaxTrainNumPerDay()),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_VASSAL_TRAIN,{
            "vassalID":VassalsPanel(viewComponent.vassalPane).selectedVassalID,
            "projectID":param1.data
         });
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new VassalDataProxy(VassalDataProxy.NAME));
         facade.registerProxy(new VassalProxy(VassalProxy.NAME));
         AppFacade.instance.registerMultiCommand(VassalCommand,NoticeConst.CS_VASSAL_TRAIN,NoticeConst.CS_VASSAL_RELIEVE,NoticeConst.CS_GETVASSALSDATA);
         facade.registerProxy(new CaptainProxy(CaptainProxy.NAME));
         facade.registerProxy(new Captaion_Connect_Proxy(Captaion_Connect_Proxy.NAME));
         AppFacade.instance.registerMultiCommand(CaptainCommand,NoticeConst.CS_CAPTAIN_SAIL,NoticeConst.CS_CAPTAIN_SAILBYGOLD,NoticeConst.CS_CAPTAIN_ANSWERQUESTION);
         facade.registerProxy(new AnswerPrizeProxy());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GETVASSALSDATA,NoticeConst.FRESH_VASSALINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_GETVASSALSDATA:
               checkDataAvialable(this.checkOver);
               break;
            case NoticeConst.FRESH_VASSALINFO:
               this.changeVassal_Handler(param1.getBody());
         }
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(VassalDataProxy.NAME);
         facade.removeProxy(VassalProxy.NAME);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_VASSAL_TRAIN,NoticeConst.CS_VASSAL_RELIEVE,NoticeConst.CS_GETVASSALSDATA);
         facade.removeProxy(CaptainProxy.NAME);
         facade.removeProxy(Captaion_Connect_Proxy.NAME);
         AppFacade.instance.removeMultiCommand(CaptainCommand,NoticeConst.CS_CAPTAIN_SAIL,NoticeConst.CS_CAPTAIN_SAILBYGOLD,NoticeConst.CS_CAPTAIN_ANSWERQUESTION);
         facade.removeProxy(AnswerPrizeProxy.NAME);
         MainData.getInstance().captainData.unBindSetter("cd_time",this.cdTimeChange);
         MainData.getInstance().captainData.unBindSetter("changed_question",this.questionChange);
         MainData.getInstance().captainData.unBindSetter("sail_times",this.sail_timesChange);
         MainData.getInstance().captainData.unBindSetter("gold_sail_times",this.sail_timesChange);
         MainData.getInstance().captainData.unBindSetter("master",this.masterChange);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().captainData,MainData.getInstance().ownFormationsData];
      }
   }
}

