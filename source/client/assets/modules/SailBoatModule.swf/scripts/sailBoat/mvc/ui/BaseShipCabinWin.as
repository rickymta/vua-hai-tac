package sailBoat.mvc.ui
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import sailBoat.mvc.mc.CabinMC;
   import sailBoat.mvc.mediator.BaseShipCabinMediator;
   import util.Globalization;
   
   public class BaseShipCabinWin extends PopUpWindow
   {
      
      public static const UPGRADE:String = "upgrade";
      
      public static const BTN_SAILING:String = Globalization.getString("sail.1");
      
      public static const BTN_SUBORDINATE:String = Globalization.getString("sail.2");
      
      public static const BTN_TRAINPET:String = Globalization.getString("sail.64");
      
      public static const BTN_TRAINPARTER:String = Globalization.getString("sail.65");
      
      public static const BTN_KITCHEN:String = Globalization.getString("sail.66");
      
      public static const BTN_ORDER:String = Globalization.getString("sail.67");
      
      public static const BTN_STUDY:String = Globalization.getString("sail.68");
      
      public static const BTN_STRENGTHEN:String = Globalization.getString("sail.69");
      
      private var _currentRoom:int;
      
      private var cabinMC:CabinMC;
      
      private var showHandler:Function;
      
      public function BaseShipCabinWin()
      {
         super(395,275);
         this.initUI();
         this.initMediator();
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new BaseShipCabinMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this._currentRoom = Room(param1).id;
         this.setData(Room(param1),MainData.getInstance().shipData.boat_type);
         this.showHandler && this.showHandler(Room(param1));
         this.initPaneContent(Room(param1).templete.namespace1::id);
      }
      
      private function initUI() : void
      {
         this.cabinMC = new CabinMC();
         pane.addChild(this.cabinMC);
         this.cabinMC.upgrade_btn.addEventListener(MouseEvent.CLICK,this.upgrade_Handler);
      }
      
      private function upgrade_Handler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(UPGRADE,false,false,this._currentRoom.toString()));
      }
      
      private function initButton(param1:Array) : void
      {
         param1.forEach(this.setButtonTxt);
      }
      
      private function setButtonTxt(param1:*, param2:int, param3:Array) : void
      {
         this.cabinMC["btn" + (param2 + 1)].text = param1;
         this.cabinMC["btn" + (param2 + 1)].visible = Boolean(param1 != "");
         Boolean(param1 != "") && this.cabinMC["btn" + (param2 + 1)].addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new DataEvent(DataEvent.DATA,true,false,param1.currentTarget.text + "_" + this._currentRoom));
      }
      
      private function initPaneContent(param1:int) : void
      {
         var _loc2_:Boolean = false;
         var _loc3_:Boolean = false;
         var _loc4_:Array = null;
         switch(param1)
         {
            case RoomsLib.CAPTAIN_ROOM:
               setTitleImageData(UIManager.getUISkin("title_captain").bitmapData);
               _loc2_ = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step37));
               _loc3_ = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23));
               _loc4_ = ["",""];
               if(_loc3_)
               {
                  _loc4_[1] = BTN_SUBORDINATE;
               }
               if(_loc2_)
               {
                  _loc4_[0] = BTN_SAILING;
               }
               this.initButton(_loc4_);
               break;
            case RoomsLib.STUDY_ROOM:
               setTitleImageData(UIManager.getUISkin("title_studyRoom").bitmapData);
               this.initButton([BTN_STUDY,BTN_STRENGTHEN]);
               break;
            case RoomsLib.PET_ROOM:
               setTitleImageData(UIManager.getUISkin("title_petRoom").bitmapData);
               this.initButton([BTN_TRAINPET,""]);
               break;
            case RoomsLib.TRAIN_ROOM:
               setTitleImageData(UIManager.getUISkin("title_trainRoom").bitmapData);
               this.initButton([BTN_TRAINPARTER,""]);
               break;
            case RoomsLib.GOLD_ROOM:
               setTitleImageData(UIManager.getUISkin("title_goldRoom").bitmapData);
               this.initButton(["",""]);
               break;
            case RoomsLib.TRADE_ROOM:
               setTitleImageData(UIManager.getUISkin("title_tradeRoom").bitmapData);
               this.initButton(["",""]);
               break;
            case RoomsLib.HOSPITAL_ROOM:
               setTitleImageData(UIManager.getUISkin("title_clinic").bitmapData);
               this.initButton(["",""]);
               break;
            case RoomsLib.KITCHEN_ROOM:
               setTitleImageData(UIManager.getUISkin("title_kitchen").bitmapData);
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step31))
               {
                  this.initButton([BTN_KITCHEN,BTN_ORDER]);
               }
               else
               {
                  this.initButton([BTN_KITCHEN,""]);
               }
               break;
            case RoomsLib.SAILOR_ROOM:
               setTitleImageData(UIManager.getUISkin("title_sailorRoom").bitmapData);
               this.initButton(["",""]);
               break;
            default:
               this.initButton(["",""]);
         }
      }
      
      public function setData(param1:Room, param2:int) : void
      {
         var _loc3_:String = null;
         if(param1.id < RoomsLib.SAILOR_ROOM)
         {
            this.cabinMC.icon.setData(UrlManager.getBoatRoomIcon("boat" + param2 + "/" + param1.icon));
         }
         else
         {
            _loc3_ = param1.icon + "_" + (param1.id - RoomsLib.SAILOR_ROOM + 1) + ".png";
            this.cabinMC.icon.setData(UrlManager.getBoatRoomIcon("boat" + param2 + "/" + _loc3_));
         }
         this.cabinMC.cost_txt.text = param1.costBelly.toString();
         this.cabinMC.costTime_txt.text = CountTimer.formatTime(param1.costTime,CountTimer.showType_hour_minutes_seconds);
         this.cabinMC.desc_txt.text = param1.description;
         this.cabinMC.name_txt.text = param1.name;
         this.cabinMC.lv_txt.text = "Lv." + param1.level;
      }
      
      public function setCabinState(param1:String, param2:Boolean) : void
      {
         this.cabinMC.notice_txt.text = param1;
         this.cabinMC.upgrade_btn.enabled = param2;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(BaseShipCabinMediator.NAME);
      }
   }
}

namespace namespace1 = "game.rooms.framework.interfaces:IBasicRoomInterface";
