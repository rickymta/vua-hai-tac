package pet.mvc.view
{
   import flash.display.BitmapData;
   import flash.display.DisplayObject;
   import flash.display.DisplayObjectContainer;
   import flash.display.Shape;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.pet.PetData;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.modules.town.view.PetAvatar;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import pet.mvc.mediator.PetSceneSpriteMediator;
   import pet.mvc.view.petInfo.PetMoveScience;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class PetSceneSprite extends UISprite implements IModulePart
   {
      
      public static const UNFREEZE:String = "unfreeze";
      
      public var showHandler:Function;
      
      public var closeHandler:Function;
      
      private var btn_Petfollow:ImgButton;
      
      private var btn_petRoom:ImgButton;
      
      private var btn_depot:ImgButton;
      
      private var btn_partner:ImgButton;
      
      private var btn_bag:ImgButton;
      
      private var btn_back:ImgButton;
      
      private var txt_costTime:Label;
      
      private var txt_petNum:Label;
      
      private var cd_timer:Timer;
      
      private var _second:Number;
      
      public var btn_cd:Button;
      
      public var btn_openSlot:ImgButton;
      
      public var btn_equip:ImgButton;
      
      public var btn_train:ImgButton;
      
      public var btn_stopTrain:ImgButton;
      
      public var btn_rapid:ImgButton;
      
      public var btn_goldRapid:ImgButton;
      
      public var btn_feed:ImgButton;
      
      public var btn_upLv:ImgButton;
      
      public var btn_addToDepot:ImgButton;
      
      public var btn_changeEgg:ImgButton;
      
      private var selectPet:int;
      
      public var btn_unLoad:ImgButton;
      
      public var containnerBtns:Sprite;
      
      public var topMenu:Sprite;
      
      public var petsDataList:Dictionary;
      
      public var petMoveScience:PetMoveScience;
      
      public var canMoveSp:Sprite;
      
      private var speed:int = 4;
      
      private var btn_heritage:ImgButton;
      
      public var btn_brooder:ImgButton;
      
      public var petTitle:UISkin;
      
      public function PetSceneSprite()
      {
         super();
         isLive = false;
         this.canMoveSp = new Sprite();
         addChild(this.canMoveSp);
         var _loc1_:UISkin = UIManager.getUISkin("petmodule_bg");
         this.canMoveSp.addChild(_loc1_);
         this.btn_brooder = new ImgButton(UIManager.getMultiUISkin("pet_deputy"));
         this.btn_brooder.x = 509;
         this.btn_brooder.y = 240;
         this.canMoveSp.addChild(this.btn_brooder);
         this.petTitle = UIManager.getUISkin("callupPet");
         this.petTitle.x = 585;
         this.petTitle.y = 220;
         this.canMoveSp.addChild(this.petTitle);
         if(MainData.getInstance().petDeputyData.cd_status == "F")
         {
            if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
            {
               this.petTitle.visible = true;
            }
            else
            {
               this.petTitle.visible = false;
            }
         }
         else
         {
            this.petTitle.visible = false;
         }
         this.petMoveScience = new PetMoveScience();
         this.petMoveScience.x = 30;
         this.petMoveScience.y = 50;
         this.canMoveSp.addChild(this.petMoveScience);
         var _loc2_:UISkin = UIManager.getUISkin("pet_sp_title");
         _loc2_.x = 567;
         addChild(_loc2_);
         this.petsDataList = new Dictionary();
         this.initTopMenu();
         this.initLeftState();
         this.initBottomSprite();
         this.petMoveScience.addEventListener(DataEvent.DATA,this.selectPetHandler);
         this.canMoveSp.addEventListener(MouseEvent.MOUSE_DOWN,this.downHandler);
         addEventListener(Event.REMOVED_FROM_STAGE,this.removeHandler);
         AppFacade.instance.registerMediator(new PetSceneSpriteMediator(this));
      }
      
      private function removeHandler(param1:Event) : void
      {
         if(Boolean(stage) && Boolean(stage.hasEventListener(MouseEvent.MOUSE_UP)))
         {
            stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         }
         this.canMoveSp && this.canMoveSp.stopDrag();
      }
      
      private function downHandler(param1:MouseEvent) : void
      {
         stage.addEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         var _loc2_:Number = this.canMoveSp.width - stage.stageWidth;
         var _loc3_:Number = 660 - stage.stageHeight;
         if(_loc2_ == 0 && _loc3_ == 0)
         {
            return;
         }
         this.canMoveSp.startDrag(false,new Rectangle(-_loc2_,-_loc3_,_loc2_,_loc3_));
      }
      
      private function upHandler(param1:MouseEvent) : void
      {
         stage && stage.removeEventListener(MouseEvent.MOUSE_UP,this.upHandler);
         this.canMoveSp.stopDrag();
      }
      
      private function selectPetHandler(param1:DataEvent) : void
      {
         this.selectPet = int(param1.data);
         this.freshSelectPetState(this.selectPet);
         dispatchEvent(param1);
         this.containnerBtns.visible = true;
      }
      
      private function movePet(param1:PetAvatar) : void
      {
         param1.x += this.speed;
         param1.y += this.speed;
      }
      
      private function initBottomSprite() : void
      {
         this.containnerBtns = new Sprite();
         this.containnerBtns.visible = false;
         var _loc1_:UISkin = UIManager.getUISkin("pet_btn_bg");
         this.containnerBtns.addChild(_loc1_);
         this.btn_equip = new ImgButton(UIManager.getMultiUISkin("btn_pet_equip"));
         this.btn_equip.setToolTip(Globalization.getString("expeditionWorld.120"));
         this.btn_unLoad = new ImgButton(UIManager.getMultiUISkin("btn_pet_unLoad"));
         this.btn_unLoad.visible = false;
         this.btn_train = new ImgButton(UIManager.getMultiUISkin("btn_pet_train"));
         this.btn_stopTrain = new ImgButton(UIManager.getMultiUISkin("btn_pet_stopTrain"));
         this.btn_stopTrain.visible = false;
         this.btn_rapid = new ImgButton(UIManager.getMultiUISkin("btn_pet_rapid"));
         this.btn_goldRapid = new ImgButton(UIManager.getMultiUISkin("btn_pet_goldRapid"));
         this.btn_feed = new ImgButton(UIManager.getMultiUISkin("btn_pet_feed"));
         this.btn_upLv = new ImgButton(UIManager.getMultiUISkin("btn_pet_upgrade"));
         this.btn_addToDepot = new ImgButton(UIManager.getMultiUISkin("btn_pet_ruku"));
         this.btn_addToDepot.setToolTip(Globalization.getString("petSys.32"),UISprite.RIGHT_BOTTOM);
         this.btn_changeEgg = new ImgButton(UIManager.getMultiUISkin("btn_pet_changeEgg"));
         this.btn_changeEgg.setToolTip(Globalization.getString("petSys.118"));
         this.addObject(this,this.containnerBtns,369,Core.stgH - 86);
         this.addObject(this.containnerBtns,this.btn_equip,35,10);
         this.addObject(this.containnerBtns,this.btn_unLoad,35,10);
         this.addObject(this.containnerBtns,this.btn_train,97,10);
         this.addObject(this.containnerBtns,this.btn_stopTrain,97,10);
         this.addObject(this.containnerBtns,this.btn_rapid,160,10);
         this.addObject(this.containnerBtns,this.btn_goldRapid,221,10);
         this.addObject(this.containnerBtns,this.btn_feed,283,10);
         this.addObject(this.containnerBtns,this.btn_upLv,348,10);
         this.addObject(this.containnerBtns,this.btn_addToDepot,409,10);
         this.addObject(this.containnerBtns,this.btn_changeEgg,472,1);
         this.containnerBtns.addEventListener(MouseEvent.CLICK,this.clickBottomHandler);
      }
      
      private function clickBottomHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
      }
      
      private function addObject(param1:DisplayObjectContainer, param2:DisplayObject, param3:Number, param4:Number) : void
      {
         param2.x = param3;
         param2.y = param4;
         param1.addChild(param2);
      }
      
      private function initTopMenu() : void
      {
         this.topMenu = new Sprite();
         this.topMenu.x = Core.stgW - 284;
         this.topMenu.y = 0;
         addChild(this.topMenu);
         this.btn_Petfollow = new ImgButton(UIManager.getMultiUISkin("btn_Petfollow"));
         this.btn_Petfollow.y = 68 - this.btn_Petfollow.height;
         this.btn_Petfollow.x = -228;
         this.topMenu.addChild(this.btn_Petfollow);
         this.btn_petRoom = new ImgButton(UIManager.getMultiUISkin("btn_petRoom"));
         this.btn_petRoom.y = 68 - this.btn_petRoom.height + 4;
         this.btn_petRoom.x = -152;
         this.topMenu.addChild(this.btn_petRoom);
         this.btn_heritage = new ImgButton(UIManager.getMultiUISkin("btn_pet_transfer"));
         this.btn_heritage.y = 68 - this.btn_heritage.height;
         this.btn_heritage.x = -76;
         this.topMenu.addChild(this.btn_heritage);
         this.btn_depot = new ImgButton(UIManager.getMultiUISkin("btn_petDepot"));
         this.btn_depot.y = 68 - this.btn_depot.height;
         this.btn_depot.x = 0;
         this.topMenu.addChild(this.btn_depot);
         this.btn_partner = new ImgButton(UIManager.getMultiUISkin("partner2"));
         this.btn_partner.x = 76;
         this.btn_partner.y = 68 - this.btn_partner.height;
         this.topMenu.addChild(this.btn_partner);
         this.btn_bag = new ImgButton(UIManager.getMultiUISkin("bag2"));
         this.btn_bag.x = 147;
         this.btn_bag.y = 68 - this.btn_bag.height;
         this.topMenu.addChild(this.btn_bag);
         this.btn_back = new ImgButton(UIManager.getMultiUISkin("btn_back"));
         this.btn_back.x = 215;
         this.btn_back.y = 68 - this.btn_back.height;
         this.topMenu.addChild(this.btn_back);
         this.btn_depot.addEventListener(MouseEvent.CLICK,this.openDepotHandler);
         this.btn_partner.addEventListener(MouseEvent.CLICK,this.openPartnerHandler);
         this.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.btn_back.addEventListener(MouseEvent.CLICK,this.backHandler);
         this.btn_heritage.addEventListener(MouseEvent.CLICK,this.openQualityHeritageHandler);
         this.btn_petRoom.addEventListener(MouseEvent.CLICK,this.openPetRoomHandler);
         this.btn_brooder.addEventListener(MouseEvent.CLICK,this.btn_brooderClickHandler);
         this.btn_Petfollow.addEventListener(MouseEvent.CLICK,this.openpetfollowHandler);
      }
      
      private function openpetfollowHandler(param1:MouseEvent) : void
      {
         var _loc2_:PetFollowWindow = new PetFollowWindow();
         PopUpCenter.addPopUp(PetFollowWindow.NAME,_loc2_,true,true);
      }
      
      private function btn_brooderClickHandler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
         openModule(ModuleName.DEPUTYPETWINDOW);
      }
      
      private function openPetRoomHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.MODULE_PET_ROOM);
      }
      
      private function openQualityHeritageHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_PetQualityWin);
      }
      
      private function initLeftState() : void
      {
         var _loc1_:Shape = new Shape();
         _loc1_.graphics.beginBitmapFill(new BitmapData(1,1,true,855638016));
         _loc1_.graphics.drawRoundRect(0,0,190,230,10,10);
         _loc1_.graphics.endFill();
         var _loc2_:UISkin = new UISkin(new BitmapData(_loc1_.width,_loc1_.height,true,0));
         _loc2_.bitmapData.draw(_loc1_);
         _loc2_.setSize(160,70);
         _loc2_.y = 148;
         addChild(_loc2_);
         this.txt_petNum = new Label("",TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_petNum.x = 15;
         this.txt_petNum.y = 158;
         addChild(this.txt_petNum);
         this.btn_openSlot = new ImgButton(UIManager.getMultiUISkin("btn_petSlot_add"));
         this.btn_openSlot.x = 144;
         this.btn_openSlot.y = 158;
         addChild(this.btn_openSlot);
         var _loc3_:Label = new Label(Globalization.getString("petSys.1"),TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc3_.x = 15;
         _loc3_.y = 188;
         addChild(_loc3_);
         this.txt_costTime = new Label(Globalization.getString("UserStateModule.16"),TextFormatLib.format_Verdana_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.txt_costTime.x = 72;
         this.txt_costTime.y = 188;
         addChild(this.txt_costTime);
         this.btn_cd = new Button("",TextFormatLib.format_Verdana_0x00FF00_12px,15,UIManager.getMultiUISkin("btn_CD"));
         this.btn_cd.x = 142;
         this.btn_cd.y = 191;
         this.btn_cd.visible = false;
         addChild(this.btn_cd);
         this.cd_timer = new Timer(1000);
         this.cd_timer.addEventListener(TimerEvent.TIMER,this.timerChange_Handler);
      }
      
      private function timerChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:int = this._second - TimeManager.getInstance().getTime() / 1000;
         if(_loc2_ <= 0)
         {
            this.cd_timer.stop();
            this.cd_timer.reset();
            this.txt_costTime.text = Globalization.getString("UserStateModule.16");
            this.btn_cd.visible = false;
            dispatchEvent(new Event(UNFREEZE));
         }
         else
         {
            this.txt_costTime.text = CountTimer.formatTime(_loc2_,CountTimer.showType_hour_minutes_seconds);
         }
      }
      
      public function setRapid_PosData(param1:int, param2:int, param3:int, param4:Boolean, param5:int, param6:int) : void
      {
         this.btn_openSlot.setToolTip(StringUtil.substitute(Globalization.getString("petSys.47"),param5,param1));
         this.txt_petNum.text = StringUtil.substitute(Globalization.getString("petSys.2"),param6,param2);
         if(param4)
         {
            this.txt_costTime.textColor = ColorLib.color_00FF00;
         }
         else
         {
            this.txt_costTime.textColor = ColorLib.red;
         }
         this._second = param3;
         var _loc7_:int = this._second - TimeManager.getInstance().getTime() / 1000;
         if(_loc7_ > 0)
         {
            this.txt_costTime.text = CountTimer.formatTime(_loc7_,CountTimer.showType_hour_minutes_seconds);
            this.cd_timer.reset();
            this.cd_timer.start();
            this.btn_cd.visible = true;
         }
         else
         {
            this.cd_timer.stop();
            this.txt_costTime.text = Globalization.getString("UserStateModule.16");
            this.btn_cd.visible = false;
         }
      }
      
      public function setData(param1:Dictionary, param2:Boolean, param3:int, param4:int, param5:int) : void
      {
         this.petsDataList = param1;
         this.btn_goldRapid.filters = param2 ? [] : [FilterLib.enbaleFilter];
         if(!param2)
         {
            this.btn_goldRapid.setToolTip(Globalization.getString("petSys.33"),UISprite.RIGHT_BOTTOM);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_goldRapid,MouseEvent.CLICK);
         }
         else
         {
            this.btn_goldRapid.setToolTip(StringUtil.substitute(Globalization.getString("petSys.35"),param5),UISprite.RIGHT_BOTTOM);
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.btn_goldRapid);
         }
         this.petMoveScience.setData(param1,MainData.getInstance().petGroupData.cur_pet);
         this.btn_rapid.setToolTip(StringUtil.substitute(Globalization.getString("petSys.34"),param3,param4),UISprite.RIGHT_BOTTOM);
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step43))
         {
            this.btn_upLv.filters = [];
            this.btn_feed.filters = [];
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.btn_upLv);
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.btn_feed);
            this.btn_upLv.setToolTip(StringUtil.substitute(Globalization.getString("petSys.52"),param3,param4),UISprite.RIGHT_BOTTOM);
            this.btn_feed.setToolTip(StringUtil.substitute(Globalization.getString("petSys.51"),param3,param4),UISprite.RIGHT_BOTTOM);
         }
         else
         {
            this.btn_upLv.filters = [FilterLib.enbaleFilter];
            this.btn_feed.filters = [FilterLib.enbaleFilter];
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_upLv,MouseEvent.CLICK);
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_feed,MouseEvent.CLICK);
            this.btn_upLv.setToolTip(StringUtil.substitute(Globalization.getString("petSys.50"),param3,param4),UISprite.RIGHT_BOTTOM);
            this.btn_feed.setToolTip(StringUtil.substitute(Globalization.getString("petSys.50"),param3,param4),UISprite.RIGHT_BOTTOM);
         }
      }
      
      public function delPet(param1:int) : Boolean
      {
         if(!this.petsDataList[param1])
         {
            return false;
         }
         if(this.selectPet == param1)
         {
            this.selectPet = null;
            this.containnerBtns.visible = false;
         }
         delete this.petsDataList[param1];
         this.petMoveScience.delPet(param1);
         return true;
      }
      
      public function addPet(param1:PetData, param2:int) : void
      {
         this.petsDataList[param1.id] = param1;
         this.petMoveScience.addPet(param1,param2);
      }
      
      public function freshSelectPetState(param1:int) : void
      {
         var _loc2_:Boolean = Boolean(MainData.getInstance().petGroupData.cur_pet == int(param1));
         this.btn_equip.visible = !_loc2_;
         this.btn_unLoad.visible = _loc2_;
         var _loc3_:Boolean = Boolean(PetData(this.petsDataList[param1]).train_start_time);
         this.btn_train.visible = !_loc3_;
         this.btn_stopTrain.visible = _loc3_;
      }
      
      private function backHandler(param1:MouseEvent) : void
      {
         this.petMoveScience.clearAll();
         this.selectPet = 0;
         this.containnerBtns.visible = false;
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetInfoWin,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetUpWin,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetDepotWin,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_PetQualityWin,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_PET_ROOM,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_PET_NATURESKILL_UP,ModuleParams.act_Close,null));
         GameScene.closeScene(GameScene.PETFARM);
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DEPUTYPETWINDOW,ModuleParams.act_Close,null));
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_PETDEPUT_NATURESKILL_UP,ModuleParams.act_Close,null));
         GuideManager.getInstance().nextStep(Step.PETTRAIN);
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this);
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_backPack);
      }
      
      private function openPartnerHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function openDepotHandler(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_PetDepotWin);
      }
      
      public function show(param1:Object) : void
      {
         this.showHandler && this.showHandler(param1);
      }
      
      public function close() : void
      {
         this.closeHandler && this.closeHandler();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
         super.dispose();
         AppFacade.instance.removeMediator(PetSceneSpriteMediator.NAME);
      }
   }
}

