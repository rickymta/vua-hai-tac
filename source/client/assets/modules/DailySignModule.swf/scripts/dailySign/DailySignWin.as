package dailySign
{
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.system.ApplicationDomain;
   import flash.utils.Dictionary;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.data.MainData;
   import game.data.gift.SignData;
   import game.events.BaseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   import util.time.TimeManager;
   
   public class DailySignWin extends PopUpWindow
   {
      
      public static const SIGN_DAY:String = "SIGN_DAY";
      
      public static const PLUS_SIGN:String = "PLUS_SIGN";
      
      public static const PRIZE_BOX_REWARD:String = "PRIZE_BOX_REWARD";
      
      private var box:UIBox;
      
      private var boxPrize:UIBox;
      
      private var tab:TabPane;
      
      private var arrSign:Array = [];
      
      private var active:*;
      
      private var mc:MovieClip;
      
      public var btn_up:Button;
      
      public var btn_look:Button;
      
      public var dp:DatePicker;
      
      public var addSign:Label;
      
      public var addSignTxt:Label;
      
      public var plusSignTxt:Label;
      
      public var plusSign:Label;
      
      public var signBtn:Button;
      
      public var plusBtn:Button;
      
      public var signExplainTxt:Label;
      
      public var signTime:Label;
      
      private var itemDic:Dictionary;
      
      private var startTime:Array;
      
      private var stopTime:Array;
      
      private var notSignArr:Array = [];
      
      private var allDate:Array = [];
      
      private var costGold:String;
      
      private var timesAll:int;
      
      private var buqiantimes:int;
      
      private var prizeSign:Array;
      
      private var signLeft:Button;
      
      private var signRight:Button;
      
      private var newSign:Object;
      
      private var newReward:Object;
      
      private var oldSign:Object;
      
      private var oldReward:Object;
      
      private var step:int;
      
      public var plusTimes:int;
      
      public function DailySignWin()
      {
         super();
         setTitleImageData(AssetManager.getImgData("title_dailySign"));
         isLive = false;
         pane.y += 25;
         pane.x += 2;
         this.tab = new TabPane([Globalization.getString("ui.38"),Globalization.getString("ui.44")],0,68,20);
         this.tab.y = 20;
         pane.addChild(this.tab);
         this.createDailySign();
         var _loc1_:Class = ApplicationDomain.currentDomain.getDefinition("modules.activeStatistics.view.ActiveStatisticsWindow") as Class;
         this.active = new _loc1_();
         this.active.x = -12;
         this.active.y = -37;
         this.tab.addToTab(this.active,1);
         this.tab.setTabVisible(1,false);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         AppFacade.instance.registerMediator(new DailyPrizeMediator(this));
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 1)
         {
            super.setSize(626,542);
            this.active.showPanel();
         }
         else
         {
            super.setSize(605,490);
         }
      }
      
      private function createDailySign() : void
      {
         this.itemDic = new Dictionary();
         var _loc1_:Sprite = new Sprite();
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(367,419);
         _loc2_.x = 5;
         _loc1_.addChild(_loc2_);
         this.signExplainTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.signExplainTxt.text = Globalization.getString("daySign.4");
         this.signExplainTxt.width = 350;
         this.signExplainTxt.autoSize = "center";
         this.signExplainTxt.x = 20;
         this.signExplainTxt.y = 7;
         _loc1_.addChild(this.signExplainTxt);
         this.signLeft = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.signLeft.x = 20;
         this.signLeft.y = 28;
         _loc1_.addChild(this.signLeft);
         this.signLeft.addEventListener(MouseEvent.CLICK,this.onLeftHandler);
         this.signTime = new Label("",TextFormatLib.format_0xFFED89_12px_s,[FilterLib.glow_0x272727]);
         this.signTime.x = 56;
         this.signTime.y = 28;
         _loc1_.addChild(this.signTime);
         this.signRight = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.signRight.x = 335;
         this.signRight.y = 28;
         _loc1_.addChild(this.signRight);
         this.signRight.addEventListener(MouseEvent.CLICK,this.onRightHandler);
         var _loc3_:UISkin = UIManager.getUISkin("pane_bg");
         _loc3_.setSize(220,420);
         _loc3_.x = 373;
         _loc1_.addChild(_loc3_);
         var _loc4_:Label = new Label(Globalization.getString("daySign.5"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 443;
         _loc4_.y = 2;
         _loc1_.addChild(_loc4_);
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 0;
         this.box.lineMaxChildrenNumber = 1;
         this.box.rowMaxChildrenNumber = 7;
         this.box.lineSpace = 3;
         this.box.y = 30;
         this.box.x = 100;
         _loc1_.addChild(this.box);
         this.dp = new DatePicker(356,276);
         this.dp.x = 10;
         this.dp.y = 50;
         this.dp.firstDayOfWeek = 1;
         this.dp.showToday = true;
         _loc1_.addChild(this.dp);
         this.boxPrize = new UIBox();
         this.boxPrize.leftSpace = 0;
         this.boxPrize.topSpace = 4;
         this.boxPrize.lineMaxChildrenNumber = 5;
         this.boxPrize.rowMaxChildrenNumber = 1;
         this.boxPrize.x = 15;
         this.boxPrize.y = 325;
         _loc1_.addChild(this.boxPrize);
         this.addSign = new Label(Globalization.getString("daySign.6"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.addSign.x = 20;
         this.addSign.y = 278;
         _loc1_.addChild(this.addSign);
         this.addSignTxt = new Label("",TextFormatLib.format_0x00FF00_18px,[FilterLib.glow_0x272727]);
         this.addSignTxt.x = 100;
         this.addSignTxt.y = 274;
         _loc1_.addChild(this.addSignTxt);
         this.plusSign = new Label(Globalization.getString("daySign.7"),TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.plusSign.x = 20;
         this.plusSign.y = 300;
         _loc1_.addChild(this.plusSign);
         this.plusSignTxt = new Label("",TextFormatLib.format_0x00FF00_18px,[FilterLib.glow_0x272727]);
         this.plusSignTxt.x = 100;
         this.plusSignTxt.y = 296;
         _loc1_.addChild(this.plusSignTxt);
         this.signBtn = new Button(Globalization.getString("daySign.8"),TextFormatLib.format_0xFFB932_12px,74,UIManager.getMultiUISkin("button_big"));
         this.signBtn.x = 177;
         this.signBtn.y = 285;
         _loc1_.addChild(this.signBtn);
         this.signBtn.addEventListener(MouseEvent.CLICK,this.signOnclick);
         this.plusBtn = new Button(Globalization.getString("daySign.9"),TextFormatLib.format_0xFFB932_12px,74,UIManager.getMultiUISkin("button_big"));
         this.plusBtn.x = 270;
         this.plusBtn.y = 285;
         this.plusBtn.setToolTip(Globalization.getString("daySign.18"));
         _loc1_.addChild(this.plusBtn);
         this.plusBtn.addEventListener(MouseEvent.CLICK,this.plusOnclick);
         this.btn_up = new Button(Globalization.getString("Gl.72"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.btn_up.x = 505;
         this.btn_up.y = 385;
         this.btn_up.enabled = false;
         _loc1_.addChild(this.btn_up);
         this.btn_look = new Button(Globalization.getString("Gl.111"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.btn_look.x = 397;
         this.btn_look.y = 385;
         _loc1_.addChild(this.btn_look);
         this.btn_look.addEventListener(MouseEvent.CLICK,this.lookHandler);
         this.tab.addToTab(_loc1_,0);
      }
      
      private function onRightHandler(param1:MouseEvent) : void
      {
         this.step = 2;
         this.signRight.enabled = false;
         this.signLeft.enabled = true;
         this.initPanel(this.newSign,this.newReward,this.step,this.plusTimes);
      }
      
      private function onLeftHandler(param1:MouseEvent) : void
      {
         this.step = 1;
         this.signRight.enabled = true;
         this.signLeft.enabled = false;
         this.initPanel(this.oldSign,this.oldReward,this.step,this.plusTimes);
      }
      
      private function lookHandler(param1:MouseEvent) : void
      {
         var _loc2_:SignWindow = new SignWindow();
         PopUpCenter.addPopUp(SignWindow.NAME,_loc2_,true,true);
      }
      
      private function plusOnclick(param1:MouseEvent) : void
      {
         var arrVip:Array = null;
         var vip:int = 0;
         var year:String = null;
         var month:String = null;
         var day:String = null;
         var event:MouseEvent = param1;
         var nowTime:int = int(TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate()) + this.getNum(TimeManager.getInstance().getHour()));
         var startSignTime:int = int(this.startTime[0] + this.startTime[1] + this.startTime[2] + this.startTime[3]);
         var stopSignTime:int = int(this.stopTime[0] + this.stopTime[1] + this.stopTime[2] + this.stopTime[3]);
         if(nowTime > stopSignTime)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("daySign.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(this.notSignArr.length > 0)
         {
            arrVip = this.costGold.split(",");
            arrVip.forEach(this.setArr);
            vip = int(MainData.getInstance().userData.vip);
            if(MainData.getInstance().userData.gold_num < int(arrVip[this.plusTimes][1]))
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("daySign.10"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            year = this.notSignArr[0].substring(0,4);
            month = this.notSignArr[0].substring(4,6);
            day = this.notSignArr[0].substring(6,8);
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("daySign.11"),year,month,day,arrVip[this.plusTimes][1]),function():void
            {
               if(plusTimes < timesAll)
               {
                  dispatchEvent(new BaseEvent(DailySignWin.PLUS_SIGN,[notSignArr[0],arrVip[plusTimes][1]]));
               }
            },null,0,true);
         }
      }
      
      private function signOnclick(param1:MouseEvent) : void
      {
         var _loc2_:int = int(TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate()) + this.getNum(TimeManager.getInstance().getHour()));
         var _loc3_:int = int(this.startTime[0] + this.startTime[1] + this.startTime[2] + this.startTime[3]);
         var _loc4_:int = int(this.stopTime[0] + this.stopTime[1] + this.stopTime[2] + this.stopTime[3]);
         if(_loc3_ > _loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("daySign.15"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(_loc2_ > _loc4_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("daySign.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            dispatchEvent(new Event(DailySignWin.SIGN_DAY));
         }
      }
      
      public function setTabVisible(param1:int, param2:Boolean) : void
      {
         this.tab.setTabVisible(param1,param2);
      }
      
      public function setData(param1:SignData, param2:int) : void
      {
         var xmlL:XML = null;
         var i:uint = 0;
         var slot:DailyPrizeSlot = null;
         var data:SignData = param1;
         var userLv:int = param2;
         this.box.clearAllChild(this.box);
         this.btn_up.enabled = true;
         xmlL = XmlManager.signXML.children().(@id == data.id + 1)[0];
         if(xmlL == null)
         {
            this.btn_up.filters = [FilterLib.enbaleFilter];
            this.mc && this.mc.parent && this.btn_up.parent.removeChild(this.mc);
            this.mc = null;
            this.btn_up.setToolTip(Globalization.getString("sign.19"));
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up,MouseEvent.CLICK);
         }
         else if(userLv >= xmlL.@level)
         {
            this.btn_up.filters = [];
            this.mc = this.mc || AssetManager.getMc("DailySign_UpMC");
            this.mc.mouseEnabled = false;
            this.mc.mouseChildren = false;
            this.mc.x = this.btn_up.x - 9;
            this.mc.y = this.btn_up.y - 2;
            this.mc.parent || this.btn_up.parent.addChild(this.mc);
            this.btn_up.setToolTip(Globalization.getString("sign.20"));
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up);
         }
         else
         {
            this.btn_up.filters = [FilterLib.enbaleFilter];
            this.mc && this.mc.parent && this.btn_up.parent.removeChild(this.mc);
            this.mc = null;
            this.btn_up.setToolTip(StringUtil.substitute(Globalization.getString("sign.21"),xmlL.@level));
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,this.btn_up,MouseEvent.CLICK);
         }
         i = 1;
         while(i < 8)
         {
            slot = new DailyPrizeSlot();
            slot.addEventListener(DailyPrizeSlot.EVENT_SIGN,this.signHandler);
            if(i <= data.step)
            {
               slot.setData(i,DailyPrizeSlot.STATE_RECEIVED,data.id);
            }
            else if(i == data.step + 1)
            {
               if(data.canSign)
               {
                  slot.setData(i,DailyPrizeSlot.STATE_CAN_RECEIVE,data.id);
               }
               else
               {
                  slot.setData(i,DailyPrizeSlot.STATE_CLOSE,data.id);
               }
            }
            else if(i > data.step)
            {
               slot.setData(i,DailyPrizeSlot.STATE_CLOSE,data.id);
            }
            this.box.addChild(slot);
            i++;
         }
      }
      
      public function initWindow(param1:Object) : void
      {
         this.step = 2;
         this.signRight.enabled = false;
         this.signLeft.enabled = true;
         this.newSign = param1.va_signInfo.sign;
         this.newReward = param1.va_signInfo.reward;
         if(param1.va_signInfo.oldsign)
         {
            this.oldSign = param1.va_signInfo.oldsign;
         }
         if(param1.va_signInfo.oldreward)
         {
            this.oldReward = param1.va_signInfo.oldreward;
         }
         if(!this.oldReward)
         {
            this.signLeft.enabled = false;
            this.signLeft.visible = false;
            this.signRight.visible = false;
         }
         this.plusTimes = param1.used_fill_sign_times;
         this.initPanel(this.newSign,this.newReward,this.step,param1.used_fill_sign_times);
      }
      
      public function initPanel(param1:Object, param2:Object, param3:int, param4:int) : void
      {
         var _loc5_:XML = null;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc13_:* = undefined;
         var _loc14_:* = 0;
         var _loc15_:CumulativePrize = null;
         this.arrSign = [];
         if(param3 == 1)
         {
            this.plusBtn.visible = false;
            this.plusSignTxt.visible = false;
            this.plusSign.visible = false;
            this.addSign.y = 289;
            this.addSignTxt.y = 285;
         }
         else
         {
            this.plusBtn.visible = true;
            this.plusBtn.enabled = true;
            this.signBtn.enabled = true;
            this.plusSignTxt.visible = true;
            this.plusSign.visible = true;
            this.addSign.y = 278;
            this.addSignTxt.y = 274;
         }
         this.boxPrize.clearAllChild(this.boxPrize);
         param1 = param1;
         param2 = param2;
         var _loc8_:Number = Number(TimeManager.getInstance().getTime());
         var _loc9_:XMLList = XmlManager.getXml("signDay").children();
         var _loc10_:* = int(_loc9_.length() - 1);
         while(_loc10_ > -1)
         {
            _loc5_ = _loc9_[_loc10_];
            _loc6_ = Number(ModelUtilities.timeStringToNumber(String(_loc5_.@SignStartTime)));
            _loc7_ = Number(ModelUtilities.timeStringToNumber(String(_loc5_.@SignStopTime)));
            if(_loc8_ >= _loc6_ && _loc8_ <= _loc7_)
            {
               break;
            }
            _loc10_--;
         }
         if(_loc10_ == -1)
         {
            _loc14_ = int(_loc9_.length() - 1);
            while(_loc14_ > -1)
            {
               _loc5_ = _loc9_[_loc14_];
               _loc6_ = Number(ModelUtilities.timeStringToNumber(String(_loc5_.@SignStartTime)));
               _loc7_ = Number(ModelUtilities.timeStringToNumber(String(_loc5_.@SignStopTime)));
               if(_loc8_ >= _loc7_)
               {
                  break;
               }
               _loc14_--;
            }
         }
         if(param3 == 1)
         {
            if(_loc10_ == -1)
            {
               _loc5_ = _loc9_[_loc14_ - param3];
            }
            else
            {
               _loc5_ = _loc9_[_loc10_ - param3];
            }
         }
         this.startTime = ModelUtilities.timeStringToArray(_loc5_.@SignStartTime);
         this.stopTime = ModelUtilities.timeStringToArray(_loc5_.@SignStopTime);
         if(param3 == 1)
         {
            this.signTime.text = StringUtil.substitute(Globalization.getString("daySign.17"),this.startTime[0],this.startTime[1],this.startTime[2],this.stopTime[0],this.stopTime[1],this.stopTime[2]);
         }
         else
         {
            this.signTime.text = StringUtil.substitute(Globalization.getString("daySign.12"),this.startTime[0],this.startTime[1],this.startTime[2],this.stopTime[0],this.stopTime[1],this.stopTime[2]);
         }
         this.costGold = _loc5_.@Signgold;
         this.timesAll = int(_loc5_.@SupplyTimes);
         var _loc11_:int = int(_loc5_.@SupplyTimes);
         this.prizeSign = String(_loc5_.@SignMenuPrize).split(",");
         this.prizeSign.forEach(this.setArr);
         this.dp.selectableRangeStart = new Date(this.startTime[0],this.startTime[1] - 1,this.startTime[2]);
         this.dp.selectableRangeEnd = new Date(this.stopTime[0],this.stopTime[1] - 1,this.stopTime[2]);
         var _loc12_:String = TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate());
         this.allDate = this.dp.noSign(this.startTime,this.stopTime);
         for(_loc13_ in param1)
         {
            if(param1[_loc13_] == _loc12_)
            {
               this.signBtn.enabled = false;
            }
            if(TimeManager.getInstance().getTime() - ModelUtilities.timeStringToNumber(param1[_loc13_] + "040000") < 24 * 3600000)
            {
               this.signBtn.enabled = false;
            }
            this.arrSign.push(param1[_loc13_]);
         }
         this.dp.drawDateGrid(TimeManager.getInstance().getMonth(),TimeManager.getInstance().getYear(),param1);
         this.buqiantimes = _loc11_ - param4;
         this.addSignTxt.text = String(this.arrSign.length);
         this.plusSignTxt.text = String(this.buqiantimes);
         if(this.buqiantimes == 0)
         {
            this.plusBtn.enabled = false;
         }
         _loc14_ = 0;
         while(_loc14_ < 5)
         {
            _loc15_ = new CumulativePrize();
            _loc15_.changeData(_loc14_,this.prizeSign[_loc14_]);
            this.itemDic[this.prizeSign[_loc14_][0]] = _loc15_;
            _loc15_.addEventListener(CumulativePrize.CUMULATIVEPRIZE,this.prizeBox);
            this.boxPrize.addChild(_loc15_);
            if(this.arrSign.length >= int(this.prizeSign[_loc14_][0]))
            {
               CumulativePrize(this.itemDic[this.prizeSign[_loc14_][0]]).time.start();
               CumulativePrize(this.itemDic[this.prizeSign[_loc14_][0]]).time.addEventListener(TimerEvent.TIMER,CumulativePrize(this.itemDic[this.prizeSign[_loc14_][0]]).onTime);
            }
            _loc14_++;
         }
         for(_loc13_ in param2)
         {
            if(this.itemDic[_loc13_])
            {
               CumulativePrize(this.itemDic[_loc13_]).finishSkin.visible = true;
               CumulativePrize(this.itemDic[_loc13_]).time.stop();
               CumulativePrize(this.itemDic[_loc13_]).time.removeEventListener(TimerEvent.TIMER,CumulativePrize(this.itemDic[_loc13_]).onTime);
            }
         }
         this.updatePlus();
      }
      
      public function updatePlus() : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         this.notSignArr = [];
         var _loc1_:int = 0;
         while(_loc1_ < this.arrSign.length)
         {
            if(this.allDate.indexOf(this.arrSign[_loc1_]) != -1)
            {
               this.allDate.splice(this.allDate.indexOf(this.arrSign[_loc1_]),1);
            }
            _loc1_++;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this.allDate.length)
         {
            _loc6_ = int(this.allDate[_loc2_]);
            _loc7_ = int(TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate()));
            _loc8_ = int(this.stopTime[0] + this.stopTime[1] + this.stopTime[2]);
            if(_loc6_ < _loc7_ && _loc6_ < _loc8_)
            {
               this.notSignArr.push(this.allDate[_loc2_]);
            }
            _loc2_++;
         }
         if(this.notSignArr.length == 0)
         {
            this.plusBtn.enabled = false;
         }
         var _loc3_:int = int(TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate()) + this.getNum(TimeManager.getInstance().getHour()));
         var _loc4_:int = int(this.startTime[0] + this.startTime[1] + this.startTime[2] + this.startTime[3]);
         var _loc5_:int = int(this.stopTime[0] + this.stopTime[1] + this.stopTime[2] + this.stopTime[3]);
         if(_loc4_ > _loc3_ || _loc3_ > _loc5_)
         {
            this.signBtn.enabled = false;
            this.plusBtn.enabled = false;
         }
      }
      
      private function getNum(param1:int) : String
      {
         return param1 < 10 ? String("0" + param1) : String(param1);
      }
      
      public function updateData(param1:Object, param2:Boolean = false) : void
      {
         var _loc3_:* = undefined;
         this.arrSign = [];
         for(_loc3_ in param1)
         {
            if(param1[_loc3_] == TimeManager.getInstance().getYear() + this.getNum(TimeManager.getInstance().getMonth() + 1) + this.getNum(TimeManager.getInstance().getDate()))
            {
               this.signBtn.enabled = false;
            }
            if(TimeManager.getInstance().getTime() - ModelUtilities.timeStringToNumber(param1[_loc3_] + "040000") < 24 * 3600000)
            {
               this.signBtn.enabled = false;
            }
            this.arrSign.push(param1[_loc3_]);
         }
         this.dp.drawDateGrid(TimeManager.getInstance().getMonth(),TimeManager.getInstance().getYear(),param1);
         this.addSignTxt.text = String(this.arrSign.length);
         if(param2)
         {
            this.plusSignTxt.text = String(int(this.plusSignTxt.text) - 1);
            ++this.plusTimes;
         }
         if(this.plusSignTxt.text == "0")
         {
            this.plusBtn.enabled = false;
         }
         for(_loc3_ in this.itemDic)
         {
            if(this.arrSign.length >= _loc3_)
            {
               if(!CumulativePrize(this.itemDic[_loc3_]).finishSkin.visible)
               {
                  CumulativePrize(this.itemDic[_loc3_]).time.start();
                  CumulativePrize(this.itemDic[_loc3_]).time.addEventListener(TimerEvent.TIMER,CumulativePrize(this.itemDic[_loc3_]).onTime);
               }
            }
         }
         this.updatePlus();
      }
      
      private function prizeBox(param1:Event) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:XML = null;
         var _loc5_:int = 0;
         if(this.arrSign.length >= param1.currentTarget.id)
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               if(int(this.prizeSign[_loc2_][0]) == param1.currentTarget.id)
               {
                  break;
               }
               _loc2_++;
            }
            _loc3_ = int(OnLineRewardManager.getItemInfo(int(this.prizeSign[_loc2_][1])));
            _loc4_ = XmlManager.giftPrize[int(this.prizeSign[_loc2_][1])];
            _loc5_ = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
            if(_loc5_ < _loc3_)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("mail.33"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else
            {
               dispatchEvent(new BaseEvent(DailySignWin.PRIZE_BOX_REWARD,[this.step,param1.currentTarget.id,this.prizeSign[_loc2_][1]]));
            }
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("daySign.13"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function updateBox(param1:Object) : void
      {
         if(param1[0] == 1)
         {
            this.oldReward[param1[1]] = param1[1];
         }
         else
         {
            this.newReward[param1[1]] = param1[1];
         }
         CumulativePrize(this.itemDic[param1[1]]).finishSkin.visible = true;
         CumulativePrize(this.itemDic[param1[1]]).time.stop();
         CumulativePrize(this.itemDic[param1[1]]).removeEventListener(TimerEvent.TIMER,CumulativePrize(this.itemDic[param1[1]]).onTime);
         CumulativePrize(this.itemDic[param1[1]]).prizeBox.x = 5;
      }
      
      private function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.tab.selectedIndex = int(param1);
      }
      
      override public function dispose() : void
      {
         var _loc1_:* = undefined;
         for(_loc1_ in this.itemDic)
         {
            CumulativePrize(this.itemDic[_loc1_]).time.stop();
            CumulativePrize(this.itemDic[_loc1_]).time.hasEventListener(TimerEvent.TIMER) && CumulativePrize(this.itemDic[_loc1_]).time.removeEventListener(TimerEvent.TIMER,CumulativePrize(this.itemDic[_loc1_]).onTime);
            CumulativePrize(this.itemDic[_loc1_]).time = null;
         }
         if(this.mc)
         {
            this.mc.stop();
            this.mc.parent || this.btn_up.parent.addChild(this.mc);
            this.mc = null;
         }
         super.dispose();
         AppFacade.instance.removeMediator(DailyPrizeMediator.NAME);
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      private function signHandler(param1:Event) : void
      {
         dispatchEvent(param1);
      }
   }
}

