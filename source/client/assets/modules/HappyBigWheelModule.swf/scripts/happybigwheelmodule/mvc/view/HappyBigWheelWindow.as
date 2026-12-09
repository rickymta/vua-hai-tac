package happybigwheelmodule.mvc.view
{
   import com.greensock.TweenLite;
   import com.greensock.easing.Cubic;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import happybigwheelmodule.mvc.model.HappyBigWheelProxy;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.grainEffect.GrainMove;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class HappyBigWheelWindow extends PopUpWindow
   {
      
      public static var refreshGold1:int;
      
      public static var refreshGold2:int;
      
      public static var rollGold1:int;
      
      public static var rollGold2:int;
      
      private var _proxy:HappyBigWheelProxy;
      
      private var rewardList1:Array = [];
      
      private var rewardList2:Array = [];
      
      private var btn1:ImgButton;
      
      private var btn2:ImgButton;
      
      private var pointer:MovieClip;
      
      private var itemArr:Array = [];
      
      private var freeTurnTxt:Label;
      
      private var freeTurnNum:int;
      
      private var freeUpdateTxt:Label;
      
      private var freeUpdateNum:int;
      
      private var goldNum:int;
      
      private var goldNumTxt:Label;
      
      private var updateGoldNum:int;
      
      private var updateGoldNumTxt:Label;
      
      private var currentIndex:int = 1;
      
      private var seniorBtn:Button;
      
      private var lowLevelBtn:Button;
      
      private var effect:MovieClip;
      
      private var tabBtn1:TabButton;
      
      private var tabBtn2:TabButton;
      
      private var btnEffect:MovieClip;
      
      private var selectBg:UISkin;
      
      private var isOver:Boolean = false;
      
      private var _tweenLite:TweenLite;
      
      private var updateBtn:ImgButton;
      
      private var sc1:ScrollPane;
      
      private var sc2:ScrollPane;
      
      private var box1:UIBox;
      
      private var box2:UIBox;
      
      private var timer:CountTimer;
      
      private var timerTxt:Label;
      
      private var updateEffect:MovieClip;
      
      private var selectBgArr:Array = [];
      
      private var _itemList:Array;
      
      private var youxiuArr:Array;
      
      private var startTime:Number;
      
      private var endTime:Number;
      
      public function HappyBigWheelWindow()
      {
         var _loc1_:UISkin = new UISkin(AssetManager.getGlobal_ImgData("thisBg"));
         super(1200,660,_loc1_,false);
         isLive = true;
         refreshGold1 = int(XmlManager.HappyBigWheel.children()[0].attribute("RefreshCost").toString().split("|")[0]);
         refreshGold2 = int(XmlManager.HappyBigWheel.children()[0].attribute("RefreshCost").toString().split("|")[1]);
         rollGold1 = int(XmlManager.HappyBigWheel.children()[0].attribute("RollCost").toString().split("|")[0]);
         rollGold2 = int(XmlManager.HappyBigWheel.children()[0].attribute("RollCost").toString().split("|")[1]);
         this.init();
         closeBtn.x = this.width - closeBtn.width;
         AppFacade.instance.registerMediator(new HappyBigWheelMediator(this));
         this._proxy = AppFacade.instance.retrieveProxy(HappyBigWheelProxy.NAME) as HappyBigWheelProxy;
      }
      
      private function init() : void
      {
         var _loc4_:int = 0;
         var _loc9_:Slot = null;
         var _loc10_:MovieClip = null;
         this.setTitleImageData(AssetManager.getGlobal_ImgData("happyBigWheelTitle"),47);
         this.selectBg = new UISkin(AssetManager.getGlobal_ImgData("HappyBigWheel_SelectBg"));
         this.selectBg.x = 762;
         this.selectBg.y = 130;
         this.addChild(this.selectBg);
         var _loc1_:ImgButton = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_CloseBtn"));
         _loc1_.x = this.width - _loc1_.width - 125;
         _loc1_.y = 45;
         _loc1_.addEventListener(MouseEvent.CLICK,this.onCloseWindow);
         this.addChild(_loc1_);
         this.timerTxt = new Label("00:00:00",TextFormatLib.format_0xFF0000_15px_s);
         this.timerTxt.autoSize = "left";
         var _loc2_:UISprite = new UISprite();
         _loc2_.x = 920;
         _loc2_.y = 133;
         _loc2_.setToolTip(Globalization.getString("HappyBigWheelModule.21"));
         _loc2_.addChild(this.timerTxt);
         this.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("wheelBg");
         _loc3_.x = 340;
         _loc3_.y = 140;
         this.addChild(_loc3_);
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            _loc9_ = new Slot(null,true);
            switch(_loc4_)
            {
               case 0:
                  _loc9_.x = 569;
                  _loc9_.y = 175;
                  _loc9_.rotation = 15;
                  break;
               case 1:
                  _loc9_.x = 650;
                  _loc9_.y = 210;
                  _loc9_.rotation = 45;
                  break;
               case 2:
                  _loc9_.x = 700;
                  _loc9_.y = 275;
                  _loc9_.rotation = 70;
                  break;
               case 3:
                  _loc9_.x = 710;
                  _loc9_.y = 365;
                  _loc9_.rotation = 105;
                  break;
               case 4:
                  _loc9_.x = 680;
                  _loc9_.y = 445;
                  _loc9_.rotation = 135;
                  break;
               case 5:
                  _loc9_.x = 610;
                  _loc9_.y = 500;
                  _loc9_.rotation = 170;
                  break;
               case 6:
                  _loc9_.x = 530;
                  _loc9_.y = 510;
                  _loc9_.rotation = 195;
                  break;
               case 7:
                  _loc9_.x = 450;
                  _loc9_.y = 480;
                  _loc9_.rotation = 220;
                  break;
               case 8:
                  _loc9_.x = 392;
                  _loc9_.y = 415;
                  _loc9_.rotation = 255;
                  break;
               case 9:
                  _loc9_.x = 380;
                  _loc9_.y = 330;
                  _loc9_.rotation = 285;
                  break;
               case 10:
                  _loc9_.x = 405;
                  _loc9_.y = 240;
                  _loc9_.rotation = 320;
                  break;
               case 11:
                  _loc9_.x = 480;
                  _loc9_.y = 187;
                  _loc9_.rotation = 345;
            }
            _loc10_ = AssetManager.getMc("wheelSelectBg");
            _loc10_.mouseEnabled = false;
            _loc10_.mouseChildren = false;
            _loc10_.x = 545;
            _loc10_.y = 345;
            if(_loc4_ == 2)
            {
               _loc10_.rotation = _loc9_.rotation - 10;
            }
            else if(_loc4_ == 5 || _loc4_ == 10)
            {
               if(_loc4_ == 5)
               {
                  _loc10_.rotation = _loc9_.rotation - 21;
               }
               else
               {
                  _loc10_.rotation = _loc9_.rotation - 20;
               }
            }
            else if(_loc4_ == 6 || _loc4_ == 9)
            {
               _loc10_.rotation = _loc9_.rotation - 16;
            }
            else if(_loc4_ == 7)
            {
               _loc10_.rotation = _loc9_.rotation - 11;
            }
            else
            {
               _loc10_.rotation = _loc9_.rotation - 15;
            }
            _loc10_.visible = false;
            this.addChild(_loc10_);
            this.selectBgArr.push(_loc10_);
            this.addChild(_loc9_);
            this.itemArr.push(_loc9_);
            _loc4_++;
         }
         _loc3_ = UIManager.getUISkin("wheelBg1");
         _loc3_.x = 340;
         _loc3_.y = 140;
         this.addChild(_loc3_);
         var _loc5_:MovieClip = AssetManager.getMc("round");
         _loc5_.x = _loc3_.x + 70;
         _loc5_.y = _loc3_.y + 65;
         _loc5_.mouseEnabled = false;
         _loc5_.mouseChildren = false;
         this.pointer = _loc5_.roundBg;
         this.addChild(_loc5_);
         this.btn1 = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_Btn1"));
         this.btn1.x = _loc3_.x + 112;
         this.btn1.y = _loc3_.y + 123;
         this.btn1.addEventListener(MouseEvent.CLICK,this.btnOnClick);
         this.addChild(this.btn1);
         this.btn2 = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_Btn2"));
         this.btn2.x = this.btn1.x;
         this.btn2.y = this.btn1.y + this.btn1.height - 19;
         this.btn2.addEventListener(MouseEvent.CLICK,this.btnOnClick);
         this.addChild(this.btn2);
         var _loc6_:Array = XmlManager.HappyBigWheel.children()[0].attribute("FreeTime").toString().split("|");
         this.freeTurnTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.5"),0);
         _loc2_ = new UISprite();
         _loc2_.x = 350;
         _loc2_.y = 565;
         _loc2_.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.18"),_loc6_[1]));
         _loc2_.addChild(this.freeTurnTxt);
         this.addChild(_loc2_);
         this.freeUpdateTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.freeUpdateTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.6"),0);
         _loc2_ = new UISprite();
         _loc2_.x = 350 + 170;
         _loc2_.y = 565;
         _loc2_.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.19"),_loc6_[0]));
         _loc2_.addChild(this.freeUpdateTxt);
         this.addChild(_loc2_);
         this.goldNumTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.goldNumTxt.x = _loc2_.x + 170;
         this.goldNumTxt.y = _loc2_.y;
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.14"),0);
         this.addChild(this.goldNumTxt);
         this.updateGoldNumTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.updateGoldNumTxt.x = this.goldNumTxt.x + 165;
         this.updateGoldNumTxt.y = this.goldNumTxt.y;
         this.updateGoldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.15"),0);
         this.addChild(this.updateGoldNumTxt);
         var _loc7_:Label = new Label(Globalization.getString("HappyBigWheelModule.3"),TextFormatLib.format_0xFFED89_12px_s);
         _loc7_.x = 860;
         _loc7_.y = 132;
         this.addChild(_loc7_);
         _loc7_ = new Label(Globalization.getString("HappyBigWheelModule.4"),TextFormatLib.format_0xFFED89_12px_s);
         _loc7_.x = 860;
         _loc7_.y = 345;
         this.addChild(_loc7_);
         this.tabBtn1 = new TabButton("",UIManager.getMultiUISkin("g_wheelBtn"));
         this.tabBtn1.x = 375;
         this.tabBtn1.y = 100;
         this.tabBtn1.addEventListener(MouseEvent.CLICK,this.onTabBtn);
         this.addChild(this.tabBtn1);
         this.tabBtn1.isCheck = true;
         this.tabBtn1.mouseEnabled = false;
         this.tabBtn2 = new TabButton("",UIManager.getMultiUISkin("p_wheelBtn"));
         this.tabBtn2.x = 375 + 205;
         this.tabBtn2.y = 100;
         this.tabBtn2.addEventListener(MouseEvent.CLICK,this.onTabBtn);
         this.addChild(this.tabBtn2);
         var _loc8_:UISkin = UIManager.getUISkin("rewardView");
         _loc8_.x = 835;
         _loc8_.y = 100;
         this.addChild(_loc8_);
         this.updateBtn = new ImgButton(UIManager.getMultiUISkin("updateBtn"));
         this.updateBtn.x = 630;
         this.updateBtn.y = 510;
         this.addChild(this.updateBtn);
         this.updateBtn.addEventListener(MouseEvent.CLICK,this.onUpdateBtn);
         this.btnEffect = AssetManager.getMc("BtnEffect");
         this.btnEffect.mouseEnabled = false;
         this.btnEffect.mouseChildren = false;
         this.btnEffect.x = this.tabBtn1.x + 80;
         this.btnEffect.y = this.tabBtn1.y + 25;
         this.addChildAt(this.btnEffect,this.numChildren - 1);
         this.timer = new CountTimer();
         this.timer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this.timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onTimerCompleteHandler);
      }
      
      private function btnOnClick(param1:MouseEvent) : void
      {
         var userBagNum:int;
         var temBagNum:int;
         var gold:int;
         var clickCheckHandler:Function;
         var okfun:Function;
         var win:ConfirmSwitchShowWindow = null;
         var _batch:BatchWheelWindows = null;
         var e:MouseEvent = param1;
         var nowTime:Number = Number(TimeManager.getInstance().getTime());
         if(nowTime >= this.endTime)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.goldNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("HappyBigWheelModule.16"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         userBagNum = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         temBagNum = int(MainData.getInstance().bagData.temBag.getLastGridsNum());
         if(userBagNum + temBagNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("allBlueFish.15"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         gold = this.currentIndex == 1 ? rollGold1 : rollGold2;
         if(e.currentTarget == this.btn1)
         {
            if(this.freeTurnNum <= 0)
            {
               if(MainData.getInstance().userData.gold_num < gold)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_HAPPYBIGWHEEL_TIPS1))
               {
                  this._proxy.roll(this.currentIndex);
               }
               else
               {
                  clickCheckHandler = function(param1:Event = null):void
                  {
                     var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_HAPPYBIGWHEEL_TIPS1,win.cbAlertAgain.isCheck);
                     AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
                  };
                  okfun = function():void
                  {
                     _proxy.roll(currentIndex);
                  };
                  win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowHappyBigWheelModule") as ConfirmSwitchShowWindow;
                  win && (win.cbAlertAgain.isCheck = false);
                  win = PopUpCenter.confirmSwitchShowWin(this,"HappyBigWheelModule",StringUtil.substitute(Globalization.getString("HappyBigWheelModule.10"),gold),okfun,clickCheckHandler,0,true);
                  win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
               }
               return;
            }
            this._proxy.roll(this.currentIndex);
         }
         else
         {
            PopUpCenter.removePopUp(BatchWheelWindows.NAME);
            _batch = new BatchWheelWindows(this.freeTurnNum,this.goldNum,gold,this.currentIndex);
            PopUpCenter.addPopUp(BatchWheelWindows.NAME,_batch,true,true);
         }
      }
      
      private function onUpdateBtn(param1:MouseEvent) : void
      {
         var clickCheckHandler:Function;
         var okfun:Function;
         var gold:int = 0;
         var win:ConfirmSwitchShowWindow = null;
         var e:MouseEvent = param1;
         var nowTime:Number = Number(TimeManager.getInstance().getTime());
         if(nowTime >= this.endTime)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("notice.2"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(this.updateGoldNum <= 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("HappyBigWheelModule.17"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         gold = this.currentIndex == 1 ? refreshGold1 : refreshGold2;
         if(this.freeUpdateNum > 0)
         {
            this._proxy.updateList(this.currentIndex);
         }
         else if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_HAPPYBIGWHEEL_TIPS2))
         {
            if(MainData.getInstance().userData.gold_num < gold)
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            this._proxy.updateList(this.currentIndex);
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.NODE_HAPPYBIGWHEEL_TIPS2,win.cbAlertAgain.isCheck);
               AppFacade.instance.sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            okfun = function():void
            {
               if(MainData.getInstance().userData.gold_num < gold)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("worldBoatStr.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               _proxy.updateList(currentIndex);
            };
            win = PopUpCenter.getWinByName(this.name + "confirmSwitchShowWindowHappyBigWheelModule1") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this,"HappyBigWheelModule1",StringUtil.substitute(Globalization.getString("HappyBigWheelModule.11"),gold),okfun,clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      private function freeWheelItem(param1:Array) : void
      {
         var h:int;
         var i:int;
         var str:String = null;
         var a:Array = null;
         var t:int = 0;
         var slotTemplete:SlotTemplete = null;
         var arr:Array = param1;
         var c:int = 0;
         while(c < this.selectBgArr.length)
         {
            this.selectBgArr[c].visible = false;
            c++;
         }
         h = 0;
         while(h < this.youxiuArr.length)
         {
            t = 0;
            while(t < arr.length)
            {
               str = XmlManager.HappyBigWheelReward.children().(@id == int(arr[t])).attribute("itemid");
               a = str.split("|");
               if(int(a[0]) == this.youxiuArr[h])
               {
                  this.selectBgArr[t].visible = true;
               }
               t++;
            }
            h++;
         }
         i = 0;
         while(i < arr.length)
         {
            if(!this.itemArr[i])
            {
               break;
            }
            str = XmlManager.HappyBigWheelReward.children().(@id == int(arr[i])).attribute("itemid");
            a = str.split("|");
            slotTemplete = new SlotTemplete();
            slotTemplete.tempID = a[0];
            slotTemplete.num = a[1];
            this.itemArr[i].setItem(slotTemplete,false,false,false,false);
            (this.itemArr[i] as Slot)._itemNum_txt.rotationZ = 0;
            i++;
         }
      }
      
      private function onTabBtn(param1:MouseEvent) : void
      {
         this.currentIndex = param1.currentTarget == this.tabBtn1 ? 1 : 2;
         if(this.currentIndex == 1)
         {
            this.tabBtn1.isCheck = true;
            this.tabBtn1.mouseEnabled = false;
            this.tabBtn2.isCheck = false;
            this.tabBtn2.mouseEnabled = true;
            this.freeWheelItem(this.rewardList1);
            this.pointer.rotation = HappyBigWheelMediator.rotation1;
            this.btnEffect.x = this.tabBtn1.x + 80;
            this.btnEffect.y = this.tabBtn1.y + 25;
            this.selectBg.y = 130;
            this.btn1.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.22"),rollGold1));
            this.updateBtn.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.20"),refreshGold1));
         }
         else
         {
            this.tabBtn1.isCheck = false;
            this.tabBtn1.mouseEnabled = true;
            this.tabBtn2.isCheck = true;
            this.tabBtn2.mouseEnabled = false;
            this.freeWheelItem(this.rewardList2);
            this.pointer.rotation = HappyBigWheelMediator.rotation2;
            this.btnEffect.x = this.tabBtn2.x + 80;
            this.btnEffect.y = this.tabBtn2.y + 25;
            this.selectBg.y = 340;
            this.btn1.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.22"),rollGold2));
            this.updateBtn.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.20"),refreshGold2));
         }
         this.addelItemEffecf(false);
      }
      
      public function returnInFo(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         this.tabBtn1.isCheck = true;
         this.tabBtn1.mouseEnabled = false;
         this.tabBtn2.isCheck = false;
         this.tabBtn2.mouseEnabled = true;
         this.btnEffect.x = this.tabBtn1.x + 80;
         this.btnEffect.y = this.tabBtn1.y + 25;
         this.rewardList1 = param1.rewardList1;
         this.rewardList2 = param1.rewardList2;
         this.freeTurnNum = param1.free_roll_times;
         this.freeUpdateNum = param1.free_refreash_times;
         this.goldNum = param1.gold_roll_num;
         this.updateGoldNum = param1.gold_refreash_num;
         this.freeWheelItem(this.rewardList1);
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.5"),this.freeTurnNum);
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.14"),this.goldNum);
         this.freeUpdateTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.6"),this.freeUpdateNum);
         this.updateGoldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.15"),this.updateGoldNum);
         HappyBigWheelMediator.rotation1 = 0;
         HappyBigWheelMediator.rotation2 = 0;
         _loc2_ = 0;
         while(_loc2_ < this.rewardList1.length)
         {
            if(this.rewardList1[_loc2_] == param1.index1)
            {
               if(_loc2_ == 2)
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation + 8;
               }
               else if(_loc2_ == 3)
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation + 2;
               }
               else if(_loc2_ == 5)
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation - 3;
               }
               else if(_loc2_ == 7)
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation + 3;
               }
               else if(_loc2_ == 10)
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation - 8;
               }
               else
               {
                  HappyBigWheelMediator.rotation1 = this.itemArr[_loc2_].rotation;
               }
               break;
            }
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < this.rewardList2.length)
         {
            if(this.rewardList2[_loc2_] == param1.index2)
            {
               if(_loc2_ == 2)
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation + 8;
               }
               else if(_loc2_ == 3)
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation + 2;
               }
               else if(_loc2_ == 5)
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation - 3;
               }
               else if(_loc2_ == 7)
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation + 3;
               }
               else if(_loc2_ == 10)
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation - 8;
               }
               else
               {
                  HappyBigWheelMediator.rotation2 = this.itemArr[_loc2_].rotation;
               }
               break;
            }
            _loc2_++;
         }
         if(this.currentIndex == 1)
         {
            this.pointer.rotation = HappyBigWheelMediator.rotation1;
         }
         else
         {
            this.pointer.rotation = HappyBigWheelMediator.rotation2;
         }
      }
      
      public function returnReflesh(param1:Object) : void
      {
         var startNp:Point;
         var endNp:Point;
         var ringGrain:GrainMove = null;
         var complete:Function = null;
         var obj:Object = param1;
         complete = function(param1:Event):void
         {
            ringGrain.removeEventListener(GrainMove.PLAY_COMPLETE,complete);
            updateBtn.enabled = true;
            addelUpdateEffect(true);
         };
         this.addelItemEffecf(false);
         this.updateBtn.enabled = false;
         this.addelUpdateEffect(false);
         startNp = this.localToGlobal(new Point(this.updateBtn.x,this.updateBtn.y));
         endNp = this.localToGlobal(new Point(500,300));
         ringGrain = new GrainMove(1);
         ringGrain.addEventListener(GrainMove.PLAY_COMPLETE,complete);
         ringGrain.setGrain(startNp,endNp);
         if(obj.type == 1)
         {
            this.rewardList1 = obj.rewardList;
            HappyBigWheelMediator.rotation1 = 0;
            this.pointer.rotation = HappyBigWheelMediator.rotation1;
         }
         else
         {
            this.rewardList2 = obj.rewardList;
            HappyBigWheelMediator.rotation2 = 0;
            this.pointer.rotation = HappyBigWheelMediator.rotation2;
         }
         if(this.freeUpdateNum > 0)
         {
            --this.freeUpdateNum;
         }
         else
         {
            --this.updateGoldNum;
         }
         this.freeUpdateTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.6"),this.freeUpdateNum);
         this.updateGoldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.15"),this.updateGoldNum);
         this.freeWheelItem(obj.rewardList);
      }
      
      public function returnRoll(param1:Object) : void
      {
         var arr:Array;
         var i:int;
         var onFinishTween:Function;
         var rotation:int = 0;
         var X:int = 0;
         var Y:int = 0;
         var index:int = 0;
         var itemComp:GetItemWindow = null;
         var obj:Object = param1;
         this.addelItemEffecf(false);
         if(this.freeTurnNum > 0)
         {
            this.freeTurnNum -= obj.num;
         }
         else if(this.freeTurnNum == 0)
         {
            this.goldNum -= obj.num;
         }
         if(this.freeTurnNum < 0)
         {
            this.goldNum += this.freeTurnNum;
         }
         if(this.goldNum < 0)
         {
            this.goldNum = 0;
         }
         if(this.freeTurnNum < 0)
         {
            this.freeTurnNum = 0;
         }
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.5"),this.freeTurnNum);
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.14"),this.goldNum);
         rotation = 0;
         X = 0;
         Y = 0;
         index = 0;
         arr = this.currentIndex == 1 ? this.rewardList1 : this.rewardList2;
         i = 0;
         while(i < arr.length)
         {
            if(arr[i] == obj.arr[obj.arr.length - 1])
            {
               X = int(this.itemArr[i].x);
               Y = int(this.itemArr[i].y);
               rotation = int(this.itemArr[i].rotation);
               index = i;
               break;
            }
            i++;
         }
         if(this.currentIndex == 1)
         {
            HappyBigWheelMediator.rotation1 = rotation;
         }
         else
         {
            HappyBigWheelMediator.rotation2 = rotation;
         }
         if(obj.isOne)
         {
            onFinishTween = function():void
            {
               isOver = false;
               if(currentIndex == 1)
               {
                  tabBtn2.enabled = true;
               }
               else
               {
                  tabBtn1.enabled = true;
               }
               btn1.enabled = true;
               btn2.enabled = true;
               updateBtn.enabled = true;
               addelUpdateEffect(updateBtn.enabled);
               addelItemEffecf(true,index,X,Y,rotation);
               _tweenLite = null;
               if(index == 2)
               {
                  pointer.rotation = rotation + 8;
               }
               else if(index == 3)
               {
                  pointer.rotation = rotation + 2;
               }
               else if(index == 5)
               {
                  pointer.rotation = rotation - 3;
               }
               else if(index == 7)
               {
                  pointer.rotation = rotation + 3;
               }
               else if(index == 10)
               {
                  pointer.rotation = rotation - 8;
               }
               else
               {
                  pointer.rotation = rotation;
               }
               PopUpCenter.removePopUp(GetItemWindow.NAME);
               var _loc1_:GetItemWindow = new GetItemWindow(obj.itemList);
               PopUpCenter.addPopUp(GetItemWindow.NAME,_loc1_,true,true);
            };
            if(this.currentIndex == 1)
            {
               this.tabBtn2.enabled = false;
            }
            else
            {
               this.tabBtn1.enabled = false;
            }
            this.btn1.enabled = false;
            this.btn2.enabled = false;
            this.updateBtn.enabled = false;
            this.addelUpdateEffect(this.updateBtn.enabled);
            this.isOver = true;
            this._itemList = obj.itemList;
            this._tweenLite = TweenLite.to(this.pointer,8,{
               "rotation":7 * 360 + rotation,
               "ease":Cubic.easeOut,
               "onComplete":onFinishTween
            });
         }
         else
         {
            this.addelItemEffecf(true,index,X,Y,rotation);
            if(index == 2)
            {
               this.pointer.rotation = rotation + 8;
            }
            else if(index == 3)
            {
               this.pointer.rotation = rotation + 2;
            }
            else if(index == 5)
            {
               this.pointer.rotation = rotation - 3;
            }
            else if(index == 7)
            {
               this.pointer.rotation = rotation + 3;
            }
            else if(index == 10)
            {
               this.pointer.rotation = rotation - 8;
            }
            else
            {
               this.pointer.rotation = rotation;
            }
            PopUpCenter.removePopUp(GetItemWindow.NAME);
            itemComp = new GetItemWindow(obj.itemList);
            PopUpCenter.addPopUp(GetItemWindow.NAME,itemComp,true,true);
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.currentIndex = 1;
         this._proxy.getInfo();
         this.btnEffect.x = this.tabBtn1.x + 80;
         this.btnEffect.y = this.tabBtn1.y + 25;
         this.selectBg.y = 130;
         this.updateRewardList();
         this.btn1.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.22"),rollGold1));
         this.updateBtn.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.20"),refreshGold1));
         this.addelUpdateEffect(true);
      }
      
      private function updateRewardList() : void
      {
         var idArr:Array;
         var idArr1:Array;
         var idArr2:Array;
         var itemIDArr:Array;
         var max:int;
         var isSameArr:Array;
         var array:Array;
         var node:XML = null;
         var i:int = 0;
         var showTime:String = null;
         var starTimeStr:String = null;
         var endTimeStr:String = null;
         var nowTime:Number = NaN;
         var slot:Slot = null;
         var slotItem:SlotTemplete = null;
         var isSame:Boolean = false;
         var openSeverTimeYes:Boolean = false;
         var openSeverTime:Number = NaN;
         var openSeverTimeEnd:Number = NaN;
         var itemID:int = 0;
         var a:int = 0;
         var obj:Object = null;
         var b:int = 0;
         var index:int = 0;
         var arr:Array = null;
         var c:int = 0;
         var xmlList:XMLList = XmlManager.HappyBigWheel.children();
         var id:int = 0;
         this.startTime = 0;
         this.endTime = 0;
         i = 0;
         while(i < xmlList.length())
         {
            node = xmlList[i];
            id = int(node.@id);
            showTime = node.@showtime;
            starTimeStr = node.@starttime;
            endTimeStr = node.@endtime;
            openSeverTime = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
            openSeverTimeEnd = Number(ModelUtilities.timeStringToNumber(showTime));
            if(openSeverTime <= openSeverTimeEnd)
            {
               openSeverTimeYes = true;
            }
            if(openSeverTimeYes)
            {
               this.startTime = ModelUtilities.timeStringToNumber(starTimeStr);
               this.endTime = ModelUtilities.timeStringToNumber(endTimeStr);
               nowTime = Number(TimeManager.getInstance().getTime());
               if(nowTime > this.startTime && nowTime < this.endTime)
               {
                  break;
               }
            }
            i++;
         }
         this.youxiuArr = XmlManager.HappyBigWheel.children().(@id == id).attribute("SuperiorGoods").toString().split(",");
         i = 0;
         while(i < this.youxiuArr.length)
         {
            itemID = int(XmlManager.HappyBigWheelReward.children().(@id == int(youxiuArr[i])).attribute("itemid").toString().split("|")[0]);
            this.youxiuArr[i] = itemID;
            i++;
         }
         idArr = [];
         idArr1 = node.@SuperiorGoods.toString().split(",");
         idArr2 = node.@NormalGoods.toString().split(",");
         itemIDArr = [];
         max = int(XmlManager.HappyBigWheelReward.children().length);
         i = 0;
         while(i < idArr1.length)
         {
            if(idArr1[i] == "")
            {
               idArr1.splice(i,1);
            }
            else
            {
               a = 0;
               while(a < idArr2.length)
               {
                  if(idArr1[i] == idArr2[a] || idArr2[a] == "")
                  {
                     idArr2.splice(a,1);
                     break;
                  }
                  a++;
               }
            }
            i++;
         }
         idArr = idArr1.concat(idArr2);
         i = 0;
         while(i < idArr.length)
         {
            obj = {};
            obj.id = int(XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("itemid").toString().split("|")[0]);
            obj.show_priority = XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("show_priority")[0];
            obj.num = int(XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("itemid").toString().split("|")[1]);
            itemIDArr.push(obj);
            i++;
         }
         itemIDArr.sortOn("show_priority",Array.NUMERIC);
         isSameArr = [];
         if(this.box1 == null)
         {
            this.box1 = new UIBox();
            this.box1.lineMaxChildrenNumber = 4;
            this.box1.rowSpace = 5;
         }
         else
         {
            while(this.box1.numChildren > 0)
            {
               this.box1.removeChildAt(0);
            }
         }
         i = 0;
         while(i < itemIDArr.length)
         {
            isSame = false;
            b = 0;
            while(b < isSameArr.length)
            {
               if(itemIDArr[i].id == isSameArr[b].id)
               {
                  isSame = true;
                  break;
               }
               b++;
            }
            if(!isSame)
            {
               isSameArr.push(itemIDArr[i]);
            }
            i++;
         }
         i = 0;
         while(i < isSameArr.length)
         {
            slot = new Slot();
            slotItem = new SlotTemplete();
            slotItem.tempID = isSameArr[i].id;
            slotItem.num = 1;
            slot.setItem(slotItem,false,false,false,false);
            this.box1.addChild(slot);
            i++;
         }
         if(this.sc1 == null)
         {
            this.sc1 = addChild(new ScrollPane(225,155)) as ScrollPane;
            this.sc1.x = 556 + 230;
            this.sc1.y = 165;
            this.sc1.addToPane(this.box1);
         }
         else
         {
            this.sc1.nowUpdateUI();
            this.sc1.updateMaxHeight(155);
         }
         idArr = [];
         itemIDArr = [];
         isSameArr = [];
         idArr1 = node.@MinorWheelPrize.toString().split(",");
         idArr2 = node.@NormalGoods.toString().split(",");
         i = 0;
         while(i < idArr1.length)
         {
            index = int(idArr1[i].split("|")[0]);
            arr = XmlManager.HappyBigWheel.children().(@id == node.@id).attribute("Material_" + index).toString().split(",");
            idArr = idArr.concat(arr);
            i++;
         }
         i = 0;
         while(i < idArr.length)
         {
            a = 0;
            while(a < idArr2.length)
            {
               if(idArr[i] == idArr2[a] || idArr[a] == "")
               {
                  idArr2.splice(a,1);
                  break;
               }
               a++;
            }
            i++;
         }
         idArr = idArr.concat(idArr2);
         i = 0;
         while(i < idArr.length)
         {
            obj = {};
            obj.id = int(XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("itemid").toString().split("|")[0]);
            obj.show_priority = XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("show_priority")[0];
            obj.num = int(XmlManager.HappyBigWheelReward.children().(@id == int(idArr[i])).attribute("itemid").toString().split("|")[1]);
            itemIDArr.push(obj);
            i++;
         }
         itemIDArr.sortOn("show_priority",Array.NUMERIC);
         array = [];
         if(this.box2 == null)
         {
            this.box2 = new UIBox();
            this.box2.lineMaxChildrenNumber = 4;
            this.box2.rowSpace = 5;
         }
         else
         {
            while(this.box2.numChildren > 0)
            {
               this.box2.removeChildAt(0);
            }
         }
         i = 0;
         while(i < itemIDArr.length)
         {
            isSame = false;
            c = 0;
            while(c < isSameArr.length)
            {
               if(itemIDArr[i].id == isSameArr[c].id)
               {
                  isSame = true;
                  break;
               }
               c++;
            }
            if(!isSame)
            {
               isSameArr.push(itemIDArr[i]);
            }
            i++;
         }
         i = 0;
         while(i < isSameArr.length)
         {
            slot = new Slot();
            slotItem = new SlotTemplete();
            slotItem.tempID = isSameArr[i].id;
            slotItem.num = 1;
            slot.setItem(slotItem,false,false,false,false);
            this.box2.addChild(slot);
            i++;
         }
         if(this.sc2 == null)
         {
            this.sc2 = addChild(new ScrollPane(225,155)) as ScrollPane;
            this.sc2.x = 556 + 230;
            this.sc2.y = 170 + 210;
            this.sc2.addToPane(this.box2);
         }
         else
         {
            this.sc2.nowUpdateUI();
            this.sc2.updateMaxHeight(155);
         }
         nowTime = Number(TimeManager.getInstance().getTime());
         if(nowTime > this.startTime && nowTime < this.endTime)
         {
            this.timer.start((this.endTime - nowTime) / 1000);
            this.timerTxt.text = this.timer.nextTimeFormat;
         }
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this.timerTxt.text = this.timer.nextTimeFormat;
      }
      
      private function onTimerCompleteHandler(param1:Event) : void
      {
         this._proxy.getInfo();
         this.updateRewardList();
      }
      
      private function onCloseWindow(param1:MouseEvent) : void
      {
         this.close();
      }
      
      private function addelUpdateEffect(param1:Boolean) : void
      {
         if(param1)
         {
            if(this.updateEffect == null)
            {
               this.updateEffect = AssetManager.getMc("updateEffect");
               this.updateEffect.mouseEnabled = false;
               this.updateEffect.mouseChildren = false;
               this.updateEffect.x = this.updateBtn.x + 30;
               this.updateEffect.y = this.updateBtn.y + 25;
               this.addChild(this.updateEffect);
            }
         }
         else if(this.updateEffect != null)
         {
            this.updateEffect.parent.removeChild(this.updateEffect);
            this.updateEffect.stop();
            this.updateEffect = null;
         }
      }
      
      private function addelItemEffecf(param1:Boolean, param2:int = 0, param3:int = 0, param4:int = 0, param5:int = 0) : void
      {
         if(param1 && this.effect == null)
         {
            this.effect = AssetManager.getMc("RightLight50");
            this.effect.mouseEnabled = false;
            this.effect.mouseChildren = false;
            this.effect.rotation = param5;
            addChild(this.effect);
            switch(param2)
            {
               case 0:
                  this.effect.x = param3 + 15;
                  this.effect.y = param4 + 30;
                  break;
               case 1:
                  this.effect.x = param3;
                  this.effect.y = param4 + 35;
                  break;
               case 2:
                  this.effect.x = param3 - 15;
                  this.effect.y = param4 + 28;
                  break;
               case 3:
                  this.effect.x = param3 - 30;
                  this.effect.y = param4 + 15;
                  break;
               case 4:
                  this.effect.x = param3 - 35;
                  this.effect.y = param4;
                  break;
               case 5:
                  this.effect.x = param3 - 27;
                  this.effect.y = param4 - 20;
                  break;
               case 6:
                  this.effect.x = param3 - 15;
                  this.effect.y = param4 - 30;
                  break;
               case 7:
                  this.effect.x = param3 - 1;
                  this.effect.y = param4 - 33;
                  break;
               case 8:
                  this.effect.x = param3 + 15;
                  this.effect.y = param4 - 28;
                  break;
               case 9:
                  this.effect.x = param3 + 30;
                  this.effect.y = param4 - 17;
                  this.effect.x = param3 + 30;
                  this.effect.y = param4 - 15;
                  break;
               case 10:
                  this.effect.x = param3 + 35;
                  this.effect.y = param4 + 3;
                  break;
               case 11:
                  this.effect.x = param3 + 29;
                  this.effect.y = param4 + 18;
            }
         }
         else if(this.effect != null)
         {
            this.effect.stop();
            this.effect.parent.removeChild(this.effect);
            this.effect = null;
         }
      }
      
      override public function close() : void
      {
         var _loc1_:GetItemWindow = null;
         if(this.isOver)
         {
            if(this._tweenLite)
            {
               this._tweenLite.kill();
               this._tweenLite = null;
               this.btn1.enabled = true;
               this.btn2.enabled = true;
               this.tabBtn1.enabled = true;
               this.tabBtn2.enabled = true;
               this.updateBtn.enabled = true;
               this.addelUpdateEffect(this.updateBtn.enabled);
            }
            PopUpCenter.removePopUp(GetItemWindow.NAME);
            _loc1_ = new GetItemWindow(this._itemList);
            PopUpCenter.addPopUp(GetItemWindow.NAME,_loc1_,true,true);
            this.isOver = false;
         }
         this.addelItemEffecf(false);
         this.addelUpdateEffect(false);
         this.timer.stop();
         this.updateEffect;
         super.close();
      }
   }
}

