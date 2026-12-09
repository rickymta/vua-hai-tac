package sailBoat.mvc.mediator
{
   import flash.events.DataEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.modules.SailBoatCabinTabLib;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import sailBoat.mvc.commands.BaseCabinCommand;
   import sailBoat.mvc.ui.BaseShipCabinWin;
   import util.Globalization;
   
   public class BaseShipCabinMediator extends PirateMediator
   {
      
      public static const NAME:String = "BaseShipCabinMediator";
      
      private var _data:Room;
      
      public function BaseShipCabinMediator(param1:Object = null)
      {
         super(NAME,param1);
         BaseShipCabinWin(param1).showHander = this.showHandler;
         BaseShipCabinWin(param1).closeHander = this.closeHandler;
         BaseShipCabinWin(param1).addEventListener(DataEvent.DATA,this.clickBtn_Handler);
         BaseShipCabinWin(param1).addEventListener(BaseShipCabinWin.UPGRADE,this.upgrade_Handler);
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().roomBuild.unBindSetter("changeBuild",this.changeBuildHandler);
         this._data = null;
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.updateCabinState(Room(param1));
         this._data = Room(param1);
         MainData.getInstance().roomBuild.bindSetter("changeBuild",this.changeBuildHandler);
         if(this._data.templete.namespace1::roomClass == RoomsLib.CAPTAIN_ROOM)
         {
            GuideManager.getInstance().getRunningGuide(Step.CAPTAIN,viewComponent);
         }
         else if(this._data.templete.namespace1::roomClass == RoomsLib.PET_ROOM)
         {
            GuideManager.getInstance().getRunningGuide(Step.PETROOM,viewComponent);
         }
         else if(this._data.templete.namespace1::roomClass == RoomsLib.TRAIN_ROOM)
         {
            GuideManager.getInstance().getRunningGuide(Step.TRAINROOM,viewComponent);
         }
      }
      
      private function changeBuildHandler(param1:Object) : void
      {
         this._data && this.updateCabinState(this._data);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CABIN_UPGRADE,BaseCabinCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CABIN_UPGRADE);
      }
      
      private function upgrade_Handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:Room = MainData.getInstance().shipData.getRoomByRoomID(int(param1.data));
         if(_loc2_.level >= MainData.getInstance().groupData.roleModle.level)
         {
            PopUpCenter.alertWin(Globalization.getString("sail.59"));
            return;
         }
         if(MainData.getInstance().userData.belly_num < _loc2_.costBelly)
         {
            PopUpCenter.alertWin(Globalization.getString("mainShip.1"),null,null,true);
            return;
         }
         if(MainData.getInstance().roomBuild.isAllFreeze())
         {
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_SailBoat_BuildCD))
            {
               sendNotification(NoticeConst.CS_SAILBOST_CLEARCD,[0,_loc2_.id]);
            }
            else
            {
               PopUpCenter.alertWin(Globalization.getString("sail.60"));
            }
            return;
         }
         sendNotification(NoticeConst.CS_CABIN_UPGRADE,_loc2_.id);
      }
      
      private function clickBtn_Handler(param1:DataEvent) : void
      {
         var _loc3_:ModuleParams = null;
         param1.stopImmediatePropagation();
         var _loc2_:String = "";
         var _loc4_:int = int(param1.data.split("_")[1]);
         var _loc5_:String = param1.data.split("_")[0];
         switch(_loc4_)
         {
            case RoomsLib.CAPTAIN_ROOM:
               if(BaseShipCabinWin.BTN_SAILING == _loc5_)
               {
                  _loc2_ = SailBoatCabinTabLib.TAB_SAILING;
               }
               else
               {
                  _loc2_ = SailBoatCabinTabLib.TAB_VASSAL;
               }
               _loc3_ = new ModuleParams(ModuleName.module_CaptainWin,ModuleParams.act_Open);
               _loc3_.data = _loc2_;
               sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
               break;
            case RoomsLib.STUDY_ROOM:
               if(_loc5_ == BaseShipCabinWin.BTN_STUDY)
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ResearchWin,0,null,true));
               }
               else
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Strengthen,ModuleParams.act_Open));
               }
               break;
            case RoomsLib.PET_ROOM:
               GameScene.enterScene(GameScene.PETFARM);
               break;
            case RoomsLib.TRAIN_ROOM:
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TrainModule,ModuleParams.act_Open));
               GuideManager.getInstance().nextStep(Step.TRAINROOM);
               break;
            case RoomsLib.KITCHEN_ROOM:
               if(_loc5_ == BaseShipCabinWin.BTN_KITCHEN)
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Kitchen,ModuleParams.act_Open));
               }
               else
               {
                  sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Order,ModuleParams.act_Open));
               }
         }
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_BaseShipCabin,ModuleParams.act_Close));
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CABIN_UPGRADE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Room = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_CABIN_UPGRADE:
               _loc2_ = MainData.getInstance().shipData.getRoomByRoomID(int(param1.getBody()));
               BaseShipCabinWin(viewComponent).setData(_loc2_,MainData.getInstance().shipData.boat_type);
               this.updateCabinState(_loc2_);
               if(_loc2_.id == RoomsLib.CAPTAIN_ROOM)
               {
                  GuideManager.getInstance().nextStep(Step.CAPTAIN);
               }
               return;
            default:
               throw new Error(param1.getName() + "该消息不处理");
         }
      }
      
      private function updateCabinState(param1:Room) : void
      {
         var _loc2_:Boolean = false;
         if(param1.level >= MainData.getInstance().groupData.roleModle.level)
         {
            BaseShipCabinWin(viewComponent).setCabinState(Globalization.getString("sail.59"),false);
         }
         else if(MainData.getInstance().roomBuild.isAllFreeze())
         {
            _loc2_ = Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_SailBoat_BuildCD));
            BaseShipCabinWin(viewComponent).setCabinState(Globalization.getString("sail.60"),_loc2_);
         }
         else if(MainData.getInstance().userData.belly_num < param1.costBelly)
         {
            BaseShipCabinWin(viewComponent).setCabinState(Globalization.getString("sail.61"),false);
         }
         else
         {
            BaseShipCabinWin(viewComponent).setCabinState(Globalization.getString("sail.62"),true);
         }
      }
   }
}

namespace namespace1 = "game.rooms.framework.interfaces:IBasicRoomInterface";
