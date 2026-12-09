package treasure.ui
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.manager.UrlManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.treasure.TreasureConfigManager;
   import game.xmlParsers.treasure.TreasureManager;
   import mmo.*;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.event.ListEvent;
   import mx.utils.StringUtil;
   import treasure.events.RobEvent;
   import treasure.events.RobNpcEvent;
   import treasure.events.TreasureEvent;
   import treasure.mediator.TreasureMediator;
   import treasure.proxy.MyTreasureModel;
   import treasure.proxy.TreasureReturnModel;
   import util.Globalization;
   import util.dt.DateTime;
   import util.dt.RealTimer;
   import util.dt.RealTimerEvent;
   import util.time.TimeManager;
   
   public class TreasureRetureScene extends UISprite implements IModulePart
   {
      
      private static var SHOWINFO:String = "SHOWINFO";
      
      private static var ADDFRIEND:String = "ADDFRIEND";
      
      private static var TEAM:String = "TEAM";
      
      private static var SHIELD:String = "SHIELD";
      
      public var ui:TreasureRetureSceneUI;
      
      private var realTimerBoatMoving:RealTimer;
      
      private var realTimerReturnResidue:RealTimer;
      
      private var realTimerRobResidue:RealTimer;
      
      private var realTimerPlayHunt:RealTimer;
      
      public var isRobCDing:Boolean = false;
      
      public var showHandle:Function;
      
      public var npcBoats:Array = [];
      
      private var needGold:int;
      
      public var blackGold:int;
      
      public var npcBoatIdArr:Array = [];
      
      public var blackBoatId:int;
      
      public var currentImmediatelyArrivedCostGold:int = 0;
      
      public var currentImmediatelyRobCostGold:int = 0;
      
      private var link:TextEvent;
      
      private var isBoatHided:Boolean = false;
      
      private var isSwaped:Boolean = false;
      
      private var robMsgNum:int;
      
      private var robMsgs:Array;
      
      private var testArr:Array = [];
      
      private const Y_SPAN:int = 5;
      
      private const Y_SCOPE:int = 360;
      
      private const COUNT:int = 72;
      
      private var boatArrMap:Object;
      
      private var yIds:Array;
      
      private const oceanWidth:uint = 1000;
      
      private const returnTime:int = 1200000;
      
      private const returnNpcTime:int = 1800000;
      
      private const speed:Number = 0.0008333333333333334;
      
      private var sd:Number = 0.0005555555555555556;
      
      private const SHIP_WIDTH:int = 75;
      
      private const MIN_X_SPAN:int = 5;
      
      public function TreasureRetureScene()
      {
         super();
         this.isLive = false;
         this.ui = new TreasureRetureSceneUI();
         addChild(this.ui);
         this.realTimerBoatMoving = new RealTimer(int.MAX_VALUE);
         this.realTimerBoatMoving.addEventListener(RealTimerEvent.RealTimer,this.rbm);
         this.realTimerReturnResidue = new RealTimer();
         this.realTimerReturnResidue.addEventListener(RealTimerEvent.RealTimer,this.onReturnRealTimer);
         this.realTimerReturnResidue.addEventListener(RealTimerEvent.Complete,this.onRealTimerReturnComplete);
         this.realTimerRobResidue = new RealTimer();
         this.realTimerRobResidue.addEventListener(RealTimerEvent.RealTimer,this.onRobRealtimer);
         this.realTimerRobResidue.addEventListener(RealTimerEvent.Complete,this.onRealTimerRobComplete);
         this.realTimerPlayHunt = new RealTimer(TreasureConfigManager.playHuntLag,null,500);
         this.realTimerPlayHunt.addEventListener(RealTimerEvent.Complete,this.onrealTimerPlayHuntComplete);
         this.ui.btnImmediatelyArrived.visible = false;
         this.ui.btnExchange.addEventListener(MouseEvent.CLICK,this.openExchangeHandler);
         this.ui.btnHunt.addEventListener(MouseEvent.CLICK,this.onbtnHuntClick);
         this.ui.btnImmediatelyArrived.addEventListener(MouseEvent.CLICK,this.onBtnImmediatelyArrivedClick);
         this.ui.btnImmediatelyRob.addEventListener(MouseEvent.CLICK,this.onBtnImmediatelyRobClick);
         this.ui.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.ui.btn_treasureShip.addEventListener(MouseEvent.CLICK,this.onBtntreasureShipClick);
         this.ui.btnImmediatelyArrived.addEventListener(MouseEvent.MOUSE_OVER,this.onArrivedMouseOver);
         this.ui.btnImmediatelyRob.addEventListener(MouseEvent.MOUSE_OVER,this.onImmediatelyRobMouseOver);
         this.ui.btnLeave.addEventListener(MouseEvent.CLICK,this.onBtnLeave);
         this.ui.btnHideBoat.addEventListener(MouseEvent.CLICK,this.onBtnHideBoatClick);
         this.ui.btnShowBoat.addEventListener(MouseEvent.CLICK,this.onBtnHideBoatClick);
         this.ui.txtMsg.addEventListener(TextEvent.LINK,this.onLink);
         this.ui.txtMsg.addEventListener(MouseEvent.CLICK,this.onTxtMsgClick);
         this.robMsgs = new Array();
         this.robMsgNum = TreasureConfigManager.robMsgNum;
         AppFacade.instance.registerMediator(new TreasureMediator(this));
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function openExchangeHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.OPEN_EXCHANGE_HAT_CLOAD));
      }
      
      private function onrealTimerPlayHuntComplete(param1:RealTimerEvent) : void
      {
         this.ui.treasureHuntCartoon.visible = true;
         this.ui.treasureHuntCartoon.play();
         this.realTimerPlayHunt.reset();
      }
      
      public function show(param1:Object) : void
      {
         this.ui.btnHunt.visible = false;
         this.showHandle(param1);
         this.boatArrMap = new Object();
         this.isBoatHided = false;
         this.ui.btnHideBoat.visible = true;
         this.ui.btnShowBoat.visible = false;
      }
      
      public function close() : void
      {
         this.realTimerBoatMoving.reset();
         this.realTimerReturnResidue.reset();
         this.realTimerRobResidue.reset();
         this.realTimerPlayHunt.reset();
         this.ui.txtMsg.text = "";
         this.clearOceanChild();
         this.boatArrMap = null;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(TreasureMediator.NAME);
      }
      
      private function onArrivedMouseOver(param1:MouseEvent) : void
      {
         this.ui.btnImmediatelyArrived.setToolTip(StringUtil.substitute(Globalization.getString("treasure.3"),this.currentImmediatelyArrivedCostGold.toString()));
      }
      
      private function onImmediatelyRobMouseOver(param1:MouseEvent) : void
      {
         this.ui.btnImmediatelyRob.setToolTip(StringUtil.substitute(Globalization.getString("treasure.4"),this.currentImmediatelyRobCostGold.toString()));
      }
      
      private function onTxtMsgClick(param1:MouseEvent) : void
      {
         if(!this.link)
         {
            return;
         }
         var _loc2_:int = int(this.link.text.split("~")[0]);
         var _loc3_:String = this.link.text.split("~")[1];
         if(_loc2_ == MainData.getInstance().userData.uid)
         {
            return;
         }
         Menu.createMenu().addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
         var _loc4_:Point = new Point(this.ui.stage.mouseX + 10,this.ui.stage.mouseY);
         Menu.show(_loc4_.x,_loc4_.y,this.getMenuData(_loc2_,_loc3_));
         this.link = null;
      }
      
      private function onLink(param1:TextEvent) : void
      {
         this.link = param1;
      }
      
      private function getMenuData(param1:int, param2:String) : Array
      {
         return [{
            "label":Globalization.getString("menu.1"),
            "data":SHOWINFO,
            "target":param1
         },{
            "label":Globalization.getString("menu.6"),
            "data":ADDFRIEND,
            "target":param1
         },{
            "label":Globalization.getString("menu.10"),
            "data":"chat",
            "target":param1,
            "uname":param2
         },{
            "label":Globalization.getString("menu.11"),
            "data":TEAM,
            "target":param1
         },{
            "label":Globalization.getString("menu.4"),
            "data":SHIELD,
            "target":param1
         }];
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         Menu.hide();
         var _loc2_:int = int(param1.data.target);
         switch(param1.data.data)
         {
            case "chat":
               AppFacade.instance.sendNotification(NoticeConst.CHAT_PRIVATECHAT,[_loc2_,param1.data.uname]);
               break;
            case SHOWINFO:
               AppFacade.instance.sendNotification(NoticeConst.CS_USER_GETUSER_DETAILINFOBYYID,[_loc2_,UserBaseInfoGroup.instance.getUNameByUID(_loc2_)]);
               break;
            case ADDFRIEND:
               AppFacade.instance.sendNotification(NoticeConst.ADD_FRIEND,_loc2_);
               break;
            case SHIELD:
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK,_loc2_);
         }
      }
      
      private function onBtnHideBoatClick(param1:MouseEvent) : void
      {
         var _loc2_:Boat = null;
         var _loc3_:uint = 0;
         if(this.isBoatHided)
         {
            _loc3_ = 0;
            while(_loc3_ < this.ui.ocean.numChildren)
            {
               _loc2_ = this.ui.ocean.getChildAt(_loc3_) as Boat;
               _loc2_.visible = true;
               _loc3_++;
            }
            this.ui.btnShowBoat.visible = false;
            this.ui.btnHideBoat.visible = true;
            this.isBoatHided = false;
         }
         else
         {
            _loc3_ = 0;
            while(_loc3_ < this.ui.ocean.numChildren)
            {
               _loc2_ = this.ui.ocean.getChildAt(_loc3_) as Boat;
               if(_loc2_.trm)
               {
                  if(TreasureManager.getTreasure(_loc2_.trm.treasureId).treasureLevel < TreasureConfigManager.treasureNormalLimitLevel && _loc2_.trm.uid != MainData.getInstance().userData.uid)
                  {
                     _loc2_.visible = false;
                  }
               }
               _loc3_++;
            }
            this.ui.btnShowBoat.visible = true;
            this.ui.btnHideBoat.visible = false;
            this.isBoatHided = true;
         }
      }
      
      private function onMouseMove(param1:MouseEvent) : void
      {
         if(this.mouseX > Core.stgW - 430 && mouseY > Core.stgH - 140)
         {
            if(!this.isSwaped)
            {
               this.ui.swapChildren(this.ui.robMsgContainer,this.ui.ocean);
               this.isSwaped = true;
            }
         }
         else if(this.isSwaped)
         {
            this.ui.swapChildren(this.ui.robMsgContainer,this.ui.ocean);
            this.isSwaped = false;
         }
      }
      
      private function onSpCoverRollOver(param1:MouseEvent) : void
      {
         this.ui.swapChildren(this.ui.sp,this.ui.ocean);
      }
      
      private function onBtnImmediatelyRobClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.IMMEDIATELY_ROB));
      }
      
      private function onBtnLeave(param1:MouseEvent) : void
      {
         this.npcBoats = [];
         dispatchEvent(new TreasureEvent(TreasureEvent.LEAVE));
      }
      
      private function onBtnImmediatelyArrivedClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.IMMEDIATELY_ARRIVED));
      }
      
      private function onbtnHuntClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.OPEN_CHOOSE_TREASURE_MAP));
      }
      
      private function onBtntreasureShipClick(param1:MouseEvent) : void
      {
         dispatchEvent(new TreasureEvent(TreasureEvent.OPEN_TREASURE_SHIP));
      }
      
      private function onRealTimerReturnComplete(param1:RealTimerEvent) : void
      {
         this.ui.lblRetureTime.text = "00:00";
         this.currentImmediatelyArrivedCostGold = 0;
         this.ui.btnImmediatelyArrived.visible = true;
      }
      
      private function onRealTimerRobComplete(param1:RealTimerEvent) : void
      {
         this.ui.lblNextRobTime.text = Globalization.dangqiankedaqie;
         this.ui.btnImmediatelyRob.visible = false;
         this.isRobCDing = false;
         this.currentImmediatelyRobCostGold = 0;
      }
      
      public function clearRobCD() : void
      {
         this.realTimerRobResidue.reset();
         this.ui.lblNextRobTime.text = Globalization.dangqiankedaqie;
         this.ui.btnImmediatelyRob.visible = false;
         this.isRobCDing = false;
      }
      
      public function clearReturnCDAndHideBtnImmediately() : void
      {
         this.realTimerReturnResidue.reset();
         this.ui.btnImmediatelyArrived.visible = false;
      }
      
      public function setHuntUIsByResidueHuntTimes(param1:int) : void
      {
         if(param1 <= 0)
         {
            this.ui.btnHunt.visible = false;
            this.ui.lblRetureTime.text = Globalization.getString("treasure.29");
         }
         else
         {
            this.ui.btnHunt.visible = true;
            this.ui.lblRetureTime.text = Globalization.dangqiankexunbao;
         }
      }
      
      private function onRobRealtimer(param1:RealTimerEvent) : void
      {
         this.ui.lblNextRobTime.text = StringUtil.substitute(Globalization.xiacidajie,DateTime.getYYMMSSText(this.realTimerRobResidue.residueTime));
         this.currentImmediatelyRobCostGold = (int(this.realTimerRobResidue.residueUnitCount / 60) + 1) * TreasureConfigManager.robCostGoldPerSecond;
      }
      
      private function onReturnRealTimer(param1:RealTimerEvent) : void
      {
         this.ui.lblRetureTime.text = StringUtil.substitute(Globalization.fanghangshengyushijian,DateTime.getYYMMSSText(this.realTimerReturnResidue.residueTime));
         this.currentImmediatelyArrivedCostGold = (int(this.realTimerReturnResidue.residueUnitCount / 60) + 1) * TreasureConfigManager.returnCostGoldPerSecond;
         this.ui.btnImmediatelyArrived.visible = true;
      }
      
      private function rbm(param1:RealTimerEvent) : void
      {
         var _loc2_:Boat = null;
         var _loc3_:uint = 0;
         while(_loc3_ < this.ui.ocean.numChildren)
         {
            _loc2_ = this.ui.ocean.getChildAt(_loc3_) as Boat;
            if(_loc2_.data)
            {
               _loc2_.x += this.sd * param1.pastUnitCount * 1000;
            }
            else
            {
               _loc2_.x += this.speed * param1.pastUnitCount * 1000;
            }
            if(_loc2_.x >= this.oceanWidth)
            {
               _loc2_.data && _loc2_.dispatchEvent(new Event("over"));
               this.ui.ocean.removeChildAt(_loc3_);
            }
            _loc3_++;
         }
      }
      
      private function onBoatRollOut(param1:MouseEvent) : void
      {
         this.ui.ctrlRobTip.visible = false;
      }
      
      public function startRealTimerBoatMoving() : void
      {
         this.realTimerBoatMoving.start();
      }
      
      public function setRobMsg(param1:String) : void
      {
         var _loc2_:String = null;
         this.addTxtToRobMsgs(param1);
         this.ui.txtMsg.htmlText = "";
         for each(_loc2_ in this.robMsgs)
         {
            this.ui.txtMsg.htmlText += _loc2_ + "<br />";
         }
         this.ui.txtMsg.height = this.ui.txtMsg.textHeight + 20;
         this.ui.sp.nowUpdateUI();
         this.ui.sp.scrollTo(1);
      }
      
      private function addTxtToRobMsgs(param1:String) : void
      {
         var _loc2_:int = int(this.robMsgs.length);
         if(_loc2_ >= this.robMsgNum)
         {
            this.robMsgs.shift();
         }
         var _loc3_:int = this.testArr.indexOf(param1);
         if(_loc3_ == -1)
         {
            this.robMsgs.push(param1);
            this.testArr.push(param1);
         }
         else if(this.testArr.indexOf(param1,_loc3_ + 1) == -1)
         {
            this.robMsgs.push(param1);
            this.testArr.push(param1);
         }
      }
      
      public function setMyTreasureContent(param1:MyTreasureModel) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if(param1.isReturn)
         {
            this.ui.lblRetureTime.text = Globalization.dangqiankexunbao;
            this.ui.btnHunt.visible = true;
            this.ui.btnImmediatelyArrived.visible = false;
         }
         else if(_loc2_ >= param1.endTime)
         {
            this.ui.lblRetureTime.text = "00:00";
            this.currentImmediatelyArrivedCostGold = 0;
            this.ui.btnImmediatelyArrived.visible = true;
         }
         else
         {
            this.startReturn(param1.endTime - _loc2_);
            this.ui.btnHunt.visible = false;
         }
         if(_loc2_ >= param1.robCdTime)
         {
            this.ui.lblNextRobTime.text = Globalization.dangqiankedaqie;
            this.ui.btnImmediatelyRob.visible = false;
            this.isRobCDing = false;
         }
         else
         {
            this.startRobCountDown(param1.robCdTime - _loc2_);
            this.ui.btnImmediatelyRob.visible = true;
         }
         if(param1.residueHuntTimes <= 0)
         {
            this.ui.btnHunt.visible = false;
            this.ui.lblRetureTime.text = Globalization.getString("treasure.29");
         }
         this.ui.lblCanRobTimes.text = StringUtil.substitute(Globalization.jinridajie,param1.residueRobTimes);
         this.setHuntContent(param1.residueHuntTimes);
         this.ui.lblNpcRobTimes.text = StringUtil.substitute(Globalization.getString("npcboat.5"),param1.robNpcTims);
      }
      
      public function setHuntContent(param1:int) : void
      {
         var maxNum:int = 0;
         var huntTimes:int = param1;
         maxNum = int(XmlManager.getXml("top_limit").children().(@id == Config.TOPLIMIT_TREASURE).@topLimit);
         huntTimes = huntTimes < 0 ? 0 : huntTimes;
         huntTimes = huntTimes > 15 ? 15 : huntTimes;
         this.ui.lblCanHuntTimes.text = StringUtil.substitute(Globalization.getString("treasure.28"),huntTimes + "/" + maxNum);
      }
      
      public function startReturn(param1:int) : void
      {
         this.realTimerReturnResidue.reset();
         this.realTimerReturnResidue.totalTime = param1;
         this.realTimerReturnResidue.start();
         this.ui.btnHunt.visible = false;
      }
      
      public function startRobCountDown(param1:int) : void
      {
         this.realTimerRobResidue.reset();
         this.realTimerRobResidue.totalTime = param1;
         this.realTimerRobResidue.start();
         this.isRobCDing = true;
         this.ui.btnImmediatelyRob.visible = true;
      }
      
      public function playHuntCartoon() : void
      {
         this.realTimerPlayHunt.start();
      }
      
      private function onBoatClick(param1:MouseEvent) : void
      {
         var _loc2_:Boat = param1.currentTarget as Boat;
         var _loc3_:int = int(_loc2_.name);
         this.ui.ctrlRobTip.visible && (this.ui.ctrlRobTip.visible = false);
         dispatchEvent(new RobEvent(RobEvent.ROB,_loc3_));
      }
      
      private function onBoatRollOver(param1:MouseEvent) : void
      {
         var _loc2_:Boat = param1.target as Boat;
         var _loc3_:Point = this.getCtrlRobTipPosition(_loc2_);
         this.ui.ctrlRobTip.x = _loc3_.x;
         this.ui.ctrlRobTip.y = _loc3_.y;
         this.ui.ctrlRobTip.visible = true;
         this.ui.ctrlRobTip.lblGuildName.text = _loc2_.trm.guildName;
         this.ui.ctrlRobTip.lblLevel.text = "Lv." + _loc2_.trm.level.toString();
         this.ui.ctrlRobTip.lblName.text = _loc2_.trm.name;
         this.ui.ctrlRobTip.lblResidueTime.text = DateTime.getYYMMSSText(_loc2_.trm.returnEndTime - TimeManager.getInstance().getTime());
         this.ui.ctrlRobTip.lblRobedTimes.text = _loc2_.trm.robbedTimes.toString();
         this.ui.ctrlRobTip.lblTreasureMapName.text = TreasureManager.getTreasure(_loc2_.trm.treasureId).name;
         this.ui.ctrlRobTip.lblTreasureMapName.textColor = ItemQualityInfo.getQualityColor(TreasureManager.getTreasure(_loc2_.trm.treasureId).treasureLevel);
         this.ui.ctrlRobTip.lbldajiehuode.visible = true;
         if(_loc2_.trm.uid == MainData.getInstance().userData.uid)
         {
            this.ui.ctrlRobTip.qiangguangle.visible = false;
            this.ui.ctrlRobTip.sw.visible = this.ui.ctrlRobTip.beili.visible = this.ui.ctrlRobTip.lblBelly.visible = this.ui.ctrlRobTip.lblPrestige.visible = true;
            this.ui.ctrlRobTip.lblBelly.text = int(Math.ceil(TreasureManager.getTreasure(_loc2_.trm.treasureId).belly * (1 - _loc2_.trm.robbedIncome / 100))).toString();
            this.ui.ctrlRobTip.lblPrestige.text = int(Math.ceil(TreasureManager.getTreasure(_loc2_.trm.treasureId).prestige * (1 - _loc2_.trm.robbedIncome / 100))).toString();
            this.ui.ctrlRobTip.lbldajiehuode.text = Globalization.getString("treasure.5");
         }
         else
         {
            this.ui.ctrlRobTip.qiangguangle.visible = false;
            this.ui.ctrlRobTip.sw.visible = this.ui.ctrlRobTip.beili.visible = this.ui.ctrlRobTip.lblBelly.visible = this.ui.ctrlRobTip.lblPrestige.visible = true;
            this.ui.ctrlRobTip.lblBelly.text = int(TreasureManager.getTreasure(_loc2_.trm.treasureId).belly * _loc2_.trm.robIncome).toString();
            this.ui.ctrlRobTip.lblPrestige.text = int(TreasureManager.getTreasure(_loc2_.trm.treasureId).prestige * _loc2_.trm.robIncome).toString();
            if(_loc2_.trm.robbedTimes >= 2)
            {
               this.ui.ctrlRobTip.qiangguangle.visible = true;
               this.ui.ctrlRobTip.lbldajiehuode.visible = false;
               this.ui.ctrlRobTip.sw.visible = this.ui.ctrlRobTip.beili.visible = this.ui.ctrlRobTip.lblBelly.visible = this.ui.ctrlRobTip.lblPrestige.visible = false;
            }
            this.ui.ctrlRobTip.lbldajiehuode.text = Globalization.getString("treasure.6");
         }
         if(_loc2_.trm.guildId == MainData.getInstance().userData.guild_id)
         {
            this.ui.ctrlRobTip.lblGuildName.setTextFormat(TextFormatLib.format_0x00FF00_12px);
         }
         else
         {
            this.ui.ctrlRobTip.lblGuildName.setTextFormat(TextFormatLib.format_0xFFFFFF_12px);
         }
      }
      
      private function getCtrlRobTipPosition(param1:Boat) : Point
      {
         var _loc2_:Rectangle = param1.getBounds(param1.parent);
         var _loc3_:Point = param1.parent.localToGlobal(new Point(_loc2_.x + _loc2_.width + 2,_loc2_.y + _loc2_.height + 2));
         _loc3_.x > Core.stgW - this.ui.ctrlRobTip.width - 3 && (_loc3_.x = Core.stgW - this.ui.ctrlRobTip.width - 3);
         _loc3_.x < 0 && (_loc3_.x = 0);
         _loc3_.y > Core.stgH - this.ui.ctrlRobTip.height && (_loc3_.y = _loc3_.y - (param1.height + this.ui.ctrlRobTip.height));
         return _loc3_;
      }
      
      private function clearOceanChild() : void
      {
         while(this.ui.ocean.numChildren > 0)
         {
            this.ui.ocean.removeChild(this.ui.ocean.getChildAt(this.ui.ocean.numChildren - 1));
         }
      }
      
      private function setDeapLevel(param1:Boat) : void
      {
         var _loc3_:Boat = null;
         var _loc2_:uint = uint(this.ui.ocean.numChildren);
         if(_loc2_ <= 1)
         {
            return;
         }
         var _loc4_:* = int(_loc2_ - 2);
         while(_loc4_ >= 0)
         {
            _loc3_ = this.ui.ocean.getChildAt(_loc4_) as Boat;
            if(param1.y >= _loc3_.y)
            {
               return;
            }
            this.ui.ocean.swapChildren(param1,_loc3_);
            _loc4_--;
         }
      }
      
      private function createNewBoat(param1:TreasureReturnModel) : Boat
      {
         var _loc4_:Boat = null;
         var _loc2_:String = param1.uid.toString();
         var _loc3_:Boat = this.ui.ocean.getChildByName(_loc2_) as Boat;
         if(_loc3_)
         {
            this.ui.ocean.removeChild(_loc3_);
         }
         if(param1.uid != MainData.getInstance().userData.uid)
         {
            _loc4_ = new Boat();
            _loc4_.ico.setData(UrlManager.getTreasureShipUrl(TreasureManager.getTreasure(param1.treasureId).treasureLevel.toString()));
         }
         else
         {
            _loc4_ = new BoatLight();
            BoatLight(_loc4_).setBoat(TreasureManager.getTreasure(param1.treasureId).treasureLevel);
         }
         _loc4_.name = param1.uid.toString();
         _loc4_.addEventListener(MouseEvent.CLICK,this.onBoatClick);
         _loc4_.addEventListener(MouseEvent.ROLL_OVER,this.onBoatRollOver);
         _loc4_.addEventListener(MouseEvent.ROLL_OUT,this.onBoatRollOut);
         _loc4_.trm = param1;
         if(this.isBoatHided && param1.uid != MainData.getInstance().userData.uid && TreasureManager.getTreasure(param1.treasureId).treasureLevel < TreasureConfigManager.treasureNormalLimitLevel)
         {
            _loc4_.visible = false;
         }
         else
         {
            _loc4_.visible = true;
         }
         return _loc4_;
      }
      
      private function creatNpcBoat(param1:Object) : Boat
      {
         var boat:Boat = null;
         var xml:XML = null;
         var balckId:int = 0;
         var length:int = 0;
         var i:int = 0;
         var childId:String = null;
         var boatIdStr:String = null;
         var boatIdArr:Array = null;
         var xmlL:XML = null;
         var obj:Object = param1;
         boat = new Boat();
         xml = XmlManager.getXml("npcboat").elements().(@id == obj.npc_boat_id)[0];
         boat.ico.setData(UrlManager.getNpcTreasureShipUrl(xml.@mid));
         boat.name = obj.npc_boat_id.toString();
         boat.data = obj;
         balckId = 0;
         length = int(XmlManager.npctreasureXml.children().length());
         i = 0;
         while(i < length)
         {
            childId = XmlManager.npctreasureXml.npctreasure[i].attribute("id");
            if(childId != "")
            {
               boatIdStr = XmlManager.npctreasureXml.npctreasure[i].attribute("boat_ids");
               boatIdArr = boatIdStr.split(",");
               this.blackBoatId = int(boatIdArr[0]);
            }
            i++;
         }
         if(obj.npc_boat_id == this.blackBoatId)
         {
            xmlL = XmlManager.npctreasureXml.children()[1];
            balckId = int(xmlL.@id);
            this.needGold = XmlManager.balckBoatXml.children().(@id == balckId).attribute("gold");
         }
         if(balckId != 0)
         {
            boat.addEventListener(MouseEvent.ROLL_OVER,this.blackRollOver);
         }
         else
         {
            boat.addEventListener(MouseEvent.ROLL_OVER,this.onNpcRollOver);
         }
         boat.isBlack = balckId;
         boat.addEventListener(MouseEvent.ROLL_OUT,this.onNpcRollOut);
         boat.addEventListener(MouseEvent.CLICK,this.onNpcClick);
         return boat;
      }
      
      public function addReturnBoat(param1:TreasureReturnModel) : void
      {
         var _loc2_:Boat = this.createNewBoat(param1);
         var _loc3_:int = this.findYId(0);
         if(_loc3_ == -1)
         {
            return;
         }
         _loc2_.x = 0;
         _loc2_.y = _loc3_ * this.Y_SPAN;
         if(!this.boatArrMap[_loc3_])
         {
            this.boatArrMap[_loc3_] = new Array();
         }
         this.boatArrMap[_loc3_].push(_loc2_);
         this.ui.ocean.addChild(_loc2_);
         this.setDeapLevel(_loc2_);
      }
      
      private function onNpcRollOut(param1:MouseEvent) : void
      {
         var _loc2_:Boat = param1.target as Boat;
         if(_loc2_.isBlack != 0)
         {
            this.ui.blackBoatTip.visible = false;
         }
         else
         {
            this.ui.npcRobTip.visible = false;
         }
      }
      
      private function blackRollOver(param1:MouseEvent) : void
      {
         var b:Boat = null;
         var pt:Point = null;
         var xml:XML = null;
         var headid:String = null;
         var id:String = null;
         var prizeStr:String = null;
         var ranPrizeStr:String = null;
         var prizeArr:Array = null;
         var ranPrizeArr:Array = null;
         var lblBellyStr:String = null;
         var failBellyStr:String = null;
         var e:MouseEvent = param1;
         b = e.target as Boat;
         pt = this.getCtrlRobTipPosition(b);
         this.ui.blackBoatTip.x = pt.x;
         this.ui.blackBoatTip.y = pt.y;
         this.ui.blackBoatTip.visible = true;
         xml = XmlManager.getXml("npcboat").elements().(@id == b.data.npc_boat_id)[0];
         headid = xml.@npc_icon;
         this.ui.blackBoatTip.head.setUrl(UrlManager.getUnknowHero(),function():void
         {
            ui.blackBoatTip.head.width = 50;
            ui.blackBoatTip.head.height = 50;
         });
         this.ui.blackBoatTip.lblName.text = xml.@npc_name;
         id = xml.@quality;
         switch(id)
         {
            case "1":
               this.ui.blackBoatTip.lblName.textColor = 16777215;
               break;
            case "2":
               this.ui.blackBoatTip.lblName.textColor = 16763904;
               break;
            case "3":
               this.ui.blackBoatTip.lblName.textColor = 765407;
               break;
            case "4":
               this.ui.blackBoatTip.lblName.textColor = 15531806;
               break;
            case "5":
               this.ui.blackBoatTip.lblName.textColor = 15810387;
               break;
            case "6":
               this.ui.blackBoatTip.lblName.textColor = 14558122;
               break;
            case "7":
               this.ui.blackBoatTip.lblName.textColor = 16763904;
         }
         this.ui.blackBoatTip.lblRobedTimes.text = b.data.avi_robbed_cnt;
         this.ui.blackBoatTip.lblResidueTime.text = DateTime.getYYMMSSText(b.data.return_end_time * 1000 - TimeManager.getInstance().getTime());
         if(b.data.avi_robbed_cnt > 0)
         {
            b.isBlack = 1;
            this.ui.blackBoatTip.robFail.visible = true;
            this.ui.blackBoatTip.lbldajiehuode.visible = true;
            this.ui.blackBoatTip.failBelly.visible = true;
            this.ui.blackBoatTip.lblBelly.visible = true;
            this.ui.blackBoatTip.split_line3.visible = true;
            this.ui.blackBoatTip.qiangguangle.visible = false;
            prizeStr = XmlManager.balckBoatXml.children().(@id == b.isBlack).attribute("prize");
            ranPrizeStr = XmlManager.balckBoatXml.children().(@id == b.isBlack).attribute("ranprize");
            prizeArr = prizeStr.split("|");
            ranPrizeArr = ranPrizeStr.split("|");
            lblBellyStr = this.getRobTipStr(prizeArr);
            this.ui.blackBoatTip.lblBelly.htmlText = lblBellyStr;
            failBellyStr = this.getRobTipStr(ranPrizeArr);
            this.ui.blackBoatTip.failBelly.htmlText = failBellyStr;
            this.ui.blackBoatTip.failBelly.height = this.ui.blackBoatTip.failBelly.textHeight + 30;
            this.ui.blackBoatTip.info_bg.height = this.ui.blackBoatTip.failBelly.y + this.ui.blackBoatTip.failBelly.textHeight + 15;
         }
         else
         {
            this.ui.blackBoatTip.robFail.visible = false;
            this.ui.blackBoatTip.lbldajiehuode.visible = false;
            this.ui.blackBoatTip.failBelly.visible = false;
            this.ui.blackBoatTip.lblBelly.visible = false;
            this.ui.blackBoatTip.split_line3.visible = false;
            this.ui.blackBoatTip.qiangguangle.visible = true;
            this.ui.blackBoatTip.info_bg.height = 140;
         }
      }
      
      private function getRobTipStr(param1:Array) : String
      {
         var _loc4_:int = 0;
         var _loc2_:String = "";
         var _loc3_:int = 0;
         while(_loc3_ < param1.length)
         {
            _loc4_ = int(param1[_loc3_]);
            _loc2_ += this.getBlackAwardTxt(_loc4_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function getBlackAwardTxt(param1:int) : String
      {
         var txt:String = null;
         var belly:String = null;
         var experience:String = null;
         var prestige:String = null;
         var gold:String = null;
         var execution:String = null;
         var elementStone:String = null;
         var energyStone:String = null;
         var item:String = null;
         var itemArr:Array = null;
         var itemId:String = null;
         var itemNum:int = 0;
         var itema:* = undefined;
         var prizeId:int = param1;
         txt = "";
         belly = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("belly");
         experience = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("experience");
         prestige = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("prestige");
         gold = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("gold");
         execution = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("execution");
         elementStone = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("element");
         energyStone = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("energy");
         item = XmlManager.balckRewardXml.children().(@id == prizeId).attribute("item");
         if(belly != "")
         {
            txt = txt + int(belly) + Globalization.getString("Gl.44") + " ";
         }
         if(experience != "")
         {
            txt += int(experience) + Globalization.getString("Gl.49") + " ";
         }
         if(prestige != "")
         {
            txt += int(prestige) + Globalization.getString("Globalization.14") + " ";
         }
         if(gold != "")
         {
            txt += int(gold) + Globalization.getString("Gl.43") + " ";
         }
         if(execution != "")
         {
            txt += int(execution) + Globalization.getString("Globalization.xingdongli") + " ";
         }
         if(elementStone != "")
         {
            txt += int(elementStone) + Globalization.getString("split.24") + " ";
         }
         if(energyStone != "")
         {
            txt += int(energyStone) + Globalization.getString("split.25") + " ";
         }
         if(item != "")
         {
            itemArr = item.split("|");
            itemId = itemArr[0];
            itemNum = int(itemArr[1]);
            itema = ItemManager.getInstance().getItemTemplate(itemId);
            switch(itema.quality)
            {
               case 1:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(ColorLib.white),itema.name);
                  break;
               case 2:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(45056),itema.name);
                  break;
               case 3:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(43263),itema.name);
                  break;
               case 4:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(ColorLib.orange),itema.name);
                  break;
               case 5:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(12255232),itema.name);
                  break;
               case 6:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(16515327),itema.name);
                  break;
               case 7:
                  txt += StringUtil.substitute(Globalization.getString("blackBoatTipsColor.1"),MessageReceive.parseColor(16739584),itema.name);
            }
         }
         return txt;
      }
      
      private function onNpcRollOver(param1:MouseEvent) : void
      {
         var b:Boat = null;
         var pt:Point = null;
         var xml:XML = null;
         var headid:String = null;
         var id:String = null;
         var str:String = null;
         var arr:Array = null;
         var st:String = null;
         var arr1:Array = null;
         var str1:String = null;
         var arr2:Array = null;
         var event:MouseEvent = param1;
         b = event.target as Boat;
         pt = this.getCtrlRobTipPosition(b);
         this.ui.npcRobTip.x = pt.x;
         this.ui.npcRobTip.y = pt.y;
         this.ui.npcRobTip.visible = true;
         xml = XmlManager.getXml("npcboat").elements().(@id == b.data.npc_boat_id)[0];
         headid = xml.@npc_icon;
         this.ui.npcRobTip.head.setUrl(UrlManager.getNpcHeroUrl(headid));
         this.ui.npcRobTip.lblName.text = xml.@npc_name;
         id = xml.@quality;
         switch(id)
         {
            case "1":
               this.ui.npcRobTip.lblName.textColor = 16777215;
               break;
            case "2":
               this.ui.npcRobTip.lblName.textColor = 16763904;
               break;
            case "3":
               this.ui.npcRobTip.lblName.textColor = 765407;
               break;
            case "4":
               this.ui.npcRobTip.lblName.textColor = 15531806;
               break;
            case "5":
               this.ui.npcRobTip.lblName.textColor = 15810387;
               break;
            case "6":
               this.ui.npcRobTip.lblName.textColor = 14558122;
               break;
            case "7":
               this.ui.npcRobTip.lblName.textColor = 16763904;
         }
         this.ui.npcRobTip.lblRobedTimes.text = b.data.avi_robbed_cnt;
         this.ui.npcRobTip.lblResidueTime.text = DateTime.getYYMMSSText(b.data.return_end_time * 1000 - TimeManager.getInstance().getTime());
         if(b.data.avi_robbed_cnt > 0)
         {
            this.ui.npcRobTip.robFail.visible = true;
            this.ui.npcRobTip.lbldajiehuode.visible = true;
            this.ui.npcRobTip.sw.visible = true;
            this.ui.npcRobTip.beili.visible = true;
            this.ui.npcRobTip.failBelly.visible = true;
            this.ui.npcRobTip.failPre.visible = true;
            this.ui.npcRobTip.lblBelly.visible = true;
            this.ui.npcRobTip.lblPrestige.visible = true;
            this.ui.npcRobTip.split_line3.visible = true;
            this.ui.npcRobTip.failBeili.visible = true;
            this.ui.npcRobTip.failSW.visible = true;
            this.ui.npcRobTip.qiangguangle.visible = false;
            str = xml.@winer_get;
            arr = str.split(",");
            arr.forEach(this.setArr);
            this.ui.npcRobTip.lblBelly.text = arr[0][1];
            this.ui.npcRobTip.lblPrestige.text = arr[1][1];
            st = xml.@loot_goods;
            arr1 = st.split(",");
            str1 = xml.@loser_get;
            arr2 = str1.split(",");
            arr2.forEach(this.setArr);
            this.ui.npcRobTip.failBelly.text = arr2[0][1];
            this.ui.npcRobTip.failPre.text = arr2[1][1];
            this.ui.npcRobTip.info_bg.height = 208;
         }
         else
         {
            this.ui.npcRobTip.robFail.visible = false;
            this.ui.npcRobTip.lbldajiehuode.visible = false;
            this.ui.npcRobTip.sw.visible = false;
            this.ui.npcRobTip.beili.visible = false;
            this.ui.npcRobTip.failBelly.visible = false;
            this.ui.npcRobTip.failPre.visible = false;
            this.ui.npcRobTip.lblBelly.visible = false;
            this.ui.npcRobTip.lblPrestige.visible = false;
            this.ui.npcRobTip.split_line3.visible = false;
            this.ui.npcRobTip.failBeili.visible = false;
            this.ui.npcRobTip.failSW.visible = false;
            this.ui.npcRobTip.qiangguangle.visible = true;
            this.ui.npcRobTip.info_bg.height = 140;
         }
      }
      
      private function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      private function onNpcClick(param1:MouseEvent) : void
      {
         var _loc2_:Boat = param1.currentTarget as Boat;
         var _loc3_:int = int(_loc2_.name);
         if(_loc2_.isBlack != 0)
         {
            this.blackGold = this.needGold;
         }
         else
         {
            this.blackGold = 0;
         }
         dispatchEvent(new RobNpcEvent(RobNpcEvent.ROBNPC,_loc2_));
      }
      
      public function removeReturnBoat(param1:int) : void
      {
         var _loc4_:Boat = null;
         var _loc2_:String = param1.toString();
         var _loc3_:Boat = this.ui.ocean.getChildByName(_loc2_) as Boat;
         if(!_loc3_)
         {
            return;
         }
         var _loc5_:Array = this.boatArrMap[this.getYId(_loc3_.y)] as Array;
         var _loc6_:uint = _loc5_.length;
         var _loc7_:uint = 0;
         while(_loc7_ < _loc6_)
         {
            _loc4_ = _loc5_[_loc7_];
            if(_loc4_.name == _loc2_)
            {
               _loc5_.splice(_loc7_,1);
               break;
            }
            _loc7_++;
         }
         this.ui.ocean.removeChild(_loc3_);
      }
      
      private function getYId(param1:int) : int
      {
         return param1 / this.Y_SPAN;
      }
      
      public function addReturnBoats(param1:Object) : void
      {
         var _loc2_:Icon = null;
         var _loc4_:String = null;
         var _loc5_:TreasureReturnModel = null;
         var _loc6_:int = 0;
         var _loc7_:Boat = null;
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         var _loc10_:Array = null;
         this.initYPoses();
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         for(_loc4_ in param1)
         {
            _loc5_ = param1[_loc4_];
            _loc6_ = _loc3_ - _loc5_.returnBeginTime;
            _loc7_ = this.createNewBoat(_loc5_);
            _loc8_ = this.speed * _loc6_;
            _loc9_ = this.findYId(_loc8_);
            if(_loc9_ != -1)
            {
               _loc7_.x = _loc8_;
               _loc7_.y = _loc9_ * this.Y_SPAN;
               if(!this.boatArrMap[_loc9_])
               {
                  this.boatArrMap[_loc9_] = new Array();
               }
               this.boatArrMap[_loc9_].push(_loc7_);
            }
         }
         _loc9_ = 0;
         while(_loc9_ < this.COUNT)
         {
            _loc10_ = this.boatArrMap[_loc9_] as Array;
            if(_loc10_)
            {
               for each(_loc7_ in _loc10_)
               {
                  this.ui.ocean.addChild(_loc7_);
               }
            }
            _loc9_++;
         }
      }
      
      public function playMc(param1:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Array = null;
         var _loc2_:int = int(XmlManager.npctreasureXml.children().length());
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc5_ = XmlManager.npctreasureXml.npctreasure[_loc3_].attribute("id");
            if(_loc5_ != "")
            {
               _loc6_ = XmlManager.npctreasureXml.npctreasure[_loc3_].attribute("boat_ids");
               _loc7_ = _loc6_.split(",");
               this.blackBoatId = int(_loc7_[0]);
            }
            _loc3_++;
         }
         if(this.npcBoatIdArr.length != 0)
         {
            this.npcBoatIdArr = [];
         }
         for(_loc4_ in param1.npc_boat)
         {
            _loc4_ = param1.npc_boat[_loc4_];
            this.npcBoatIdArr.push(int(_loc4_.npc_boat_id));
         }
         if(this.npcBoatIdArr.length == 1 && this.npcBoatIdArr[0] == this.blackBoatId)
         {
            this.ui.treasureCartoon.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
            this.ui.blackCartoon.visible = true;
            this.ui.blackCartoon.play();
            AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK_TIP,{
               "key":"BlackBoatNpcTip",
               "x":630,
               "y":200
            });
         }
         else
         {
            if(param1.npc_boat.length != 0)
            {
               this.ui.treasureCartoon.visible = true;
               this.ui.treasureCartoon.play();
               AppFacade.instance.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
            }
            else
            {
               this.ui.treasureCartoon.visible = false;
               AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
            }
            if(this.npcBoatIdArr.indexOf(this.blackBoatId) != -1)
            {
               this.ui.blackCartoon.visible = true;
               this.ui.blackCartoon.play();
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK_TIP,{
                  "key":"BlackBoatNpcTip",
                  "x":630,
                  "y":200
               });
            }
            else
            {
               this.ui.blackCartoon.stop();
               this.ui.blackCartoon.visible = false;
               AppFacade.instance.sendNotification(NoticeConst.HIDE_BLACK_TIP);
            }
         }
      }
      
      private function initYPoses() : void
      {
         if(this.yIds)
         {
            return;
         }
         this.yIds = new Array();
         var _loc1_:uint = 0;
         while(_loc1_ < this.COUNT)
         {
            this.yIds.push(_loc1_);
            _loc1_++;
         }
      }
      
      private function checkIsNpcBoat(param1:Object) : Object
      {
         var _loc2_:Boolean = false;
         var _loc3_:int = 0;
         while(_loc3_ < this.npcBoats.length)
         {
            if(param1.npc_boat_id == this.npcBoats[_loc3_].data.npc_boat_id)
            {
               Boat(this.npcBoats[_loc3_]).data = param1;
               _loc2_ = true;
            }
            _loc3_++;
         }
         if(_loc2_)
         {
            return param1;
         }
         return null;
      }
      
      public function updateNpcBoats(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:Object = null;
         var _loc2_:Object = param1.npc_boat;
         for(_loc3_ in _loc2_)
         {
            _loc4_ = _loc2_[_loc3_];
            if(this.checkIsNpcBoat(_loc4_) == null)
            {
               this.addNpcBoat(_loc4_);
            }
         }
         this.checkExitBoat();
      }
      
      private function addNpcBoat(param1:Object) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         var _loc3_:int = _loc2_ - TimeManager.setTimezoneOffset(param1.return_begin_time * 1000).time;
         var _loc4_:Boat = this.creatNpcBoat(param1);
         var _loc5_:Number = this.sd * _loc3_;
         var _loc6_:int = this.findYId(_loc5_);
         if(_loc6_ == -1)
         {
            return;
         }
         _loc4_.x = _loc5_;
         _loc4_.y = _loc6_ * this.Y_SPAN;
         this.npcBoats.push(_loc4_);
         this.ui.ocean.addChild(_loc4_);
         _loc4_.addEventListener("over",this.overHandler);
         if(!this.boatArrMap[_loc6_])
         {
            this.boatArrMap[_loc6_] = new Array();
         }
         this.boatArrMap[_loc6_].push(_loc4_);
      }
      
      public function addNpcBoats(param1:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         var _loc7_:Boat = null;
         var _loc8_:Number = NaN;
         var _loc9_:int = 0;
         this.initYPoses();
         var _loc2_:Object = param1.npc_boat;
         var _loc3_:Number = Number(TimeManager.getInstance().getTime());
         for(_loc4_ in _loc2_)
         {
            _loc5_ = _loc2_[_loc4_];
            if(this.checkIsNpcBoat(_loc5_) == null)
            {
               _loc6_ = _loc3_ - TimeManager.setTimezoneOffset(_loc5_.return_begin_time * 1000).time;
               _loc7_ = this.creatNpcBoat(_loc5_);
               _loc8_ = this.sd * _loc6_;
               _loc9_ = this.findYId(_loc8_);
               if(_loc9_ != -1)
               {
                  _loc7_.x = _loc8_;
                  _loc7_.y = _loc9_ * this.Y_SPAN;
                  this.npcBoats.push(_loc7_);
                  this.ui.ocean.addChild(_loc7_);
                  _loc7_.addEventListener("over",this.overHandler);
                  if(!this.boatArrMap[_loc9_])
                  {
                     this.boatArrMap[_loc9_] = new Array();
                  }
                  this.boatArrMap[_loc9_].push(_loc7_);
               }
            }
         }
         this.checkExitBoat();
      }
      
      private function checkExitBoat() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Array = null;
         var _loc6_:Array = null;
         var _loc7_:int = 0;
         if(this.npcBoats.length == 0)
         {
            this.ui.treasureCartoon.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
            this.ui.blackCartoon.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.HIDE_BLACK_TIP);
         }
         else
         {
            _loc1_ = int(XmlManager.npctreasureXml.children().length());
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               _loc3_ = XmlManager.npctreasureXml.npctreasure[_loc2_].attribute("id");
               if(_loc3_ != "")
               {
                  _loc4_ = XmlManager.npctreasureXml.npctreasure[_loc2_].attribute("boat_ids");
                  _loc5_ = _loc4_.split(",");
                  this.blackBoatId = int(_loc5_[0]);
               }
               _loc2_++;
            }
            if(this.npcBoats.length == 1 && this.npcBoats[0].data.npc_boat_id == this.blackBoatId)
            {
               this.ui.treasureCartoon.visible = false;
               AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
               this.ui.blackCartoon.visible = true;
               this.ui.blackCartoon.play();
               AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK_TIP,{
                  "key":"BlackBoatNpcTip",
                  "x":630,
                  "y":200
               });
            }
            else
            {
               _loc6_ = [];
               while(_loc7_ < this.npcBoats.length)
               {
                  _loc6_.push(this.npcBoats[_loc7_].data.npc_boat_id);
                  _loc7_++;
               }
               if(this.npcBoats.length != 0)
               {
                  this.ui.treasureCartoon.visible = true;
                  this.ui.treasureCartoon.play();
                  AppFacade.instance.sendNotification(NoticeConst.SC_SHOW_NPC_BOAT);
               }
               else
               {
                  this.ui.treasureCartoon.visible = false;
                  AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
               }
               if(_loc6_.indexOf(this.blackBoatId) != -1)
               {
                  this.ui.blackCartoon.visible = true;
                  this.ui.blackCartoon.play();
                  AppFacade.instance.sendNotification(NoticeConst.ADD_BLACK_TIP,{
                     "key":"BlackBoatNpcTip",
                     "x":630,
                     "y":200
                  });
               }
               else
               {
                  this.ui.blackCartoon.stop();
                  this.ui.blackCartoon.visible = false;
                  AppFacade.instance.sendNotification(NoticeConst.HIDE_BLACK_TIP);
               }
            }
         }
      }
      
      private function overHandler(param1:Event) : void
      {
         param1.currentTarget.removeEventListener("over",this.overHandler);
         var _loc2_:int = int(this.npcBoats.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(param1.currentTarget == this.npcBoats[_loc3_])
            {
               this.npcBoats.splice(_loc3_,1);
               break;
            }
            _loc3_++;
         }
         if(this.npcBoats.length == 0)
         {
            this.ui.treasureCartoon.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.HIDE_TIP);
         }
      }
      
      private function checkOverlap(param1:Number, param2:int) : Boolean
      {
         var _loc4_:Boat = null;
         var _loc3_:Array = this.boatArrMap[param2] as Array;
         if(_loc3_)
         {
            for each(_loc4_ in _loc3_)
            {
               if(Math.abs(param1 - _loc4_.x) < this.MIN_X_SPAN)
               {
                  return true;
               }
            }
         }
         return false;
      }
      
      private function findYId(param1:Number) : int
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc2_:Array = new Array();
         while(true)
         {
            _loc3_ = Math.random() * (this.COUNT - _loc2_.length) >> 0;
            _loc4_ = int(this.yIds[_loc3_]);
            if(!this.checkOverlap(param1,_loc4_))
            {
               break;
            }
            this.yIds.splice(_loc3_,1);
            _loc2_.push(_loc4_);
            if(this.yIds.length == 0)
            {
               _loc4_ = -1;
               break;
            }
         }
         this.yIds = this.yIds.concat(_loc2_);
         return _loc4_;
      }
   }
}

