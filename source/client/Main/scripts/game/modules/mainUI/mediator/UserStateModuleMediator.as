package game.modules.mainUI.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.data.ship.ShipData;
   import game.data.state.RoomBuildGroupState;
   import game.data.state.RoomBuilding;
   import game.manager.XmlManager;
   import game.modules.guide.view.GuideArrow;
   import game.modules.mainUI.component.StateItemRender;
   import game.modules.mainUI.data.NoticeInfoLib;
   import game.modules.mainUI.data.StateInfo;
   import game.modules.mainUI.data.StateLib;
   import game.modules.mainUI.view.UserStateModule;
   import game.modules.research.view.ResearchWinMediator;
   import game.modules.speedCD.BattleArenaCDCommand;
   import game.modules.world.utils.WordMapUtil;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.Room;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class UserStateModuleMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.mainUI.mediator.UserStateModuleMediator";
      
      private var _showResouce:Boolean;
      
      private var _newWorld_ResourceHold:int = -1;
      
      private var _newWorld_ResourceRob:int = -1;
      
      private var _delayCount:Number = 3600000;
      
      private var _timer:Timer;
      
      private var firstLog:Boolean = true;
      
      public function UserStateModuleMediator(param1:Object = null)
      {
         super(NAME,param1);
         UserStateModule(param1).showHandler = this.showHandler;
         UserStateModule(param1).closeHandler = this.closeHandler;
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().strengthenCD.unBindSetter("reinforce_time",this.reinforceChange);
         MainData.getInstance().strengthenCD.unBindSetter("reinforce_freeze",this.reinforceChange);
         MainData.getInstance().studyCD.unBindSetter("cdOverTime",this.studyCDChange);
         MainData.getInstance().studyCD.unBindSetter("cd_status",this.studyCDChange);
         MainData.getInstance().userData.unBindSetter("fight_cdtime",this.battleCDChange);
         MainData.getInstance().userData.unBindSetter("cur_execution",this.battleCDChange);
         MainData.getInstance().userData.unBindSetter("protect_cdtime",this.protectCDChange);
         MainData.getInstance().captainData.unBindSetter("cd_time",this.captainCDChange);
         MainData.getInstance().captainData.unBindSetter("sail_times",this.captainCDChange);
         MainData.getInstance().trainHeroGroup.unBindSetter("cd_time",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.unBindSetter("cd_status",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.unBindSetter("changeTrainHero",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.unBindSetter("train_slots",this.trainHeroCDChange);
         MainData.getInstance().kitchenData.unBindSetter("cook_times",this.produceCDChange);
         MainData.getInstance().kitchenData.unBindSetter("cook_accumulate",this.produceCDChange);
         MainData.getInstance().kitchenData.unBindSetter("cook_cd_time",this.produceCDChange);
         MainData.getInstance().userData.unBindSetter("vip",this.updateRoomBuildHandler);
         MainData.getInstance().roomBuild.unBindSetter("changeBuild",this.roomBuildChange);
         MainData.getInstance().kitchenData.unBindSetter("order_times",this.orderStateChange);
         MainData.getInstance().kitchenData.unBindSetter("be_order_times",this.orderStateChange);
         MainData.getInstance().kitchenData.unBindSetter("order_accumulate",this.orderStateChange);
         MainData.getInstance().resourceHoldState.unBindSetter("due_times",this.resourceHoldStateChange);
         MainData.getInstance().userData.unBindSetter("prestige_num",this.resourceHoldStateUpdate);
      }
      
      public function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.chckOver);
      }
      
      private function chckOver() : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,Core.stg);
         this.freshData();
         MainData.getInstance().strengthenCD.bindSetter("reinforce_time",this.reinforceChange);
         MainData.getInstance().strengthenCD.bindSetter("reinforce_freeze",this.reinforceChange);
         MainData.getInstance().studyCD.bindSetter("cdOverTime",this.studyCDChange);
         MainData.getInstance().studyCD.bindSetter("cd_status",this.studyCDChange);
         MainData.getInstance().userData.bindSetter("fight_cdtime",this.battleCDChange);
         MainData.getInstance().userData.bindSetter("cur_execution",this.battleCDChange);
         MainData.getInstance().userData.bindSetter("protect_cdtime",this.protectCDChange);
         MainData.getInstance().captainData.bindSetter("cd_time",this.captainCDChange);
         MainData.getInstance().captainData.bindSetter("sail_times",this.captainCDChange);
         MainData.getInstance().captainData.bindProperty("sail_times",MainData.getInstance().exitTipsData,"boatCount");
         MainData.getInstance().trainHeroGroup.bindSetter("cd_time",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.bindSetter("cd_status",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.bindSetter("changeTrainHero",this.trainHeroCDChange);
         MainData.getInstance().trainHeroGroup.bindSetter("train_slots",this.trainHeroCDChange);
         MainData.getInstance().kitchenData.bindSetter("cook_times",this.produceCDChange);
         MainData.getInstance().kitchenData.bindSetter("cook_accumulate",this.produceCDChange);
         MainData.getInstance().kitchenData.bindSetter("cook_cd_time",this.produceCDChange);
         MainData.getInstance().userData.bindSetter("vip",this.updateRoomBuildHandler);
         MainData.getInstance().roomBuild.bindSetter("changeBuild",this.roomBuildChange);
         MainData.getInstance().kitchenData.bindSetter("order_times",this.orderStateChange);
         MainData.getInstance().kitchenData.bindSetter("be_order_times",this.orderStateChange);
         MainData.getInstance().kitchenData.bindSetter("order_accumulate",this.orderStateChange);
         MainData.getInstance().userData.bindSetter("arena_cdtime",this.arenaStateChange);
         MainData.getInstance().userData.bindSetter("can_arena_num",this.arenaStateChange);
         MainData.getInstance().resourceHoldState.bindSetter("due_times",this.resourceHoldStateChange);
         MainData.getInstance().groupData.roleModle.bindSetter("level",this.userLevelChange);
      }
      
      private function userLevelChange(param1:Object) : void
      {
         if(MainData.getInstance().groupData.roleModle.level == 30)
         {
            this.sendAddSailBoat();
         }
      }
      
      private function resourceHoldStateUpdate(param1:Object) : void
      {
         if(!param1)
         {
            return;
         }
         if(int(param1) > Config.REASOURCE_HOLD_OPENNEED && GameScene.getCurrentScene() == GameScene.TOWN)
         {
            this.freshData();
         }
      }
      
      private function resourceHoldStateChange(param1:Array) : void
      {
         if(!param1)
         {
            return;
         }
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.REASOURCE_HOLD_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createResourceHoldInfo(param1[0],1));
         var _loc3_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.REASOURCE_HOLD_CD + "_1"));
         _loc3_ && _loc3_.setStateData(this.createResourceHoldInfo(param1[1],1));
      }
      
      private function arenaStateChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.BATTLE_AREA_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.BATTLE_AREA_CD)[0]);
      }
      
      private function freshData() : void
      {
         var _loc3_:StateInfo = null;
         var _loc4_:Number = NaN;
         var _loc5_:StateItemRender = null;
         UserStateModule(viewComponent).clearAllChild(UserStateModule(viewComponent).container);
         var _loc1_:Array = this.getShowData();
         var _loc2_:int = 0;
         if(_loc1_.length == 0)
         {
            UserStateModule(viewComponent).visible = false;
            return;
         }
         UserStateModule(viewComponent).visible = true;
         for each(_loc3_ in _loc1_)
         {
            _loc5_ = new StateItemRender();
            _loc5_.name = _loc3_.stateID + "_" + _loc3_.buildID;
            _loc5_.setStateData(_loc3_,this.isTown());
            _loc5_.x = 5;
            _loc5_.y = _loc2_ * (_loc5_.height + 5);
            _loc5_.addEventListener(StateItemRender.OPENMODULE,this.openModuleHandler);
            _loc5_.addEventListener(StateItemRender.SPEED_CD,this.speedCD_Handler);
            _loc5_.addEventListener(StateItemRender.OPENBUILDING,this.openBuild_Handler);
            _loc5_.addEventListener(StateItemRender.ENTER_GAMESCIENCE,this.enterGameScenceHandler);
            _loc5_.addEventListener(StateItemRender.BUILD_CDOVER,this.buildCDOverHandler);
            _loc5_.addEventListener(StateItemRender.FRESH_STATE,this.freshStateHandler);
            _loc5_.addEventListener(StateItemRender.OPEN_ARENA,this.openGameArena);
            UserStateModule(viewComponent).container.addChild(_loc5_);
            _loc2_++;
         }
         _loc4_ = UserStateModule(viewComponent).container.height + 30;
         UserStateModule(viewComponent).scrollbg.height = UserStateModule(viewComponent).container.height;
         UserStateModule(viewComponent).bg.height = _loc4_ > 250 ? 250 : _loc4_;
         UserStateModule(viewComponent).scrollPane.scrollTo(0);
      }
      
      private function isTown() : Boolean
      {
         var _loc1_:int = GameScene.getCurrentScene();
         return _loc1_ == GameScene.TOWN || _loc1_ == GameScene.WORLDBOSS || _loc1_ == GameScene.CLUB;
      }
      
      private function openGameArena(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         sendNotification(NoticeConst.AUTOWAY_CLEAR);
         GameScene.enterScene(GameScene.GAMEARENA);
      }
      
      private function freshStateHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = int(param1.data);
         var _loc3_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(_loc2_ + "_0"));
         _loc3_ && _loc3_.setStateData(this.createStateInfo([],_loc2_)[0]);
      }
      
      private function buildCDOverHandler(param1:DataEvent) : void
      {
      }
      
      private function enterGameScenceHandler(param1:DataEvent) : void
      {
         GameScene.enterScene(GameScene.SAILBOAT);
      }
      
      private function roomBuildChange(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:RoomBuilding = null;
         var _loc4_:StateItemRender = null;
         if(param1 == null)
         {
            return;
         }
         if(GameScene.getCurrentScene() == GameScene.SAILBOAT)
         {
            _loc2_ = int((param1 as Array)[0]);
            _loc3_ = (param1 as Array)[1];
            _loc4_ = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.ROOMBUILDING_CD + "_" + _loc2_));
            (_loc4_) && _loc4_.setStateData(this.createBuildStateInfo(_loc3_,_loc2_),this.isTown());
            return;
         }
         this.freshData();
      }
      
      private function updateRoomBuildHandler(param1:Object) : void
      {
         if(GameScene.getCurrentScene() == GameScene.SAILBOAT)
         {
            this.freshData();
         }
      }
      
      private function openBuild_Handler(param1:Event) : void
      {
         var needGold:int = 0;
         var confirmOpenHandler:Function = null;
         var event:Event = param1;
         confirmOpenHandler = function():void
         {
            if(MainData.getInstance().userData.gold_num > needGold)
            {
               sendNotification(NoticeConst.CS_SAILBOST_ADDNEWBUILDLIST);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.notOpenBuildList,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         };
         var curLen:int = int(MainData.getInstance().roomBuild.getBuilding().length);
         needGold = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip).getOpenBuilding_gold(curLen + 1);
         var listID:int = int(event.currentTarget.name.split("_")[1]);
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.openBuildList,needGold),confirmOpenHandler,null,0,true);
      }
      
      private function orderStateChange(param1:Object) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step31))
         {
            MainData.getInstance().exitTipsData.orderCount = MainData.getInstance().kitchenData.surOrderTimes;
         }
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.ORDER_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.ORDER_CD)[0]);
      }
      
      private function produceCDChange(param1:Object) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step36))
         {
            MainData.getInstance().exitTipsData.cookCount = MainData.getInstance().kitchenData.surplusTimes;
         }
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.PRODUCE_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.PRODUCE_CD)[0]);
      }
      
      private function trainHeroCDChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.TRAINHERO_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.TRAINHERO_CD)[0]);
      }
      
      private function captainCDChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.SAILING_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.SAILING_CD)[0]);
      }
      
      private function protectCDChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.PROTECT_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.PROTECT_CD)[0]);
      }
      
      private function battleCDChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.BATTLE_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.BATTLE_CD)[0]);
      }
      
      private function studyCDChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.STUDY_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.STUDY_CD)[0]);
      }
      
      private function reinforceChange(param1:Object) : void
      {
         var _loc2_:StateItemRender = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.STRENGTHEN_CD + "_0"));
         _loc2_ && _loc2_.setStateData(this.createStateInfo([],StateLib.STRENGTHEN_CD)[0]);
      }
      
      private function openModuleHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,Core.stg);
         var _loc2_:String = param1.data.split("|")[0];
         var _loc3_:int = int(param1.data.split("|")[1]);
         var _loc4_:int = _loc3_ == StateLib.ACTIVESTATISTICS ? 1 : 0;
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(_loc2_,ModuleParams.act_Open,_loc4_,true));
      }
      
      private function speedCD_Handler(param1:DataEvent) : void
      {
         var okFun:Function;
         var value:Number = NaN;
         var gold:int = 0;
         var event:DataEvent = param1;
         if(event.data.split("|")[0] == NoticeConst.CS_SCITECH_CLEARCDTIMEBYGOLD)
         {
            okFun = function():void
            {
               sendNotification(event.data.split("|")[0],event.data.split("|")[1]);
            };
            value = MainData.getInstance().studyCD.cdOverTime - TimeManager.getInstance().getTime() / 1000;
            gold = Math.ceil(value / ResearchWinMediator.itemTime) >> 0;
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("Globalization.213"),gold),okFun,null,0,true);
            return;
         }
         sendNotification(event.data.split("|")[0],event.data.split("|")[1]);
      }
      
      private function createStateInfo(param1:Array, param2:int, param3:Boolean = false) : Array
      {
         var _loc5_:RoomBuildGroupState = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         var _loc8_:VIPData = null;
         var _loc9_:uint = 0;
         var _loc10_:int = 0;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:int = 0;
         var _loc17_:int = 0;
         var _loc18_:int = 0;
         var _loc19_:Array = null;
         var _loc20_:int = 0;
         var _loc4_:StateInfo = new StateInfo();
         _loc4_.stateID = param2;
         switch(param2)
         {
            case StateLib.BATTLE_CD:
               _loc4_.stateName = Globalization.battleState;
               _loc4_.cdOverTime = MainData.getInstance().userData.fight_cdtime;
               _loc4_.freeze = Boolean(MainData.getInstance().userData.cur_execution <= 0);
               break;
            case StateLib.BATTLE_AREA_CD:
               _loc4_.stateName = Globalization.arenaState;
               _loc4_.cdOverTime = MainData.getInstance().userData.arena_cdtime;
               _loc4_.freeze = Boolean(MainData.getInstance().userData.can_arena_num <= 0);
               break;
            case StateLib.SAILING_CD:
               _loc4_.stateName = Globalization.sailState;
               _loc4_.cdOverTime = MainData.getInstance().captainData.cd_time;
               _loc4_.freeze = Boolean(MainData.getInstance().captainData.sail_times == 0);
               break;
            case StateLib.PRODUCE_CD:
               _loc4_.stateName = Globalization.kitchenState;
               _loc4_.cdOverTime = MainData.getInstance().kitchenData.cook_cd_time;
               _loc4_.freeze = Boolean(MainData.getInstance().kitchenData.surplusTimes <= 0);
               break;
            case StateLib.ROOMBUILDING_CD:
               _loc5_ = MainData.getInstance().roomBuild;
               _loc6_ = _loc5_.getBuilding();
               _loc7_ = _loc5_.usedBuildingNum();
               _loc8_ = VIPManager.instance.getVIPDataByVIP(MainData.getInstance().userData.vip);
               _loc9_ = 0;
               if(param3)
               {
                  _loc4_.stateID = param2;
                  _loc4_.stateName = StringUtil.substitute(Globalization.roomState,_loc7_,_loc6_.length);
                  _loc4_.freeze = _loc5_.isAllFreeze();
                  if(this.firstLog)
                  {
                     this.firstLog = false;
                     this.timeComHandler(null);
                  }
               }
               else
               {
                  _loc20_ = _loc8_.getBuildingNum();
                  while(_loc9_ < _loc20_)
                  {
                     param1.push(this.createBuildStateInfo(_loc6_[_loc9_],_loc9_));
                     _loc9_++;
                  }
                  _loc4_ = null;
               }
               break;
            case StateLib.STRENGTHEN_CD:
               MainData.getInstance().strengthenCD.checkTimeOver();
               _loc4_.stateName = Globalization.strengthenState;
               _loc4_.cdOverTime = MainData.getInstance().strengthenCD.reinforce_time;
               _loc4_.freeze = Boolean(MainData.getInstance().strengthenCD.reinforce_freeze);
               break;
            case StateLib.STUDY_CD:
               _loc4_.stateName = Globalization.studyState;
               _loc4_.cdOverTime = MainData.getInstance().studyCD.cdOverTime;
               _loc4_.freeze = MainData.getInstance().studyCD.isFreeze();
               break;
            case StateLib.TRAINHERO_CD:
               MainData.getInstance().trainHeroGroup.checkTimeOver();
               _loc10_ = MainData.getInstance().trainHeroGroup.trainNum;
               _loc11_ = MainData.getInstance().trainHeroGroup.train_slots;
               _loc4_.stateName = StringUtil.substitute(Globalization.trainState,_loc10_,_loc11_);
               _loc4_.cdOverTime = MainData.getInstance().trainHeroGroup.cd_time;
               _loc4_.freeze = MainData.getInstance().trainHeroGroup.isFreeze();
               break;
            case StateLib.PROTECT_CD:
               _loc4_.stateName = Globalization.protectState;
               _loc4_.cdOverTime = MainData.getInstance().userData.protect_cdtime;
               break;
            case StateLib.ORDER_CD:
               _loc12_ = MainData.getInstance().kitchenData.order_times;
               _loc13_ = MainData.getInstance().kitchenData.maxOrder;
               _loc14_ = MainData.getInstance().kitchenData.be_order_times;
               _loc15_ = MainData.getInstance().kitchenData.receiveOrderTotal;
               _loc16_ = MainData.getInstance().kitchenData.surOrderTimes;
               _loc17_ = MainData.getInstance().kitchenData.surBeorderTimes;
               if(_loc16_ <= 0 && _loc17_ <= 0)
               {
                  _loc4_.stateName = Globalization.orderOver;
               }
               else
               {
                  _loc4_.stateName = StringUtil.substitute(Globalization.orderState,_loc16_,_loc17_);
               }
               break;
            case StateLib.ACTIVESTATISTICS:
               _loc4_.stateName = Globalization.getString("UserStateModule.29");
               _loc4_.freeze = false;
               break;
            case StateLib.REASOURCE_CD:
               _loc18_ = int(XmlManager.taojinXml.elements()[0].@dayPlunderCount);
               _loc4_.stateName = StringUtil.substitute(Globalization.getString("UserStateModule.32"),_loc18_ - WordMapUtil.plunder_time);
               _loc4_.cdOverTime = WordMapUtil.plunder_cd;
               _loc4_.freeze = _loc18_ == WordMapUtil.plunder_time;
               break;
            case StateLib.REASOURCE_HOLD_CD:
               _loc19_ = MainData.getInstance().resourceHoldState.due_times;
               param1.push(this.createResourceHoldInfo(_loc19_[0],0));
               if(MainData.getInstance().userData.prestige_num >= Config.REASOURCE_HOLD_OPENNEED)
               {
                  param1.push(this.createResourceHoldInfo(_loc19_[1],1));
                  MainData.getInstance().userData.unBindSetter("prestige_num",this.resourceHoldStateUpdate);
               }
               else
               {
                  MainData.getInstance().userData.bindSetter("prestige_num",this.resourceHoldStateUpdate);
               }
               _loc4_ = null;
               break;
            case StateLib.NEWWORLD_REASOURCE_ROB:
               if(this._newWorld_ResourceRob == 0)
               {
                  _loc4_.stateName = Globalization.getString("UserStateModule.39");
               }
               else
               {
                  _loc4_.stateName = StringUtil.substitute(Globalization.getString("UserStateModule.35"),this._newWorld_ResourceRob);
               }
               break;
            case StateLib.NEWWORLD_REASOURCE_HOLD:
               if(this._newWorld_ResourceHold == 0)
               {
                  _loc4_.stateName = Globalization.getString("UserStateModule.40");
               }
               else
               {
                  _loc4_.stateName = StringUtil.substitute(Globalization.getString("UserStateModule.36"),this._newWorld_ResourceHold);
               }
         }
         _loc4_ && param1.push(_loc4_);
         return param1;
      }
      
      private function timeComHandler(param1:TimerEvent) : void
      {
         if(this._timer != null)
         {
            this._timer.stop();
            this._timer = null;
         }
         this.sendAddSailBoat();
         this._timer = new Timer(this._delayCount);
         this._timer.addEventListener(TimerEvent.TIMER,this.timeComHandler);
         this._timer.start();
      }
      
      private function sendAddSailBoat() : void
      {
         var _loc6_:Room = null;
         var _loc7_:Room = null;
         var _loc1_:RoomBuildGroupState = MainData.getInstance().roomBuild;
         var _loc2_:ShipData = MainData.getInstance().shipData;
         var _loc3_:Dictionary = _loc2_.getAllRoom();
         var _loc4_:Boolean = false;
         var _loc5_:Boolean = true;
         for each(_loc6_ in _loc3_)
         {
            if(_loc6_.level < MainData.getInstance().groupData.roleModle.level)
            {
               _loc4_ = true;
               break;
            }
            _loc4_ = false;
         }
         for each(_loc7_ in _loc3_)
         {
            if(_loc7_.costBelly > MainData.getInstance().userData.belly_num)
            {
               _loc5_ = false;
               break;
            }
            _loc5_ = true;
         }
         if(!_loc1_.isAllFreeze() && _loc4_ && _loc5_)
         {
            if(GameScene.getCurrentScene() == GameScene.TOWN)
            {
               sendNotification(NoticeConst.ADD_SAILBOAT,NoticeInfoLib.UPGRAD_BOAT);
            }
            else
            {
               this.firstLog = true;
            }
         }
      }
      
      private function createBuildStateInfo(param1:RoomBuilding, param2:int) : StateInfo
      {
         var _loc3_:StateInfo = new StateInfo();
         _loc3_.stateID = StateLib.ROOMBUILDING_CD;
         _loc3_.buildID = param2;
         _loc3_.stateName = Globalization.roomBuild;
         if(param1)
         {
            _loc3_.cdOverTime = param1.endTime;
            _loc3_.freeze = param1.isFreeze();
            _loc3_.open = true;
         }
         else
         {
            _loc3_.open = false;
         }
         return _loc3_;
      }
      
      private function createResourceHoldInfo(param1:int, param2:int) : StateInfo
      {
         param1 = param1 ? param1 : 0;
         var _loc3_:StateInfo = new StateInfo();
         _loc3_.stateID = StateLib.REASOURCE_HOLD_CD;
         _loc3_.buildID = param2;
         _loc3_.stateName = Globalization.getString("UserStateModule.33");
         _loc3_.cdOverTime = param1;
         return _loc3_;
      }
      
      private function getShowData() : Array
      {
         var _loc1_:Array = [];
         switch(GameScene.getCurrentScene())
         {
            case GameScene.COPY:
            case GameScene.HEROCOPY:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.16");
               this.createStateInfo(_loc1_,StateLib.BATTLE_CD);
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.TRAINHERO_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.STUDY_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  this.createStateInfo(_loc1_,StateLib.STRENGTHEN_CD);
               }
               return _loc1_;
            case GameScene.PORT:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.17");
               this.createStateInfo(_loc1_,StateLib.BATTLE_CD);
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.TRAINHERO_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.STUDY_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step31))
               {
                  this.createStateInfo(_loc1_,StateLib.ORDER_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  this.createStateInfo(_loc1_,StateLib.STRENGTHEN_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step29))
               {
                  this.createStateInfo(_loc1_,StateLib.PROTECT_CD);
               }
               return _loc1_;
            case GameScene.RESAREA:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.18");
               this.createStateInfo(_loc1_,StateLib.BATTLE_CD);
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.TRAINHERO_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.STUDY_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  this.createStateInfo(_loc1_,StateLib.STRENGTHEN_CD);
               }
               if(this._showResouce)
               {
                  this.createStateInfo(_loc1_,StateLib.REASOURCE_CD);
               }
               return _loc1_;
            case GameScene.NEW_WORLD_MINE_MODULE:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.18");
               this.createStateInfo(_loc1_,StateLib.BATTLE_CD);
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.TRAINHERO_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.STUDY_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  this.createStateInfo(_loc1_,StateLib.STRENGTHEN_CD);
               }
               if(this._newWorld_ResourceHold != -1)
               {
                  this.createStateInfo(_loc1_,StateLib.NEWWORLD_REASOURCE_HOLD);
               }
               if(this._newWorld_ResourceRob != -1)
               {
                  this.createStateInfo(_loc1_,StateLib.NEWWORLD_REASOURCE_ROB);
               }
               return _loc1_;
            case GameScene.SAILBOAT:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.19");
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
               {
                  this.createStateInfo(_loc1_,StateLib.ROOMBUILDING_CD);
               }
               return _loc1_;
            case GameScene.TOWN:
            case GameScene.WORLDBOSS:
            case GameScene.CLUB:
               UserStateModule(viewComponent).stateTitle.text = Globalization.getString("ui.20");
               this.createStateInfo(_loc1_,StateLib.BATTLE_CD);
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.TRAIN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.TRAINHERO_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.KITCHEN_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.PRODUCE_CD);
               }
               if(MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.STUDY_ROOM))
               {
                  this.createStateInfo(_loc1_,StateLib.STUDY_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step37))
               {
                  this.createStateInfo(_loc1_,StateLib.SAILING_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step2))
               {
                  this.createStateInfo(_loc1_,StateLib.STRENGTHEN_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step23))
               {
                  this.createStateInfo(_loc1_,StateLib.REASOURCE_HOLD_CD);
               }
               if(GameScene.getCurrentScene() != GameScene.WORLDBOSS && MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step39))
               {
                  this.createStateInfo(_loc1_,StateLib.ACTIVESTATISTICS);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step19))
               {
                  this.createStateInfo(_loc1_,StateLib.BATTLE_AREA_CD);
               }
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
               {
                  this.createStateInfo(_loc1_,StateLib.ROOMBUILDING_CD,true);
               }
               return _loc1_;
            default:
               UserStateModule(viewComponent).stateTitle.text = "";
               return [];
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CLEAR_ARENA_CD,BattleArenaCDCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CLEAR_ARENA_CD);
      }
      
      override protected function dataSource() : Array
      {
         var _loc1_:Array = [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().shipData,MainData.getInstance().trainHeroGroup,MainData.getInstance().strengthenCD,MainData.getInstance().studyCD,MainData.getInstance().closeGoldNoticeData,MainData.getInstance().exitTipsData];
         switch(GameScene.getCurrentScene())
         {
            case GameScene.SAILBOAT:
            case GameScene.TOWN:
            case GameScene.CLUB:
            case GameScene.WORLDBOSS:
               _loc1_.push(MainData.getInstance().kitchenData);
               _loc1_.push(MainData.getInstance().captainData);
               _loc1_.push(MainData.getInstance().roomBuild);
               _loc1_.push(MainData.getInstance().resourceHoldState);
         }
         return _loc1_;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [RoomsLib.getNoticeName(RoomsLib.STUDY_ROOM),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step2),RoomsLib.getNoticeName(RoomsLib.KITCHEN_ROOM),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step37),RoomsLib.getNoticeName(RoomsLib.TRAIN_ROOM),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step31),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step29),OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step39),NoticeConst.RESOURCEINFO_CHANGE,NoticeConst.SC_PORT_RESETPLUNDERCDBYGOLD,NoticeConst.NEW_WORLD_MINE_PLUNDER_TIMES_REMAINING,NoticeConst.NEW_WORLD_MINE_OCCUPATION_TIMES_REMAINING];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:StateItemRender = null;
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step37):
               checkDataAvialable(this.chckOver);
               sendNotification(NoticeConst.GUIDE_ARROW,[GuideArrow.LEFT,Core.stg,Globalization.getString("ui.21"),[160,200]]);
               break;
            case RoomsLib.getNoticeName(RoomsLib.STUDY_ROOM):
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step2):
            case RoomsLib.getNoticeName(RoomsLib.KITCHEN_ROOM):
            case RoomsLib.getNoticeName(RoomsLib.TRAIN_ROOM):
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step31):
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step29):
               checkDataAvialable(this.chckOver);
               break;
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step39):
               this.freshData();
               break;
            case NoticeConst.RESOURCEINFO_CHANGE:
            case NoticeConst.SC_PORT_RESETPLUNDERCDBYGOLD:
               if(GameScene.getCurrentScene() == GameScene.RESAREA)
               {
                  this._showResouce = true;
                  _loc2_ = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.REASOURCE_CD + "_0"));
                  if(_loc2_)
                  {
                     _loc2_.setStateData(this.createStateInfo([],StateLib.REASOURCE_CD)[0]);
                  }
                  else
                  {
                     this.freshData();
                  }
               }
               break;
            case NoticeConst.NEW_WORLD_MINE_OCCUPATION_TIMES_REMAINING:
               this._newWorld_ResourceHold = int(param1.getBody());
               _loc2_ = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.NEWWORLD_REASOURCE_HOLD + "_0"));
               if(_loc2_)
               {
                  _loc2_.setStateData(this.createStateInfo([],StateLib.NEWWORLD_REASOURCE_HOLD)[0]);
               }
               else
               {
                  this.freshData();
               }
               break;
            case NoticeConst.NEW_WORLD_MINE_PLUNDER_TIMES_REMAINING:
               this._newWorld_ResourceRob = int(param1.getBody());
               _loc2_ = StateItemRender(UserStateModule(viewComponent).container.getChildByName(StateLib.NEWWORLD_REASOURCE_ROB + "_0"));
               if(_loc2_)
               {
                  _loc2_.setStateData(this.createStateInfo([],StateLib.NEWWORLD_REASOURCE_ROB)[0]);
               }
               else
               {
                  this.freshData();
               }
         }
      }
   }
}

