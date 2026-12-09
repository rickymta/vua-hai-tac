package partner.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.TrainingHeroData;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.hero.HeroDataProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import partner.mvc.commands.HeroListCommand;
   import partner.mvc.commands.HeroTrainingCommand;
   import partner.mvc.proxy.HeroListProxy;
   import partner.mvc.proxy.HeroTrainingProxy;
   import partner.mvc.proxy.TrainingHeroDataProxy;
   import partner.mvc.view.HeroInfoPanel;
   import partner.mvc.view.HeroPanel;
   import partner.mvc.view.HeroTrainingPane;
   import partner.mvc.view.HeroTrainingWin;
   import partner.mvc.view.SelectTrainModelWin;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class HeroTrainingWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "HeroTrainingWinMediator";
      
      private var selectedHeroId:int;
      
      public function HeroTrainingWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         HeroTrainingWin(param1).showHander = this.showHandler;
         HeroTrainingWin(param1).closeHander = this.closeHandler;
         HeroPanel(param1.heroList).addEventListener(HeroPanel.SELECTED_HERO_CHANGE,this.selectedHero_Handler);
         HeroPanel(param1.heroList).addEventListener(HeroPanel.TRAINING_HERO,this.trainingHero_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.OPENT_RAINING_SLOT,this.openTrainingSlot_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.RAPID,this.rapid_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.RAPID_TEN,this.rapidTen_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.RAPIDBYGOLD,this.rapidByGold_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.SELECT_TRAINSLOT,this.selectTrainSlot_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroPanel.TRAINING_HERO,this.trainingHero_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.CHANGE_MODEL,this.changeTrainModel_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.CONTINUE_TRAIN,this.trainingHero_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.CLEARTRAINCD,this.clearTrainCD_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.STOPTRAIN,this.stopTrainingHero_Handler);
         HeroTrainingPane(param1.heroTraining).addEventListener(HeroTrainingPane.UNFREEZE,this.unFreeze_Handler);
         HeroTrainingPane(param1.heroTraining)._paneMC.btn_utnLvUp.addEventListener(MouseEvent.CLICK,this.lvUpHandler);
         HeroInfoPanel(param1.heroInfo).addEventListener(HeroInfoPanel.HERO_REBIRTH,this.heroRebirth_Handler);
      }
      
      private function lvUpHandler(param1:MouseEvent) : void
      {
         var curGrade:int;
         var curTime:int;
         var curTxt:String;
         var curCost:int = 0;
         var e:MouseEvent = param1;
         var canClickB:Boolean = HeroTrainingPane(viewComponent.heroTraining).isCanUpgradeLvB;
         if(!canClickB)
         {
            return;
         }
         curCost = HeroTrainingPane(viewComponent.heroTraining).nextLvCost;
         curGrade = HeroTrainingPane(viewComponent.heroTraining).nextLvGrade;
         curTime = HeroTrainingPane(viewComponent.heroTraining).nextLvTime;
         curTxt = StringUtil.substitute(Globalization.getString("peakKingFight.15"),curCost,curTime / 3600);
         PopUpCenter.confirmWin(curTxt,function okFn():void
         {
            sendNotification(NoticeConst.CS_TRAINHERO_LEVELUP,curCost);
         },null,0,true);
      }
      
      private function unFreeze_Handler(param1:Event) : void
      {
         MainData.getInstance().trainHeroGroup.cd_status = "F";
         var _loc2_:TrainingHeroDataProxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         this.freshHeroRapidData(_loc2_);
      }
      
      protected function clearTrainCD_Handler(param1:Event) : void
      {
         sendNotification(NoticeConst.CS_HERO_CLEARCDBYGOLD);
      }
      
      private function changeTrainModel_Handler(param1:DataEvent) : void
      {
         var proxy:TrainingHeroDataProxy;
         var selectPane:SelectTrainModelWin;
         var curModelName:String;
         var curModel:int;
         var curTime:int;
         var confirmChange:Function = null;
         var event:DataEvent = param1;
         confirmChange = function(param1:int, param2:int):void
         {
            checkTrain(int(event.data),param1,param2,NoticeConst.CS_HERO_CHANGE_TRAINMODE);
         };
         event.stopImmediatePropagation();
         proxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         if(proxy.getHeroLvByID(int(event.data)) >= proxy.getUserLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.40"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         selectPane = new SelectTrainModelWin(confirmChange);
         curModelName = proxy.getHeroTrainModelName(int(event.data));
         curModel = proxy.getHeroTranMode(int(event.data));
         curTime = proxy.getHeroTrainTime(int(event.data));
         selectPane.setData(curModel,curModelName,curTime,proxy.getModelList(),proxy.getTimeList());
         PopUpCenter.addPopUp(SelectTrainModelWin.NAME,selectPane,true,true);
      }
      
      private function trainingHero_Handler(param1:DataEvent) : void
      {
         var proxy:TrainingHeroDataProxy;
         var selectPane:SelectTrainModelWin;
         var curModelName:String;
         var curModel:int;
         var curTime:int;
         var confirmChange:Function = null;
         var event:DataEvent = param1;
         confirmChange = function(param1:int, param2:int):void
         {
            checkTrain(int(event.data),param1,param2,NoticeConst.CS_HERO_TRAIN);
         };
         var hid:int = int(event.data);
         if(this.isUserHero(hid))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.41"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         proxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         if(proxy.getCurTrainSlots() <= proxy.getTrainingHeroList().length && event.type != HeroTrainingPane.CONTINUE_TRAIN)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.42"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(proxy.getHeroLvByID(hid) >= proxy.getUserLv())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.43"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         GuideManager.getInstance().nextStep(Step.HEROTRAIN);
         selectPane = new SelectTrainModelWin(confirmChange);
         curModelName = proxy.getHeroTrainModelName(hid);
         curModel = proxy.getHeroTranMode(hid);
         curTime = proxy.getHeroTrainTime(hid);
         PopUpCenter.addPopUp(SelectTrainModelWin.NAME,selectPane,true,true);
         selectPane.setData(curModel,curModelName,curTime,proxy.getModelList(),proxy.getTimeList());
      }
      
      private function isUserHero(param1:int) : Boolean
      {
         return Boolean(MainData.getInstance().groupData.roleModle.hid == param1);
      }
      
      private function checkTrain(param1:int, param2:int, param3:int, param4:String) : void
      {
         var proxy:TrainingHeroDataProxy = null;
         var needBelly:int = 0;
         var needGold:int = 0;
         var bool:Boolean = false;
         var confirmCheck:Function = null;
         var confirmStr:String = null;
         var hid:int = param1;
         var model:int = param2;
         var time:int = param3;
         var notificationName:String = param4;
         confirmCheck = function():void
         {
            if(needGold > proxy.getUserGold())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.45"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               bool = false;
            }
            else if(needBelly > proxy.getUserBelly())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.46"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               bool = false;
            }
            else
            {
               sendNotification(notificationName,{
                  "hid":hid,
                  "model":model,
                  "time":time
               });
            }
         };
         proxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         needBelly = proxy.getTrainTimeNeedBelly(time);
         needGold = proxy.getTrainModelNeedGold(model) + proxy.getTrainTimeNeedGold(time);
         if(proxy.getHeroTranMode(hid) != 0 && needGold > 0)
         {
            confirmStr = Globalization.getString("trainHero.44");
            confirmStr = StringUtil.substitute(confirmStr,proxy.getTrianLastTimeByTime(time) / 3600,model,proxy.getExpRateByModel(model),needBelly,needGold);
            PopUpCenter.confirmWin(confirmStr,confirmCheck,null,0,true);
         }
         else
         {
            confirmCheck();
         }
      }
      
      private function heroRebirth_Handler(param1:Event) : void
      {
         if(this.isUserHero(this.selectedHeroId))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.47"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_HERO_REBIRTH,this.selectedHeroId);
      }
      
      private function selectTrainSlot_Handler(param1:DataEvent) : void
      {
         HeroPanel(viewComponent.heroList).resetGlowFilter();
         HeroPanel(viewComponent.heroList).selectedHero = null;
         this.selectedHeroId = int(param1.data);
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(this.selectedHeroId);
         var _loc3_:HeroDataProxy = HeroDataProxy(facade.retrieveProxy(HeroDataProxy.NAME));
         HeroInfoPanel(viewComponent.heroInfo).setInfo(_loc2_,_loc3_.getReBirthLevel(this.selectedHeroId),this.isUserHero(this.selectedHeroId));
      }
      
      private function rapidByGold_Handler(param1:DataEvent) : void
      {
         if(this.selectedHeroId == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(this.selectedHeroId);
         if(!_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_HERO_RAPIDBYGOLD,this.selectedHeroId);
      }
      
      private function rapid_Handler(param1:DataEvent) : void
      {
         if(this.selectedHeroId == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(this.selectedHeroId);
         if(!_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_HERO_RAPID,this.selectedHeroId);
      }
      
      private function rapidTen_Handler(param1:DataEvent) : void
      {
         if(this.selectedHeroId == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.2"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(this.selectedHeroId);
         if(!_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("trainHero.3"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_HERO_RAPIDTEN,this.selectedHeroId);
      }
      
      private function openTrainingSlot_Handler(param1:Event) : void
      {
         var slotNum:int;
         var needGold:int = 0;
         var okHandler:Function = null;
         var event:Event = param1;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("trainHero.48"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.CS_HERO_OPENTRAINSLOT);
         };
         var proxy:TrainingHeroDataProxy = TrainingHeroDataProxy(facade.retrieveProxy(TrainingHeroDataProxy.NAME));
         if(proxy.getMaxTrainSlots() <= proxy.getCurTrainSlots())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("trainHero.70"),proxy.getMaxTrainSlots()),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         slotNum = MainData.getInstance().trainHeroGroup.train_slots + 1;
         needGold = proxy.getHeroOpenTrainNeedGold(slotNum);
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_OpenTrainSlot_Hero))
         {
            okHandler();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("trainHero.68"),slotNum,needGold),okHandler,null,0,true);
      }
      
      private function stopTrainingHero_Handler(param1:DataEvent) : void
      {
         var confirmStopTrain:Function;
         var event:DataEvent = param1;
         var heroDt:TrainingHeroData = MainData.getInstance().trainHeroGroup.getTrainHeroByHeroID(int(event.data));
         if(!heroDt.isTrainOver())
         {
            confirmStopTrain = function():void
            {
               sendNotification(NoticeConst.CS_HERO_STOPTRAIN,event.data);
            };
            PopUpCenter.confirmWin(Globalization.getString("trainHero.62"),confirmStopTrain,null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_HERO_STOPTRAIN,event.data);
         }
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.showTrainingWinData);
      }
      
      private function showTrainingWinData() : void
      {
         var _loc1_:TrainingHeroDataProxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         HeroPanel(viewComponent.heroList).setData(_loc1_.getHeroList(),MainData.getInstance().groupData.maxHeroNum,_loc1_.getTrainingHeroList());
         this.freshHeroTrainingList(_loc1_);
         this.freshHeroRapidData(_loc1_);
         GuideManager.getInstance().getRunningGuide(Step.HEROTRAIN,viewComponent);
      }
      
      private function freshHeroTrainingList(param1:TrainingHeroDataProxy) : void
      {
         HeroTrainingPane(viewComponent.heroTraining).setData(param1.getTrainingHeroList(),param1.getMaxTrainSlots(),param1.getCurTrainSlots(),param1.getCanGoldRapid());
      }
      
      private function freshCurrentPageTrainingList() : void
      {
         var _loc1_:TrainingHeroDataProxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         HeroTrainingPane(viewComponent.heroTraining).updateTraingHero(_loc1_.getTrainingHeroList(),_loc1_.getMaxTrainSlots(),_loc1_.getCurTrainSlots());
         HeroPanel(viewComponent.heroList).addIconForTrainingHero(_loc1_.getTrainingHeroList());
      }
      
      private function freshHeroRapidData(param1:TrainingHeroDataProxy) : void
      {
         var _loc2_:int = param1.getCDTime() - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0 && !param1.canRapid())
         {
            MainData.getInstance().trainHeroGroup.cd_status = "F";
         }
         HeroTrainingPane(viewComponent.heroTraining).setRapidData({
            "cd_time":param1.getCDTime(),
            "cd_rapid":param1.canRapid(),
            "cost_resources":param1.getRapidNeedExperence(),
            "cost_gold":param1.getRapidByGoldNeedGold(),
            "get_exp":param1.getRapidGetExp()
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().trainHeroGroup];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_HERO_TRAIN,HeroListCommand);
         AppFacade.instance.registerMultiCommand(HeroTrainingCommand,NoticeConst.CS_HERO_RAPIDBYGOLD,NoticeConst.CS_HERO_RAPID,NoticeConst.CS_HERO_OPENTRAINSLOT,NoticeConst.CS_HERO_STOPTRAIN,NoticeConst.CS_HERO_CHANGE_TRAINMODE,NoticeConst.CS_HERO_RAPIDTEN,NoticeConst.CS_TRAINHERO_LEVELUP);
         AppFacade.instance.registerProxy(new TrainingHeroDataProxy());
         AppFacade.instance.registerProxy(new HeroTrainingProxy());
         AppFacade.instance.registerProxy(new HeroListProxy());
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_HERO_TRAIN);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_HERO_RAPIDBYGOLD,NoticeConst.CS_HERO_RAPID,NoticeConst.CS_HERO_OPENTRAINSLOT,NoticeConst.CS_HERO_STOPTRAIN,NoticeConst.CS_HERO_CHANGE_TRAINMODE,NoticeConst.CS_HERO_RAPIDTEN,NoticeConst.CS_TRAINHERO_LEVELUP);
         AppFacade.instance.removeProxy(TrainingHeroDataProxy.NAME);
         AppFacade.instance.removeProxy(HeroTrainingProxy.NAME);
         AppFacade.instance.removeProxy(HeroListProxy.NAME);
      }
      
      private function closeHandler() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         HeroPanel(viewComponent.heroList).selectedHero = null;
      }
      
      private function selectedHero_Handler(param1:DataEvent) : void
      {
         this.selectedHeroId = int(param1.data);
         HeroTrainingPane(viewComponent.heroTraining).selectHero = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.getHeroDataByHeroID(this.selectedHeroId);
         var _loc3_:HeroDataProxy = HeroDataProxy(facade.retrieveProxy(HeroDataProxy.NAME));
         HeroInfoPanel(viewComponent.heroInfo).setInfo(_loc2_,_loc3_.getReBirthLevel(this.selectedHeroId),this.isUserHero(this.selectedHeroId));
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_HERO_TRAININGLIST_CHANGE,NoticeConst.SC_HERO_RAPID,NoticeConst.SC_HERO_CHANGE_TRAINMODE,NoticeConst.SC_HERO_CLEARCDBYGOLD,NoticeConst.SC_HERO_REBIRTH,NoticeConst.SC_TRAINHERO_LEVELUP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:HeroDetailData = null;
         var _loc4_:HeroDetailData = null;
         var _loc2_:TrainingHeroDataProxy = facade.retrieveProxy(TrainingHeroDataProxy.NAME) as TrainingHeroDataProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_HERO_TRAININGLIST_CHANGE:
               if(param1.getBody() == "1")
               {
                  HeroInfoPanel(viewComponent.heroInfo).clearInfo();
               }
               HeroTrainingPane(viewComponent.heroTraining).selectHero = 0;
               this.freshCurrentPageTrainingList();
               break;
            case NoticeConst.SC_HERO_RAPID:
               this.freshHeroRapidData(_loc2_);
               HeroTrainingPane(viewComponent.heroTraining).updateHeroInfo(int(param1.getBody()),true);
               if(this.selectedHeroId)
               {
                  _loc3_ = MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.getBody()));
                  HeroInfoPanel(viewComponent.heroInfo).setInfo(_loc3_,HeroDataUtil.getHeroReBirthRequireLevel(_loc3_.rebirthNum),false);
               }
               break;
            case NoticeConst.SC_HERO_CHANGE_TRAINMODE:
               HeroTrainingPane(viewComponent.heroTraining).updateHeroInfo(int(param1.getBody()));
               break;
            case NoticeConst.SC_HERO_CLEARCDBYGOLD:
               this.freshHeroRapidData(_loc2_);
               break;
            case NoticeConst.SC_HERO_REBIRTH:
               if(this.selectedHeroId)
               {
                  _loc4_ = MainData.getInstance().groupData.getHeroDataByHeroID(int(param1.getBody()));
                  HeroInfoPanel(viewComponent.heroInfo).setInfo(_loc4_,HeroDataUtil.getHeroReBirthRequireLevel(_loc4_.rebirthNum),false);
                  HeroTrainingPane(viewComponent.heroTraining).updateHeroInfo(_loc4_.hid);
               }
               break;
            case NoticeConst.SC_TRAINHERO_LEVELUP:
               this.freshHeroRapidData(_loc2_);
         }
      }
   }
}

