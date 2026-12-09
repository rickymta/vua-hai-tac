package pet.mvc.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.pet.PetData;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Fish;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.grainEffect.GrainMove;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import pet.mvc.command.PetListCommand;
   import pet.mvc.command.PetTrainingCommand;
   import pet.mvc.proxy.PetDataProxy;
   import pet.mvc.view.PetInfoWin;
   import pet.mvc.view.PetSceneSprite;
   import pet.mvc.view.petInfo.FeedPetPane;
   import pet.mvc.view.petInfo.PetRole;
   import pet.mvc.view.petInfo.PetUpWin;
   import util.ButtonBehavior;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class PetSceneSpriteMediator extends PirateMediator
   {
      
      public static const NAME:String = "pet.mvc.mediator.PetSceneSpriteMediator";
      
      private var selectedPetId:int;
      
      private var feedPane:FeedPetPane;
      
      private var upWin:PetUpWin;
      
      public function PetSceneSpriteMediator(param1:Object = null)
      {
         super(NAME,param1);
         PetSceneSprite(param1).showHandler = this.showHandler;
         PetSceneSprite(param1).closeHandler = this.closeHandler;
         PetSceneSprite(param1).addEventListener(PetSceneSprite.UNFREEZE,this.unFreeze_Handler);
         PetSceneSprite(param1).btn_cd.addEventListener(MouseEvent.CLICK,this.clearCDTime_Handler);
         PetSceneSprite(param1).btn_openSlot.addEventListener(MouseEvent.CLICK,this.openSlot_Handler);
         PetSceneSprite(param1).btn_equip.addEventListener(MouseEvent.CLICK,this.installPet_Handler);
         PetSceneSprite(param1).btn_unLoad.addEventListener(MouseEvent.CLICK,this.unequipPet_Handler);
         PetSceneSprite(param1).btn_train.addEventListener(MouseEvent.CLICK,this.trainingPet_Handler);
         PetSceneSprite(param1).btn_stopTrain.addEventListener(MouseEvent.CLICK,this.stopTrainingPet_Handler);
         PetSceneSprite(param1).btn_rapid.addEventListener(MouseEvent.CLICK,this.rapid_Handler);
         PetSceneSprite(param1).btn_goldRapid.addEventListener(MouseEvent.CLICK,this.rapidByGold_Handler);
         PetSceneSprite(param1).btn_feed.addEventListener(MouseEvent.CLICK,this.feedHandler);
         PetSceneSprite(param1).btn_upLv.addEventListener(MouseEvent.CLICK,this.upPetHandler);
         PetSceneSprite(param1).btn_addToDepot.addEventListener(MouseEvent.CLICK,this.addToDepotHandler);
         PetSceneSprite(param1).btn_changeEgg.addEventListener(MouseEvent.CLICK,this.changeEggHandler);
         PetSceneSprite(param1).addEventListener(DataEvent.DATA,this.selectPetHandler);
         PetSceneSprite(param1).addEventListener(MouseEvent.CLICK,this.clickSceneHandler);
      }
      
      private function changeEggHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            sendNotification(NoticeConst.CS_PET_CHANGEEGG,this.selectedPetId);
         }
      }
      
      private function clickSceneHandler(param1:MouseEvent) : void
      {
         this.feedPane && this.feedPane.parent && this.feedPane.parent.removeChild(this.feedPane);
      }
      
      private function selectPetHandler(param1:DataEvent) : void
      {
         this.selectedPetId = int(param1.data);
         openModule(ModuleName.module_PetInfoWin,false,this.selectedPetId,false);
         var _loc2_:Boolean = Boolean(MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString()).canChangeEgg);
         ButtonBehavior.setBtnStatus(PetSceneSprite(viewComponent).btn_changeEgg,_loc2_);
         PetSceneSprite(viewComponent).btn_changeEgg.buttonMode = _loc2_;
      }
      
      private function addToDepotHandler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc3_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         var _loc4_:* = _loc2_.getCurDepotSlots();
         var _loc5_:int = int(_loc2_.getDepotPetList().length);
         if(_loc4_ <= _loc5_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.58"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(_loc3_.train_start_time != 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.59"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this.selectedPetId == MainData.getInstance().petGroupData.cur_pet)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.60"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_PET_PUTINDEPOT,this.selectedPetId);
      }
      
      private function upPetHandler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         if(_loc2_.petUpID == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.24"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         this.feedPane && this.feedPane.parent && this.feedPane.parent.removeChild(this.feedPane);
         openModule(ModuleName.module_PetUpWin,true,_loc2_);
      }
      
      private function feedHandler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         if(Boolean(this.feedPane) && Boolean(this.feedPane.parent))
         {
            this.feedPane && this.feedPane.parent && this.feedPane.parent.removeChild(this.feedPane);
            return;
         }
         openModule(ModuleName.module_PetInfoWin,false,this.selectedPetId,false);
         this.feedPane = this.feedPane || new FeedPetPane();
         var _loc2_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         this.feedPane.setData(_loc2_.getFishesByType(Fish.FISH_FEED));
         this.feedPane.x = (Core.stgW - 552) / 2;
         this.feedPane.y = Core.stgH - 187;
         this.feedPane.parent || PetSceneSprite(viewComponent).addChild(this.feedPane);
         this.feedPane.addEventListener(FeedPetPane.FEED_PET,this.feededPetHandler);
         this.feedPane.btn_feedAll.addEventListener(MouseEvent.CLICK,this.feedAllHandler);
      }
      
      private function feedAllHandler(param1:MouseEvent) : void
      {
         var event:MouseEvent = param1;
         var selectPet:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         var color:String = "#" + ItemQualityInfo.getQualityColor(selectPet.quality).toString(16);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("petSys.101"),selectPet.lv,color,selectPet.name),function okHandler():*
         {
            sendNotification(NoticeConst.CS_PET_FEED_ALL,selectedPetId);
         },null,0,true);
      }
      
      private function feededPetHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_PET_FEED_Once,{
            "petID":this.selectedPetId,
            "tempID":param1.data
         });
      }
      
      private function trainingPet_Handler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         if(MainData.getInstance().petGroupData.pet_slots == MainData.getInstance().petGroupData.getTrainingPetNum())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("pet.52"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.CS_PET_TRAINPET,this.selectedPetId);
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
      }
      
      private function stopTrainingPet_Handler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         sendNotification(NoticeConst.CS_PET_STOPTRAIN,this.selectedPetId);
      }
      
      private function rapidByGold_Handler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         sendNotification(NoticeConst.CS_PET_RAPIDBYGOLD,this.selectedPetId);
      }
      
      private function rapid_Handler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         sendNotification(NoticeConst.CS_PET_RAPID,this.selectedPetId);
      }
      
      private function isSelectPet() : Boolean
      {
         if(this.selectedPetId == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("petSys.3"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return false;
         }
         return true;
      }
      
      private function installPet_Handler(param1:MouseEvent) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         sendNotification(NoticeConst.CS_PET_EQUIPPET,this.selectedPetId);
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
      }
      
      private function unequipPet_Handler(param1:Event) : void
      {
         if(!this.isSelectPet())
         {
            return;
         }
         sendNotification(NoticeConst.CS_PET_UNEQUIPPET,this.selectedPetId);
      }
      
      private function closeHandler() : void
      {
      }
      
      private function openSlot_Handler(param1:MouseEvent) : void
      {
         var openNum:int;
         var needGold:int = 0;
         var okHandler:Function = null;
         var event:MouseEvent = param1;
         okHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num < needGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("petSys.63"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.CS_PET_OPENTRAINSLOT);
         };
         var vipDt:VIPData = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
         var proxy:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         if(proxy.getMaxSlots() <= proxy.getCurSlots())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("pet.58"),proxy.getMaxSlots()),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         openNum = MainData.getInstance().petGroupData.pet_slots + 1;
         needGold = int(vipDt.getPetOpenSlotNeedGold(openNum));
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_OpenSlot_Pet))
         {
            okHandler();
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("pet.56"),openNum,needGold),okHandler,null,0,true);
      }
      
      private function clearCDTime_Handler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_PET_CLEARCDBYGOLD);
      }
      
      private function showHandler(param1:Object) : void
      {
         GuideManager.getInstance().getRunningGuide(Step.PETTRAIN,viewComponent);
         MainData.getInstance().petGroupData.bindSetter("cd_time",this.cdTimeChange_Handler);
         checkDataAvialable(this.checkOver);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
         {
            PetSceneSprite(viewComponent).btn_brooder.visible = true;
         }
         else
         {
            PetSceneSprite(viewComponent).btn_brooder.visible = false;
         }
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,Step.PETINFO);
         var _loc1_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         this.freshPetStateData();
         PetSceneSprite(viewComponent).setData(_loc1_.getPetDic(),_loc1_.getCanGoldRapid(),_loc1_.getRapidNeedExperence(),_loc1_.getRapidGetExp(),_loc1_.getRapidByGoldNeedGold());
         MainData.getInstance().petGroupData.addEventListener(Event.CHANGE,this.changePetExpHandler);
      }
      
      private function changePetExpHandler(param1:DataEvent) : void
      {
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(param1.data);
         PetSceneSprite(viewComponent).petMoveScience.updatePetInfo(_loc2_);
         if(Boolean(PopUpCenter.containsWin(ModuleName.module_PetUpWin)) && int(param1.data) == this.selectedPetId)
         {
            PetUpWin(PopUpCenter.getWinByName(ModuleName.module_PetUpWin)).updatePetLv(_loc2_.lv,_loc2_.getPetGrowNeedLv());
         }
      }
      
      private function unFreeze_Handler(param1:Event) : void
      {
         MainData.getInstance().petGroupData.cd_status = "F";
         this.freshPetStateData();
      }
      
      private function cdTimeChange_Handler(param1:Object) : void
      {
         this.freshPetStateData();
      }
      
      private function freshPetStateData() : void
      {
         var _loc1_:PetDataProxy = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
         var _loc2_:int = _loc1_.getCDTime() - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0 && !_loc1_.canRapid())
         {
            MainData.getInstance().petGroupData.cd_status = "F";
         }
         PetSceneSprite(viewComponent).setRapid_PosData(_loc1_.getMaxSlots(),_loc1_.getCurSlots(),_loc1_.getCDTime(),_loc1_.canRapid(),_loc1_.getUserVIP(),_loc1_.getTakePetList().length);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(PetTrainingCommand,NoticeConst.CS_PET_OPENTRAINSLOT,NoticeConst.CS_PET_CLEARCDBYGOLD,NoticeConst.CS_PET_RAPIDBYGOLD,NoticeConst.CS_PET_RAPID,NoticeConst.CS_PET_STOPTRAIN,NoticeConst.CS_PET_CHANGEEGG);
         AppFacade.instance.registerMultiCommand(PetListCommand,NoticeConst.CS_PET_EQUIPPET,NoticeConst.CS_PET_UNEQUIPPET,NoticeConst.CS_PET_TRAINPET,NoticeConst.CS_PET_EVOLUTION,NoticeConst.CS_PET_FEED_Once,NoticeConst.CS_PET_FEED_ALL,NoticeConst.CS_PET_PUTINDEPOT);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_PET_OPENTRAINSLOT,NoticeConst.CS_PET_CLEARCDBYGOLD,NoticeConst.CS_PET_RAPIDBYGOLD,NoticeConst.CS_PET_RAPID,NoticeConst.CS_PET_STOPTRAIN,NoticeConst.CS_PET_CHANGEEGG);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_PET_EQUIPPET,NoticeConst.CS_PET_UNEQUIPPET,NoticeConst.CS_PET_TRAINPET,NoticeConst.CS_PET_EVOLUTION,NoticeConst.CS_PET_FEED_Once,NoticeConst.CS_PET_FEED_ALL,NoticeConst.CS_PET_PUTINDEPOT);
         MainData.getInstance().petGroupData.unBindSetter("cd_time",this.cdTimeChange_Handler);
         MainData.getInstance().petGroupData.removeEventListener(Event.CHANGE,this.changePetExpHandler);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().petGroupData];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:PetData = null;
         var _loc3_:Object = null;
         var _loc4_:Point = null;
         var _loc5_:PetDataProxy = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.SC_PET_RAPID:
               _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
               PetSceneSprite(viewComponent).petMoveScience.updatePetInfo(_loc2_);
               if(PopUpCenter.containsWin(ModuleName.module_PetUpWin))
               {
                  PetUpWin(PopUpCenter.getWinByName(ModuleName.module_PetUpWin)).updatePetLv(_loc2_.lv,_loc2_.getPetGrowNeedLv());
               }
            case NoticeConst.SC_PET_OPENSLOT:
               this.freshPetStateData();
               break;
            case NoticeConst.SC_PET_STATECHANGE:
               _loc3_ = param1.getBody();
               _loc3_.preEquip && this.updatePetState(_loc3_.preEquip);
               _loc3_.equip && this.updatePetState(_loc3_.equip);
               PetSceneSprite(viewComponent).freshSelectPetState(this.selectedPetId);
               break;
            case NoticeConst.SC_PET_ADDTO_TRAININGLIST:
            case NoticeConst.SC_PET_REMOVE_TRAININGLIST:
               PetSceneSprite(viewComponent).freshSelectPetState(this.selectedPetId);
               break;
            case NoticeConst.SC_PET_EVOLUTION:
               _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
               if(PopUpCenter.containsWin(ModuleName.module_PetUpWin))
               {
                  PetUpWin(PopUpCenter.getWinByName(ModuleName.module_PetUpWin)).setData(_loc2_,true);
               }
               this.updatePetState(int(param1.getBody()));
               PetSceneSprite(viewComponent).petMoveScience.updatePet(_loc2_);
               ButtonBehavior.setBtnStatus(PetSceneSprite(viewComponent).btn_changeEgg,_loc2_.canChangeEgg);
               PetSceneSprite(viewComponent).btn_changeEgg.buttonMode = _loc2_.canChangeEgg;
               break;
            case NoticeConst.SC_PET_FEED_Once:
               _loc4_ = this.feedPane.updateFeedNumByTempID(param1.getBody()[1]);
               this.playGrain(_loc4_,param1.getBody()[0]);
               this.updatePetState(param1.getBody()[0]);
               break;
            case NoticeConst.SC_PET_FEED_ALL:
               _loc5_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               this.feedPane.setData([]);
               _loc4_ = this.feedPane.localToGlobal(new Point(this.feedPane.btn_feedAll.x,this.feedPane.btn_feedAll.y));
               this.playGrain(_loc4_,int(param1.getBody()));
               this.updatePetState(int(param1.getBody()));
               break;
            case NoticeConst.STAGE_RESIZE:
               PetSceneSprite(viewComponent).containnerBtns.x = (Core.stgW - 486) / 2;
               PetSceneSprite(viewComponent).containnerBtns.y = Core.stgH - 86;
               PetSceneSprite(viewComponent).topMenu.x = Core.stgW - 284;
               PetSceneSprite(viewComponent).topMenu.y = 0;
               if(this.feedPane)
               {
                  this.feedPane.x = (Core.stgW - 552) / 2;
                  this.feedPane.y = Core.stgH - 187;
               }
               if(Core.stgW >= 1260)
               {
                  PetSceneSprite(viewComponent).canMoveSp.x = 0;
               }
               if(Core.stgH >= 660)
               {
                  PetSceneSprite(viewComponent).canMoveSp.y = 0;
               }
               break;
            case NoticeConst.SC_PET_PUTINDEPOT:
               if(!PetSceneSprite(viewComponent).delPet(int(param1.getBody())))
               {
                  break;
               }
               this.freshPetStateData();
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetInfoWin,ModuleParams.act_Close));
               this.clickSceneHandler(null);
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetUpWin,ModuleParams.act_Close));
               break;
            case NoticeConst.SC_PET_USEPETEGG_SUC:
            case NoticeConst.SC_PET_GETOUTDEPOT:
               if(GameScene.getCurrentScene() != GameScene.PETFARM)
               {
                  break;
               }
               _loc2_ = param1.getBody() as PetData;
               PetSceneSprite(viewComponent).addPet(_loc2_,MainData.getInstance().petGroupData.cur_pet);
               this.freshPetStateData();
               break;
            case NoticeConst.SC_PET_DETAILINFO:
            case NoticeConst.SC_PET_HERITAGEQUALITY:
               _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(param1.getBody()));
               PetSceneSprite(viewComponent).petMoveScience.updatePetInfo(_loc2_);
               break;
            case NoticeConst.SC_HIGHQUALITYPET:
               _loc5_ = facade.retrieveProxy(PetDataProxy.NAME) as PetDataProxy;
               PetSceneSprite(viewComponent).petsDataList = _loc5_.getPetDic();
               _loc6_ = param1.getBody() as Array;
               _loc7_ = 0;
               while(_loc7_ < _loc6_.length)
               {
                  _loc2_ = MainData.getInstance().petGroupData.getPetDataByPetID(String(_loc6_[_loc7_]));
                  PetSceneSprite(viewComponent).petMoveScience.updatePetInfo(_loc2_);
                  _loc7_++;
               }
               break;
            case NoticeConst.CS_DEPUT_PET_INFORM:
               _loc3_ = param1.getBody();
               if(int(_loc3_) == 1)
               {
                  PetSceneSprite(viewComponent).petTitle.visible = true;
               }
               else
               {
                  PetSceneSprite(viewComponent).petTitle.visible = false;
               }
         }
      }
      
      private function updatePetState(param1:int) : void
      {
         var _loc2_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(param1.toString());
         PetSceneSprite(viewComponent).petMoveScience.updatePetState(int(_loc2_.id),_loc2_.canUp,int(_loc2_.id) == MainData.getInstance().petGroupData.cur_pet);
      }
      
      private function playGrain(param1:Point, param2:int) : void
      {
         var _loc3_:PetRole = PetSceneSprite(viewComponent).petMoveScience.getPetRoleByID(param2);
         if(_loc3_ == null)
         {
            return;
         }
         var _loc4_:Point = new Point(_loc3_.x,_loc3_.y + _loc3_.headY / 2);
         var _loc5_:GrainMove = new GrainMove(0,"grainBlue");
         _loc5_.addEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         _loc5_.setGrain(param1,_loc4_,15,12,1.2,60,80);
      }
      
      private function grainMoveComplete(param1:Event) : void
      {
         param1.currentTarget.removeEventListener(GrainMove.PLAY_COMPLETE,this.grainMoveComplete);
         var _loc2_:PetInfoWin = PopUpCenter.getWinByName(ModuleName.module_PetInfoWin) as PetInfoWin;
         var _loc3_:PetData = MainData.getInstance().petGroupData.getPetDataByPetID(this.selectedPetId.toString());
         _loc2_ && _loc2_.updateGrowValue(_loc3_.grow_up_exp,_loc3_.getPetNextGrowNeedValue(),_loc3_.lv,_loc3_.getPetGrowNeedLv());
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PET_OPENSLOT,NoticeConst.SC_PET_STATECHANGE,NoticeConst.SC_PET_RAPID,NoticeConst.SC_PET_ADDTO_TRAININGLIST,NoticeConst.SC_PET_REMOVE_TRAININGLIST,NoticeConst.SC_PET_EVOLUTION,NoticeConst.SC_PET_FEED_Once,NoticeConst.SC_PET_FEED_ALL,NoticeConst.STAGE_RESIZE,NoticeConst.SC_PET_USEPETEGG_SUC,NoticeConst.SC_PET_DETAILINFO,NoticeConst.SC_PET_PUTINDEPOT,NoticeConst.SC_PET_GETOUTDEPOT,NoticeConst.SC_PET_HERITAGEQUALITY,NoticeConst.CS_DEPUT_PET_INFORM,NoticeConst.SC_HIGHQUALITYPET];
      }
   }
}

