package newHappybigwheelmodule.mvc.view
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
   import newHappybigwheelmodule.mvc.model.NewHappyBigWheelProxy;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class NewHappyBigWheelWindow extends PopUpWindow
   {
      
      public static var refreshGold1:int;
      
      public static var refreshGold2:int;
      
      public static var rollGold1:int;
      
      public static var rollGold2:int;
      
      private var _proxy:NewHappyBigWheelProxy;
      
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
      
      private var isOver:Boolean = false;
      
      private var _tweenLite:TweenLite;
      
      private var updateBtn:ImgButton;
      
      private var updateFreshEffect:MovieClip;
      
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
      
      private var btn_showList:ImgButton;
      
      private var btn_awardList:ImgButton;
      
      private var awardListSpt:UISprite;
      
      private var listSpt:UISprite;
      
      private var _bellySlot:BellySlot;
      
      private var btn_refreshBelly:ImgButton;
      
      private var _high_dropArr:Array;
      
      private var _low_dropArr:Array;
      
      private var awardListBg:UISkin;
      
      private var btn_drop:ImgButton;
      
      private var _spirit_opened:int;
      
      private var _high_roll_times:Object;
      
      private var _low_roll_times:Object;
      
      private var _free_roll_times:Object;
      
      private var _bellyNum:int;
      
      private var startTime:Number;
      
      private var endTime:Number;
      
      private var lastTime:Number;
      
      private var goldSpt:GoldUISprite;
      
      private var scroll:ScrollPane;
      
      private var listMask:UISprite;
      
      private var _isShowList:Boolean;
      
      private var btn_hideList:ImgButton;
      
      public function NewHappyBigWheelWindow()
      {
         var _loc3_:XML = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc1_:UISkin = new UISkin(AssetManager.getGlobal_ImgData("thisBg_1"));
         super(1172,727,_loc1_,false);
         isLive = true;
         var _loc2_:XMLList = XmlManager.HappyBigWheel.children();
         var _loc4_:* = int(_loc2_.length() - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc6_ = int(_loc3_.@id);
            _loc7_ = _loc3_.@showtime;
            _loc8_ = _loc3_.@starttime;
            _loc9_ = _loc3_.@endtime;
            _loc10_ = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
            _loc11_ = Number(ModelUtilities.timeStringToNumber(_loc7_));
            if(_loc10_ <= _loc11_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc12_ = Number(ModelUtilities.timeStringToNumber(_loc8_));
               _loc13_ = Number(ModelUtilities.timeStringToNumber(_loc9_));
               _loc14_ = Number(TimeManager.getInstance().getTime());
               if(_loc14_ > _loc12_ && _loc14_ < _loc13_)
               {
                  refreshGold1 = int(_loc3_.attribute("RefreshCost").toString().split("|")[0]);
                  refreshGold2 = int(_loc3_.attribute("RefreshCost").toString().split("|")[1]);
                  rollGold1 = int(_loc3_.attribute("RollCost").toString().split("|")[0]);
                  rollGold2 = int(_loc3_.attribute("RollCost").toString().split("|")[1]);
                  break;
               }
            }
            _loc4_--;
         }
         this.init();
         closeBtn.x = this.width - closeBtn.width;
         AppFacade.instance.registerMediator(new NewHappyBigWheelMediator(this));
         this._proxy = AppFacade.instance.retrieveProxy(NewHappyBigWheelProxy.NAME) as NewHappyBigWheelProxy;
      }
      
      private function init() : void
      {
         var _loc9_:int = 0;
         var _loc13_:Slot = null;
         var _loc14_:MovieClip = null;
         this.lastTime = 0;
         this.goldSpt = new GoldUISprite();
         this.addChild(this.goldSpt);
         this.goldSpt.x = 760 + 50;
         this.goldSpt.y = 225;
         var _loc1_:ImgButton = new ImgButton(UIManager.getMultiUISkin("helpBtn_1"));
         this.addChild(_loc1_);
         _loc1_.x = 108;
         _loc1_.y = 600;
         _loc1_.addEventListener(MouseEvent.CLICK,this.onHelpWindow);
         var _loc2_:ImgButton = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_CloseBtn_1"));
         _loc2_.x = 1007;
         _loc2_.y = 40;
         _loc2_.addEventListener(MouseEvent.CLICK,this.onCloseWindow);
         this.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("Gl.163") + ":",TextFormatLib.format_0xFFB932_12px);
         addChild(_loc3_);
         _loc3_.x = 780;
         _loc3_.y = 620;
         this.timerTxt = new Label("00:00:00",TextFormatLib.format_0x00FF00_12px);
         this.timerTxt.autoSize = "left";
         var _loc4_:UISprite = new UISprite();
         _loc4_.x = 860;
         _loc4_.y = 620;
         _loc4_.setToolTip(Globalization.getString("HappyBigWheelModule.21"));
         _loc4_.addChild(this.timerTxt);
         this.addChild(_loc4_);
         this._bellySlot = new BellySlot("beili01");
         this.btn_showList = new ImgButton(UIManager.getMultiUISkin("dropBtn"));
         this.btn_showList.x = 948 + 20;
         this.btn_showList.y = 600;
         this.addChild(this.btn_showList);
         this.btn_showList.addEventListener(MouseEvent.CLICK,this.onShowListHandler);
         var _loc5_:UISkin = new UISkin(AssetManager.getGlobal_ImgData("black_bg"));
         _loc5_.x = 50;
         _loc5_.setSize(260,210);
         this.awardListSpt = new UISprite();
         this.awardListBg = new UISkin(AssetManager.getGlobal_ImgData("awardListBg"));
         this.awardListSpt.addChild(this.awardListBg);
         var _loc6_:Label = new Label(Globalization.getString("HappyBigWheelModule.24"),TextFormatLib.format_0xFFB932_14px);
         this.awardListSpt.addChild(_loc6_);
         this.awardListSpt.setSize(205,193);
         _loc6_.x = 32;
         _loc6_.y = 25;
         _loc6_ = new Label(Globalization.getString("HappyBigWheelModule.23"),TextFormatLib.format_0xFFF000_14px);
         this.awardListSpt.addChild(_loc6_);
         _loc6_.x = 76;
         _loc6_.y = 3;
         _loc6_ = new Label(Globalization.getString("HappyBigWheelModule.25"),TextFormatLib.format_0xFFB932_14px);
         this.awardListSpt.addChild(_loc6_);
         _loc6_.x = 127;
         _loc6_.y = 25;
         this.scroll = new ScrollPane(205,140);
         this.awardListSpt.addChild(this.scroll);
         this.listSpt = new UISprite();
         this.scroll.addToPane(this.listSpt);
         this.scroll.y = 50;
         this.scroll.nowUpdateUI();
         this.scroll.updateMaxHeight(140);
         this.awardListSpt.x = 790 + 50;
         this.awardListSpt.y = 360;
         this.listMask = new UISprite();
         this.listMask.graphics.beginFill(0);
         this.listMask.graphics.drawRect(0,0,205,30);
         this.listMask.graphics.endFill();
         this.listMask.setSize(205,28);
         this.awardListSpt.addChild(this.listMask);
         this.awardListSpt.mask = this.listMask;
         this.addChild(this.awardListSpt);
         this.btn_refreshBelly = new ImgButton(UIManager.getMultiUISkin("refreshBtn"));
         this.addChild(this.btn_refreshBelly);
         this.btn_refreshBelly.x = 950 + 50;
         this.btn_refreshBelly.y = 305;
         this.btn_refreshBelly.addEventListener(MouseEvent.CLICK,this.onRefreshBellyHandler);
         this.btn_refreshBelly.setToolTip(Globalization.getString("HappyBigWheelModule.27"));
         var _loc7_:UISprite = new UISprite();
         _loc7_.x = 50;
         this.addChild(_loc7_);
         var _loc8_:UISkin = UIManager.getUISkin("wheelBg_1");
         _loc8_.x = 236;
         _loc8_.y = 130;
         _loc7_.addChild(_loc8_);
         _loc9_ = 0;
         while(_loc9_ < 12)
         {
            _loc13_ = new Slot(null,true);
            switch(_loc9_)
            {
               case 0:
                  _loc13_.x = -30 + 569;
                  _loc13_.y = 60 + 175;
                  _loc13_.rotation = 15;
                  break;
               case 1:
                  _loc13_.x = -30 + 650;
                  _loc13_.y = 60 + 210;
                  _loc13_.rotation = 45;
                  break;
               case 2:
                  _loc13_.x = -30 + 700;
                  _loc13_.y = 60 + 275;
                  _loc13_.rotation = 70;
                  break;
               case 3:
                  _loc13_.x = -30 + 710;
                  _loc13_.y = 60 + 365;
                  _loc13_.rotation = 105;
                  break;
               case 4:
                  _loc13_.x = -30 + 680;
                  _loc13_.y = 60 + 445;
                  _loc13_.rotation = 135;
                  break;
               case 5:
                  _loc13_.x = -30 + 610;
                  _loc13_.y = 60 + 500;
                  _loc13_.rotation = 170;
                  break;
               case 6:
                  _loc13_.x = -30 + 530;
                  _loc13_.y = 60 + 510;
                  _loc13_.rotation = 195;
                  break;
               case 7:
                  _loc13_.x = -30 + 450;
                  _loc13_.y = 60 + 480;
                  _loc13_.rotation = 220;
                  break;
               case 8:
                  _loc13_.x = -30 + 392;
                  _loc13_.y = 60 + 415;
                  _loc13_.rotation = 255;
                  break;
               case 9:
                  _loc13_.x = -30 + 380;
                  _loc13_.y = 60 + 330;
                  _loc13_.rotation = 285;
                  break;
               case 10:
                  _loc13_.x = 405 - 30;
                  _loc13_.y = 240 + 60;
                  _loc13_.rotation = 320;
                  break;
               case 11:
                  _loc13_.x = 480 - 30;
                  _loc13_.y = 187 + 60;
                  _loc13_.rotation = 345;
                  this._bellySlot.x = 480 - 30;
                  this._bellySlot.y = 187 + 60;
                  this._bellySlot.rotation = 345;
            }
            _loc14_ = AssetManager.getMc("wheelSelectBg_1");
            _loc14_.mouseChildren = _loc14_.mouseEnabled = false;
            _loc14_.x = 518;
            _loc14_.y = 405;
            if(_loc9_ == 2)
            {
               _loc14_.rotation = _loc13_.rotation - 10;
            }
            else if(_loc9_ == 5 || _loc9_ == 10)
            {
               if(_loc9_ == 5)
               {
                  _loc14_.rotation = _loc13_.rotation - 21;
               }
               else
               {
                  _loc14_.rotation = _loc13_.rotation - 20;
               }
            }
            else if(_loc9_ == 6 || _loc9_ == 9)
            {
               _loc14_.rotation = _loc13_.rotation - 16;
            }
            else if(_loc9_ == 7)
            {
               _loc14_.rotation = _loc13_.rotation - 11;
            }
            else
            {
               _loc14_.rotation = _loc13_.rotation - 15;
            }
            _loc14_.visible = false;
            _loc7_.addChild(_loc14_);
            this.selectBgArr.push(_loc14_);
            _loc7_.addChild(_loc13_);
            this.itemArr.push(_loc13_);
            _loc9_++;
         }
         _loc7_.addChild(this._bellySlot);
         _loc8_ = UIManager.getUISkin("wheelBg1_2");
         _loc8_.x = 236;
         _loc8_.y = 130;
         _loc7_.addChild(_loc8_);
         var _loc10_:UISkin = UIManager.getUISkin("round_1");
         _loc10_.x = 422;
         _loc10_.y = 270;
         _loc7_.addChild(_loc10_);
         this.btn1 = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_Btn1_1"));
         this.btn1.x = 423;
         this.btn1.y = 325;
         this.btn1.addEventListener(MouseEvent.CLICK,this.btnOnClick);
         _loc7_.addChild(this.btn1);
         this.btn2 = new ImgButton(UIManager.getMultiUISkin("HappyBigWheel_Btn2_1"));
         this.btn2.x = 423;
         this.btn2.y = 395;
         this.btn2.addEventListener(MouseEvent.CLICK,this.btnOnClick);
         _loc7_.addChild(this.btn2);
         this.pointer = AssetManager.getMc("pointer_1");
         this.pointer.x = 518;
         this.pointer.y = 405;
         this.pointer.play();
         this.pointer.mouseChildren = this.pointer.mouseEnabled = false;
         _loc7_.addChild(this.pointer);
         var _loc11_:Array = XmlManager.HappyBigWheel.children()[0].attribute("FreeTime").toString().split("|");
         this.freeTurnTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.32"),0);
         _loc4_ = new UISprite();
         _loc4_.x = 290;
         _loc4_.y = 662;
         _loc4_.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.18"),_loc11_[1]));
         this.freeTurnTxt.x = (_loc4_.width - this.freeTurnTxt.width) / 2;
         this.freeTurnTxt.y = (_loc4_.height - this.freeTurnTxt.height) / 2;
         _loc4_.addChild(this.freeTurnTxt);
         this.addChild(_loc4_);
         this.freeUpdateTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         this.freeUpdateTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.6"),0);
         _loc4_ = new UISprite();
         _loc4_.x = 470;
         _loc4_.y = 662;
         _loc4_.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.19"),_loc11_[0]));
         this.freeUpdateTxt.x = (_loc4_.width - this.freeUpdateTxt.width) / 2;
         this.freeUpdateTxt.y = (_loc4_.height - this.freeUpdateTxt.height) / 2;
         _loc4_.addChild(this.freeUpdateTxt);
         this.addChild(_loc4_);
         _loc4_ = new UISprite();
         this.goldNumTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         _loc4_.x = 650;
         _loc4_.y = 662;
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.33"),0);
         this.goldNumTxt.x = (_loc4_.width - this.goldNumTxt.width) / 2;
         this.goldNumTxt.y = (_loc4_.height - this.goldNumTxt.height) / 2;
         _loc4_.addChild(this.goldNumTxt);
         this.addChild(_loc4_);
         _loc4_ = new UISprite();
         this.updateGoldNumTxt = new Label("",TextFormatLib.format_0xFFED89_12px_s);
         _loc4_.x = 855;
         _loc4_.y = 662;
         this.updateGoldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.15"),0);
         this.updateGoldNumTxt.x = (_loc4_.width - this.updateGoldNumTxt.width) / 2;
         this.updateGoldNumTxt.y = (_loc4_.height - this.updateGoldNumTxt.height) / 2;
         _loc4_.addChild(this.updateGoldNumTxt);
         this.addChild(_loc4_);
         var _loc12_:Label = new Label(Globalization.getString("HappyBigWheelModule.3"),TextFormatLib.format_0xFFED89_12px_s);
         _loc12_.x = 860;
         _loc12_.y = 132;
         _loc12_ = new Label(Globalization.getString("HappyBigWheelModule.4"),TextFormatLib.format_0xFFED89_12px_s);
         _loc12_.x = 860;
         _loc12_.y = 345;
         this.tabBtn1 = new TabButton("",UIManager.getMultiUISkin("g_wheelBtn_1"));
         this.tabBtn1.x = 113;
         this.tabBtn1.y = 368;
         this.tabBtn1.addEventListener(MouseEvent.CLICK,this.onTabBtn);
         this.addChild(this.tabBtn1);
         this.tabBtn1.isCheck = true;
         this.tabBtn1.mouseEnabled = false;
         this.tabBtn2 = new TabButton("",UIManager.getMultiUISkin("p_wheelBtn_1"));
         this.tabBtn2.x = 113;
         this.tabBtn2.y = 258;
         this.tabBtn2.addEventListener(MouseEvent.CLICK,this.onTabBtn);
         this.addChild(this.tabBtn2);
         this.updateBtn = new ImgButton(UIManager.getMultiUISkin("updateBtn_1"));
         this.updateBtn.x = 645 + 50;
         this.updateBtn.y = 545;
         this.addChild(this.updateBtn);
         this.updateBtn.addEventListener(MouseEvent.CLICK,this.onUpdateBtn);
         this.updateFreshEffect = AssetManager.getMc("refreshEffectBtn");
         this.updateFreshEffect.mouseChildren = false;
         this.updateFreshEffect.mouseEnabled = false;
         this.updateFreshEffect.x = 769;
         this.updateFreshEffect.y = 582;
         this.addChild(this.updateFreshEffect);
         this.btnEffect = AssetManager.getMc("BtnEffect_1");
         this.btnEffect.mouseEnabled = false;
         this.btnEffect.mouseChildren = false;
         this.btnEffect.x = this.tabBtn1.x + 70.5;
         this.btnEffect.y = this.tabBtn1.y + 23;
         this.addChildAt(this.btnEffect,this.numChildren - 1);
         this.timer = new CountTimer();
         this.timer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this.timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onTimerCompleteHandler);
         this.pointer.rotation = -15;
         this.btn_awardList = new ImgButton(UIManager.getMultiUISkin("showListBtn"));
         this.btn_awardList.x = 790 + 50;
         this.btn_awardList.y = 365;
         this.btn_awardList.addEventListener(MouseEvent.CLICK,this.onAwardHandler);
         this.btn_hideList = new ImgButton(UIManager.getMultiUISkin("hideListBtn"));
         this.btn_hideList.x = 790 + 50;
         this.btn_hideList.y = 365;
         this.btn_hideList.visible = false;
         this.btn_hideList.addEventListener(MouseEvent.CLICK,this.onAwardHandler);
         this.addChild(this.btn_awardList);
         this.addChild(this.btn_hideList);
      }
      
      protected function onHelpWindow(param1:MouseEvent) : void
      {
         PopUpCenter.removePopUp(HelpWindows.NAME);
         var _loc2_:HelpWindows = new HelpWindows();
         PopUpCenter.addPopUp(NewGetItemWindow.NAME,_loc2_,true,true);
      }
      
      protected function onRefreshBellyHandler(param1:MouseEvent) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc2_ - this.lastTime > 5000)
         {
            this.lastTime = TimeManager.getInstance().getTime();
            AppFacade.instance.sendNotification(NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST + "new");
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("HappyBigWheelModule.37"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
         }
      }
      
      protected function onAwardHandler(param1:MouseEvent) : void
      {
         this._isShowList = !this._isShowList;
         this.btn_awardList.visible = !this._isShowList;
         this.btn_hideList.visible = this._isShowList;
         if(this._isShowList)
         {
            this.listMask.graphics.clear();
            this.listMask.graphics.beginFill(0);
            this.listMask.graphics.drawRect(0,0,205,205);
            this.listMask.graphics.endFill();
         }
         else
         {
            this.listMask.graphics.clear();
            this.listMask.graphics.beginFill(0);
            this.listMask.graphics.drawRect(0,0,205,28);
            this.listMask.graphics.endFill();
         }
      }
      
      protected function onShowListHandler(param1:MouseEvent) : void
      {
         var _loc2_:Array = [this._high_dropArr,this._low_dropArr,this._bellyNum];
         PopUpCenter.addPopUp(DropItemWindows.NAME,new DropItemWindows(),true,true,_loc2_);
      }
      
      private function btnOnClick(param1:MouseEvent) : void
      {
         var userBagNum:int;
         var temBagNum:int;
         var gold:int;
         var clickCheckHandler:Function;
         var okfun:Function;
         var win:ConfirmSwitchShowWindow = null;
         var _batch:NewBatchWheelWindows = null;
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
            PopUpCenter.removePopUp(NewBatchWheelWindows.NAME);
            _batch = new NewBatchWheelWindows(this.freeTurnNum,this.goldNum,gold,this.currentIndex);
            PopUpCenter.addPopUp(NewBatchWheelWindows.NAME,_batch,true,true);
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
               if(int(arr[t]) != 1)
               {
                  str = XmlManager.HappyBigWheelReward.children().(@id == int(arr[t])).attribute("itemid");
                  a = str.split("|");
                  if(int(a[0]) == this.youxiuArr[h])
                  {
                     this.selectBgArr[t].visible = true;
                  }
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
            if(int(arr[i]) == 1)
            {
               (this.itemArr[i] as Slot).visible = false;
               this._bellySlot.visible = true;
            }
            else
            {
               str = XmlManager.HappyBigWheelReward.children().(@id == int(arr[i])).attribute("itemid");
               a = str.split("|");
               slotTemplete = new SlotTemplete();
               slotTemplete.tempID = a[0];
               slotTemplete.num = a[1];
               this.itemArr[i].setItem(slotTemplete,false,false,false,false);
               (this.itemArr[i] as Slot).visible = true;
               this._bellySlot.visible = false;
               (this.itemArr[i] as Slot)._itemNum_txt.rotationZ = 0;
            }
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
            this.pointer.rotation = NewHappyBigWheelMediator.rotation1;
            this.btnEffect.x = this.tabBtn1.x + 70.5;
            this.btnEffect.y = this.tabBtn1.y + 23;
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
            this.pointer.rotation = NewHappyBigWheelMediator.rotation2;
            this.btnEffect.x = this.tabBtn2.x + 70.5;
            this.btnEffect.y = this.tabBtn2.y + 23;
            this.btn1.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.22"),rollGold2));
            this.updateBtn.setToolTip(StringUtil.substitute(Globalization.getString("HappyBigWheelModule.20"),refreshGold2));
         }
         this.addelItemEffecf(false);
         this.setFreeNum();
      }
      
      public function returnInFo(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         this.tabBtn1.isCheck = true;
         this.tabBtn1.mouseEnabled = false;
         this.tabBtn2.isCheck = false;
         this.tabBtn2.mouseEnabled = true;
         this.btnEffect.x = this.tabBtn1.x + 70.5;
         this.btnEffect.y = this.tabBtn1.y + 23;
         this.rewardList1 = param1.rewardList1;
         this.rewardList2 = param1.rewardList2;
         this.freeUpdateNum = param1.free_refreash_times;
         this.goldNum = param1.gold_roll_num;
         this.updateGoldNum = param1.gold_refreash_num;
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.32"),this.freeTurnNum);
         this.freeWheelItem(this.rewardList1);
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.33"),this.goldNum);
         this.freeUpdateTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.6"),this.freeUpdateNum);
         this.updateGoldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.15"),this.updateGoldNum);
         NewHappyBigWheelMediator.rotation1 = -15;
         NewHappyBigWheelMediator.rotation2 = -15;
         var _loc4_:Array = [15,45,75,105,135,165,-165,-135,-105,-75,-45,-15];
         _loc2_ = 0;
         while(_loc2_ < this.rewardList1.length)
         {
            if(this.rewardList1[_loc2_] == param1.index1)
            {
               _loc5_ = 0;
               while(_loc5_ < _loc4_.length)
               {
                  if(_loc2_ == _loc5_)
                  {
                     NewHappyBigWheelMediator.rotation1 = _loc4_[_loc5_];
                     break;
                  }
                  _loc5_++;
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
               _loc6_ = 0;
               while(_loc6_ < _loc4_.length)
               {
                  if(_loc2_ == _loc6_)
                  {
                     NewHappyBigWheelMediator.rotation2 = _loc4_[_loc6_];
                     break;
                  }
                  _loc6_++;
               }
               break;
            }
            _loc2_++;
         }
         if(this.currentIndex == 1)
         {
            this.pointer.rotation = NewHappyBigWheelMediator.rotation1;
         }
         else
         {
            this.pointer.rotation = NewHappyBigWheelMediator.rotation2;
         }
         this.setFreeData(param1);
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
            NewHappyBigWheelMediator.rotation1 = -15;
            this.pointer.rotation = NewHappyBigWheelMediator.rotation1;
         }
         else
         {
            this.rewardList2 = obj.rewardList;
            NewHappyBigWheelMediator.rotation2 = -15;
            this.pointer.rotation = NewHappyBigWheelMediator.rotation2;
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
         var itemComp:NewGetItemWindow = null;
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
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.32"),this.freeTurnNum);
         this.goldNumTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.33"),this.goldNum);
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
            NewHappyBigWheelMediator.rotation1 = rotation;
         }
         else
         {
            NewHappyBigWheelMediator.rotation2 = rotation;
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
               PopUpCenter.removePopUp(NewGetItemWindow.NAME);
               var _loc1_:NewGetItemWindow = new NewGetItemWindow(obj.itemList);
               PopUpCenter.addPopUp(NewGetItemWindow.NAME,_loc1_,true,true);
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
            PopUpCenter.removePopUp(NewGetItemWindow.NAME);
            itemComp = new NewGetItemWindow(obj.itemList);
            PopUpCenter.addPopUp(NewGetItemWindow.NAME,itemComp,true,true);
         }
         this.setFreeData(obj.info);
         AppFacade.instance.sendNotification(NoticeConst.CS_NEWHAPPYWHEEL_GETAWARDLIST + "new");
      }
      
      private function setFreeData(param1:Object) : void
      {
         this._free_roll_times = param1.free_roll_times;
         this._spirit_opened = param1.spirit_opened;
         this._high_roll_times = param1.high_roll_times;
         this._low_roll_times = param1.low_roll_times;
         this.setFreeNum();
      }
      
      private function setFreeNum() : void
      {
         this.freeTurnNum = this._free_roll_times + this._spirit_opened;
         if(this.currentIndex == 1)
         {
            this.freeTurnNum += this._high_roll_times;
         }
         else
         {
            this.freeTurnNum += this._low_roll_times;
         }
         this.freeTurnTxt.htmlText = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.32"),this.freeTurnNum);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.currentIndex = 1;
         this._proxy.getInfo();
         this._proxy.getAwardList();
         this.btnEffect.x = this.tabBtn1.x + 70.5;
         this.btnEffect.y = this.tabBtn1.y + 23;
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
            this.box1.lineMaxChildrenNumber = 5;
            this.box1.rowSpace = 20;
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
         this._high_dropArr = isSameArr;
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
            this.sc1 = new ScrollPane(320,170);
            this.sc1.x = 20;
            this.sc1.y = 35;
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
            this.box2.lineMaxChildrenNumber = 5;
            this.box2.rowSpace = 20;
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
         this._low_dropArr = isSameArr;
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
            this.sc2 = new ScrollPane(320,170);
            this.sc2.x = 20;
            this.sc2.y = 35;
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
            this.getTimerText();
         }
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         this.getTimerText();
      }
      
      private function getTimerText() : void
      {
         var _loc1_:int = this.timer.nextTime / 3600 >> 0;
         var _loc2_:int = _loc1_ / 24 >> 0;
         var _loc3_:Number = this.timer.nextTime % (3600 * 24);
         this.timerTxt.text = StringUtil.substitute(Globalization.getString("HappyBigWheelModule.34"),_loc2_,"  " + CountTimer.formatTime(_loc3_,this.timer.showType));
      }
      
      private function onTimerCompleteHandler(param1:Event) : void
      {
         if(this.getHappyBigWheelActivityType())
         {
            this._proxy.getInfo();
            this._proxy.getAwardList();
            this.updateRewardList();
         }
      }
      
      private function getHappyBigWheelActivityType() : Boolean
      {
         var _loc3_:XML = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = XmlManager.HappyBigWheel.children();
         var _loc4_:* = int(_loc2_.length() - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc6_ = int(_loc3_.@id);
            _loc7_ = _loc3_.@showtime;
            _loc8_ = _loc3_.@starttime;
            _loc9_ = _loc3_.@endtime;
            _loc10_ = Number(ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN)));
            _loc11_ = Number(ModelUtilities.timeStringToNumber(_loc7_));
            if(_loc10_ <= _loc11_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc12_ = Number(ModelUtilities.timeStringToNumber(_loc8_));
               _loc13_ = Number(ModelUtilities.timeStringToNumber(_loc9_));
               _loc14_ = Number(TimeManager.getInstance().getTime());
               if(_loc14_ > _loc12_ && _loc14_ < _loc13_)
               {
                  _loc15_ = int(_loc3_.attribute("activityType"));
                  if(_loc15_ == 1)
                  {
                     _loc1_ = true;
                  }
                  break;
               }
            }
            _loc4_--;
         }
         return _loc1_;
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
               this.updateEffect.visible = false;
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
                  this.effect.x = param3 + 15 + 50;
                  this.effect.y = param4 + 30;
                  break;
               case 1:
                  this.effect.x = param3 + 50;
                  this.effect.y = param4 + 35;
                  break;
               case 2:
                  this.effect.x = param3 - 15 + 50;
                  this.effect.y = param4 + 28;
                  break;
               case 3:
                  this.effect.x = param3 - 30 + 50;
                  this.effect.y = param4 + 15;
                  break;
               case 4:
                  this.effect.x = param3 - 35 + 50;
                  this.effect.y = param4;
                  break;
               case 5:
                  this.effect.x = param3 - 27 + 50;
                  this.effect.y = param4 - 20;
                  break;
               case 6:
                  this.effect.x = param3 - 15 + 50;
                  this.effect.y = param4 - 30;
                  break;
               case 7:
                  this.effect.x = param3 - 1 + 50;
                  this.effect.y = param4 - 33;
                  break;
               case 8:
                  this.effect.x = param3 + 15 + 50;
                  this.effect.y = param4 - 28;
                  break;
               case 9:
                  this.effect.x = param3 + 30 + 50;
                  this.effect.y = param4 - 17;
                  this.effect.x = param3 + 30 + 50;
                  this.effect.y = param4 - 15;
                  break;
               case 10:
                  this.effect.x = param3 + 35 + 50;
                  this.effect.y = param4 + 3;
                  break;
               case 11:
                  this.effect.x = param3 + 29 + 50;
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
         var _loc1_:NewGetItemWindow = null;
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
            PopUpCenter.removePopUp(NewGetItemWindow.NAME);
            _loc1_ = new NewGetItemWindow(this._itemList);
            PopUpCenter.addPopUp(NewGetItemWindow.NAME,_loc1_,true,true);
            this.isOver = false;
         }
         this.addelItemEffecf(false);
         this.addelUpdateEffect(false);
         this.timer.stop();
         this.updateEffect;
         super.close();
      }
      
      public function getAwardList(param1:Object) : void
      {
         var _loc3_:Array = null;
         var _loc2_:int = int(param1.belly) / 10000;
         this._bellyNum = _loc2_;
         this.goldSpt.setMoney(param1.belly);
         if(this._bellySlot)
         {
            this._bellySlot.setTips(_loc2_);
         }
         if(param1.rewardList != null)
         {
            _loc3_ = param1.rewardList.turntable as Array;
            this.initList(_loc3_);
         }
      }
      
      private function initList(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:UISprite = null;
         var _loc4_:Label = null;
         var _loc5_:String = null;
         if(this.listSpt)
         {
            while(this.listSpt.numChildren)
            {
               this.listSpt.removeChildAt(0);
            }
         }
         if(param1 != null)
         {
            _loc2_ = 0;
            while(_loc2_ < param1.length)
            {
               _loc3_ = new UISprite();
               _loc4_ = new Label(param1[_loc2_].uname);
               _loc3_.addChild(_loc4_);
               _loc5_ = String(int(int(param1[_loc2_].bellyNum) / 10000)) + Globalization.getString("rank.1");
               _loc4_ = new Label(_loc5_,TextFormatLib.format_0xFFF000_14px);
               _loc3_.addChild(_loc4_);
               _loc4_.x = 110;
               this.listSpt.addChild(_loc3_);
               _loc3_.y = _loc3_.height * _loc2_;
               _loc2_++;
            }
            this.listSpt.x = (205 - this.listSpt.width) / 2;
            this.scroll.nowUpdateUI();
            this.scroll.updateMaxHeight(140);
         }
      }
      
      public function refreshGold(param1:Object) : void
      {
      }
      
      override public function get height() : Number
      {
         return 758;
      }
   }
}

