package sailBoat.mvc.mediator
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.ship.ShipData;
   import game.manager.AssetManager;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import sailBoat.mvc.commands.OpenCabinCommand;
   import sailBoat.mvc.proxy.CabinProxy;
   import sailBoat.mvc.ui.SailBoatMap;
   import sailBoat.mvc.ui.SailBoatWindow;
   import util.Globalization;
   
   public class SailBoatWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "SailBoatWinMediator";
      
      private var _boatMap:SailBoatMap;
      
      private var _url:String;
      
      private var loading:int;
      
      public function SailBoatWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         SailBoatWindow(param1).showHandler = this.showHandler;
         SailBoatWindow(param1).closeHandler = this.closeHandler;
         SailBoatWindow(param1).disposeHandler = this.closeHandler;
         SailBoatWindow(param1).backTown.addEventListener(MouseEvent.CLICK,this.backTownHandler);
         SailBoatWindow(param1).btn_transform.addEventListener(MouseEvent.CLICK,this.transformHandler);
      }
      
      private function transformHandler(param1:MouseEvent) : void
      {
         var _loc4_:String = null;
         var _loc2_:ShipData = MainData.getInstance().shipData;
         var _loc3_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(this.getBoatOpenStepsByBoatType(_loc2_.boat_type)));
         if(_loc2_.taskID == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("sail.44"),_loc4_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         _loc4_ = String(XmlManager.taskConf[_loc2_.taskID].@taskName);
         if(!_loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("sail.42"),_loc4_),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc5_:ModuleParams = new ModuleParams(ModuleName.module_BaseShipCabin,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc5_);
         sendNotification(NoticeConst.CS_REFIT_SAILBOAT);
         GuideManager.getInstance().nextStep(Step.SHIP_BACKGROUND);
      }
      
      private function backTownHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_BaseShipCabin,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         GuideManager.getInstance().nextStep(Step.SHIP_BACKGROUND);
         GameScene.closeScene(GameScene.SAILBOAT);
      }
      
      private function closeHandler() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this._boatMap);
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,viewComponent);
         Core.dataLib.disposeData(this._url);
         if(!this._boatMap)
         {
            return;
         }
         this._boatMap.dispose();
         this._boatMap.parent && this._boatMap.parent.removeChild(this._boatMap);
         this._boatMap = null;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.showWin_Handler);
      }
      
      private function showWin_Handler() : void
      {
         var _loc1_:ShipData = MainData.getInstance().shipData;
         this._url = UrlManager.getBoatSwf(_loc1_.boat_type);
         if(Core.dataLib.chkData(this._url))
         {
            this.loadedHandler();
         }
         else
         {
            this.loading = 0;
            sendNotification(NoticeConst.CONTROL_LOADING_START);
            Core.dataLib.load([this._url],this.loadedHandler,this.loadingHandler);
         }
         SailBoatWindow(viewComponent).setData(_loc1_.boadName,_loc1_.boat_type);
      }
      
      private function loadingHandler() : void
      {
         if(this.loading < 99)
         {
            this.loading += 9;
         }
         sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[this.loading,Globalization.getString("sail.63")]);
      }
      
      private function getBoatOpenStepsByBoatType(param1:int) : int
      {
         switch(param1)
         {
            case 1:
               return OpenSwitchEnum.step30;
            case 2:
               return OpenSwitchEnum.step33;
            case 3:
               return OpenSwitchEnum.step34;
            case 4:
               return null;
            default:
               return null;
         }
      }
      
      private function loadedHandler() : void
      {
         sendNotification(NoticeConst.CONTROL_LOADING_CONTEXT,[100,Globalization.getString("sail.63")]);
         sendNotification(NoticeConst.CONTROL_LOADING_END);
         var _loc1_:MovieClip = Core.dataLib.getObject(this._url) as MovieClip;
         var _loc2_:ShipData = MainData.getInstance().shipData;
         this._boatMap = new SailBoatMap();
         this._boatMap.x = Core.stgW / 2;
         this._boatMap.y = Core.stgH / 2;
         this._boatMap.setBoatRoomUI(_loc1_,_loc2_.getAllRoom());
         this.updateAllBoatRoomState();
         this._boatMap.addEventListener(SailBoatMap.OPEN_ROOM,this.openRoom_Handler);
         this._boatMap.addEventListener(SailBoatMap.OPEN_NEW_CABIN,this.openNewCabin_Handler);
         this._boatMap.parent || SailBoatWindow(viewComponent).mapUI.addChild(this._boatMap);
         GuideManager.getInstance().getRunningGuide(Step.SHIP_BACKGROUND,viewComponent);
         GuideManager.getInstance().getRunningGuide(Step.SHIP,this._boatMap);
      }
      
      private function openNewCabin_Handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         sendNotification(NoticeConst.CS_OPEN_SAILBOAT_CABIN,param1.text);
      }
      
      private function updateAllBoatRoomState() : void
      {
         var _loc1_:Array = this.getRoomOpenSteps();
         var _loc2_:int = int(_loc1_.length);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            this.updateRoomState(_loc3_);
            _loc3_++;
         }
      }
      
      private function updateRoomState(param1:int) : void
      {
         if(!this._boatMap)
         {
            return;
         }
         var _loc2_:ShipData = MainData.getInstance().shipData;
         var _loc3_:Array = this.getRoomOpenSteps();
         if(_loc2_.getRoomByRoomID(param1))
         {
            this._boatMap.setRoomState(param1,SailBoatMap.OPEN);
            return;
         }
         if(!_loc3_[param1])
         {
            return;
         }
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(_loc3_[param1]))
         {
            if(RoomsLib.SAILOR_ROOM == param1)
            {
               if(_loc2_.getRoomByRoomID(RoomsLib.CAPTAIN_ROOM))
               {
                  this._boatMap.setRoomState(param1,SailBoatMap.CANOPEN);
               }
               else
               {
                  this._boatMap.setRoomState(param1,SailBoatMap.CLOSE);
               }
            }
            else
            {
               this._boatMap.setRoomState(param1,SailBoatMap.CANOPEN);
            }
         }
         else
         {
            this._boatMap.setRoomState(param1,SailBoatMap.CLOSE);
         }
      }
      
      private function getRoomOpenSteps() : Array
      {
         return [null,OpenSwitchEnum.step6,OpenSwitchEnum.step36,OpenSwitchEnum.step9,OpenSwitchEnum.step16,OpenSwitchEnum.step33,OpenSwitchEnum.step12,OpenSwitchEnum.step10,OpenSwitchEnum.step32,OpenSwitchEnum.step6,OpenSwitchEnum.step30,OpenSwitchEnum.step33];
      }
      
      private function clickSailorHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.currentTarget.name);
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.module_BaseShipCabin);
         _loc3_.isCenter = true;
         _loc3_.data = MainData.getInstance().shipData.getRoomByRoomID(_loc2_);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
      }
      
      private function openRoom_Handler(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(_loc2_ != RoomsLib.SAILOR_ROOM || _loc2_ != RoomsLib.GOLD_ROOM || _loc2_ != RoomsLib.TRADE_ROOM)
         {
            GuideManager.getInstance().nextStep(Step.SHIP);
         }
         var _loc3_:ModuleParams = new ModuleParams(ModuleName.module_BaseShipCabin);
         _loc3_.isCenter = true;
         _loc3_.data = MainData.getInstance().shipData.getRoomByRoomID(_loc2_);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc3_);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step36),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step9),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step16),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step12),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step32),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step30),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step10),RoomsLib.getNoticeName(RoomsLib.CAPTAIN_ROOM),NoticeConst.SC_OPEN_SAILBOAT_CABIN,NoticeConst.STAGE_RESIZE,NoticeConst.SC_CABIN_UPGRADE,NoticeConst.SHOW_GREEN_ARROW];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var roomID:int = 0;
         var mc:MovieClip = null;
         var room:DisplayObject = null;
         var notification:INotification = param1;
         switch(notification.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6):
               this.updateRoomState(RoomsLib.CAPTAIN_ROOM);
               this.updateRoomState(RoomsLib.SAILOR_ROOM);
               break;
            case RoomsLib.getNoticeName(RoomsLib.CAPTAIN_ROOM):
               this.updateRoomState(RoomsLib.SAILOR_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step36):
               this.updateRoomState(RoomsLib.KITCHEN_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step9):
               this.updateRoomState(RoomsLib.TRAIN_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step16):
               this.updateRoomState(RoomsLib.PET_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step12):
               this.updateRoomState(RoomsLib.STUDY_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step32):
               this.updateRoomState(RoomsLib.GOLD_ROOM);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step30):
               this.updateRoomState(RoomsLib.SAILOR_ROOM + 1);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step10):
               this.updateRoomState(RoomsLib.HOSPITAL_ROOM);
               break;
            case NoticeConst.SC_OPEN_SAILBOAT_CABIN:
               if(roomID != RoomsLib.SAILOR_ROOM || roomID != RoomsLib.GOLD_ROOM || roomID != RoomsLib.TRADE_ROOM)
               {
                  sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this._boatMap);
               }
               roomID = int(notification.getBody());
               this._boatMap.setRoomState(roomID,SailBoatMap.OPENING);
               mc = AssetManager.getMc("MC_OpenCabin");
               room = this._boatMap.getRoomOpenMC(roomID);
               mc.x = room.x + room.width / 2;
               mc.y = room.y + room.height / 2;
               room.parent && room.parent.addChild(mc);
               mc.addEventListener("over",function overHandler(param1:Event):void
               {
                  param1.stopImmediatePropagation();
                  mc.stop();
                  mc.parent && mc.parent.removeChild(mc);
                  updateRoomState(roomID);
                  if(roomID != RoomsLib.SAILOR_ROOM || roomID != RoomsLib.GOLD_ROOM || roomID != RoomsLib.TRADE_ROOM)
                  {
                     GuideManager.getInstance().nextStep(Step.SHIP);
                  }
               });
               break;
            case NoticeConst.STAGE_RESIZE:
               if(!this._boatMap)
               {
                  return;
               }
               this._boatMap.x = Core.stgW / 2;
               this._boatMap.y = Core.stgH / 2;
               break;
            case NoticeConst.SC_CABIN_UPGRADE:
               this.updateAllBoatRoomState();
               break;
            case NoticeConst.SHOW_GREEN_ARROW:
               this.updateAllBoatRoomState();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().groupData,MainData.getInstance().shipData,MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(OpenCabinCommand,NoticeConst.CS_OPEN_SAILBOAT_CABIN,NoticeConst.CS_REFIT_SAILBOAT);
         facade.registerProxy(new CabinProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_OPEN_SAILBOAT_CABIN);
         facade.removeProxy(CabinProxy.NAME);
         this._boatMap = null;
      }
   }
}

