package underGround.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mmo.utils.CountTimer;
   import underGround.mediator.UndergroundAuctionMediator;
   import util.Globalization;
   import util.ModelUtilities;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class UndergroundAuctionWin extends PopUpWindow
   {
      
      private var tab:TabPane;
      
      private var curId:int;
      
      private var curStartTime:String;
      
      private var curEndTime:String;
      
      private var showAciTime:String;
      
      public var itemShowComp:BidItemShowComp;
      
      public var bidHistoryComp:BidHistoryComp;
      
      public var curBidComp:CurrentBiddingComp;
      
      private var curX:int = 435;
      
      private var curY:int = 100;
      
      private var shalouIcon:UISkin;
      
      private var timeTxtSk:UISkin;
      
      private var timeSkBg:UISkin;
      
      public var dayStartTime:String;
      
      public var dayEndTime:String;
      
      private var timeLb:Label;
      
      private var cTimer:CountTimer;
      
      private var cTimeLb:Label;
      
      private var helpTips:Label;
      
      private var scrollPane:ScrollPane;
      
      private var notOpenSK:UISkin;
      
      private var alReadyEndSK:UISkin;
      
      private var topLab:Label;
      
      private var centerLab:Label;
      
      private var underLab:Label;
      
      private var curtabIndex:int;
      
      public function UndergroundAuctionWin()
      {
         super(1370,780,UIManager.getUISkin("underGroundModuleBg"));
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("underGroundTitle").bitmapData,55);
         titleBmp.x += 140;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("underGroundShop.10"),Globalization.getString("underGroundShop.11"),Globalization.getString("underGroundShop.12")],0,85,20);
         this.tab.Gap = 0;
         this.tab.x = 9 + this.curX;
         this.tab.y = 55 + this.curY + 13;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = 2 + this.curX;
         _loc1_.y = 30 + this.curY + 13;
         this.tab.selectedIndex = 0;
         this.timeSkBg = UIManager.getUISkin("underGroundTimeBg");
         addChild(this.timeSkBg);
         this.timeTxtSk = UIManager.getUISkin("underGroundLeftTime");
         this.timeTxtSk.x = 478 + this.curX + 15;
         this.timeTxtSk.y = 30 + this.curY;
         addChild(this.timeTxtSk);
         this.shalouIcon = UIManager.getUISkin("underGroundTimeIcon");
         this.shalouIcon.x = this.timeTxtSk.x + 125;
         this.shalouIcon.y = this.timeTxtSk.y + 3;
         this.timeSkBg.x = this.timeTxtSk.x + 125 + 16;
         this.timeSkBg.y = this.timeTxtSk.y - 9;
         addChild(this.shalouIcon);
         this.notOpenSK = UIManager.getUISkin("underGroundNotOpen");
         this.notOpenSK.x = this.timeTxtSk.x + 105;
         this.notOpenSK.y = this.timeTxtSk.y;
         addChild(this.notOpenSK);
         this.notOpenSK.visible = false;
         this.alReadyEndSK = UIManager.getUISkin("underGroundAlreadyEnd");
         this.alReadyEndSK.x = this.timeTxtSk.x + 105;
         this.alReadyEndSK.y = this.timeTxtSk.y;
         addChild(this.alReadyEndSK);
         this.alReadyEndSK.visible = false;
         this.cTimeLb = new Label("00:00:00",TextFormatLib.format_0x000000_14px);
         this.cTimeLb.x = this.timeSkBg.x + 24;
         this.cTimeLb.y = this.timeSkBg.y + 24;
         addChild(this.cTimeLb);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         AppFacade.instance.registerMediator(new UndergroundAuctionMediator(this));
         this.curId = UnderGroundBidXmlManager.instance.curIdIndex;
         this.curStartTime = UnderGroundBidXmlManager.instance.getXmlNameStr(this.curId.toString(),"start_time");
         this.curEndTime = UnderGroundBidXmlManager.instance.getXmlNameStr(this.curId.toString(),"end_time");
         this.showAciTime = UnderGroundBidXmlManager.instance.getXmlNameStr(this.curId.toString(),"lasttime");
         var _loc2_:String = UnderGroundBidXmlManager.instance.getXmlNameStr(this.curId.toString(),"opentime");
         var _loc3_:Array = _loc2_.split("|");
         this.dayStartTime = _loc3_[0];
         this.dayEndTime = _loc3_[1];
         UnderGroundBidXmlManager.instance.startAndEndTime(this.curId.toString());
         this.curBidComp = new CurrentBiddingComp();
         this.curBidComp.y = 50 + this.curY + 18;
         this.curBidComp.x = 5 + this.curX;
         addChild(this.curBidComp);
         this.bidHistoryComp = new BidHistoryComp();
         this.bidHistoryComp.y = 50 + this.curY + 18;
         this.bidHistoryComp.x = 5 + this.curX;
         addChild(this.bidHistoryComp);
         this.bidHistoryComp.visible = false;
         this.itemShowComp = new BidItemShowComp();
         this.itemShowComp.y = 50 + this.curY + 18;
         this.itemShowComp.x = 5 + this.curX;
         this.itemShowComp.visible = false;
         addChild(this.itemShowComp);
         var _loc4_:String = UnderGroundBidXmlManager.instance.getXmlNameStr(UnderGroundBidXmlManager.instance.curIdIndex.toString(),"sell_item");
         var _loc5_:Array = _loc4_.split(",");
         this.itemShowComp.setData(_loc5_);
         this.timeLb = new Label("",TextFormatLib.format_0x00FF00_12px);
         this.timeLb.x = this.curBidComp.x + 220;
         this.timeLb.y = 550;
         addChild(this.timeLb);
         var _loc6_:String = StringToDate.parseTimeString(this.curStartTime,true);
         var _loc7_:String = StringToDate.parseTimeString(this.curEndTime,true);
         this.timeLb.text = _loc6_ + "-" + _loc7_;
         this.cTimer = new CountTimer();
         this.cTimer.addEventListener(CountTimer.EVENT_TIMER,this.timeUpdataHandler);
         this.cTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.timeCompleteHandler);
         this.cTimer.stop();
         var _loc8_:Number = Number(StringToDate.praseTimeStrToNum(this.dayEndTime));
         var _loc9_:Number = Number(TimeManager.getInstance().getTime());
         var _loc10_:Number = Number((_loc8_ - _loc9_) / 1000);
         if(_loc10_ > 2)
         {
            this.cTimer.start(_loc10_);
         }
         this.scrollPane = new ScrollPane(720,70);
         this.scrollPane.x = this.curBidComp.x + 10;
         this.scrollPane.y = this.timeLb.y - 74;
         var _loc11_:Sprite = new Sprite();
         this.scrollPane.addToPane(_loc11_);
         var _loc12_:String = XmlManager.worldBoatHelp.desc.attribute("str");
         var _loc13_:TextFormat = new TextFormat("Verdana",12,16777215);
         _loc13_.leading = 3;
         this.helpTips = new Label("",_loc13_);
         this.helpTips.height = 70;
         this.helpTips.width = 720;
         this.helpTips.wordWrap = true;
         this.helpTips.htmlText = decodeURIComponent(_loc12_.replace(/\\n/g,"\n"));
         _loc11_.addChild(this.helpTips);
         if(this.notOpenIconVisible())
         {
            this.timeIconVisible(false);
         }
         else
         {
            this.timeIconVisible(true);
         }
         if(this.actEndTime())
         {
            this.timeIconVisible(false);
            this.notOpenSK.visible = false;
            this.alReadyEndSK.visible = true;
         }
         if(this.isInShowTime())
         {
            this.timeIconVisible(false);
            this.notOpenSK.visible = false;
         }
         this.topLab = new Label(Globalization.getString("underGroundShop.5"),TextFormatLib.format_0xffffff_12px);
         this.topLab.x = this.curBidComp.x + 10 + 130;
         this.topLab.y = this.timeLb.y - 74;
         addChild(this.topLab);
         this.centerLab = new Label(Globalization.getString("underGroundShop.6"),TextFormatLib.format_0xffffff_12px);
         this.centerLab.x = this.curBidComp.x + 10 + 130;
         this.centerLab.y = this.topLab.y + 25;
         addChild(this.centerLab);
         this.underLab = new Label(Globalization.getString("underGroundShop.7"),TextFormatLib.format_0xffffff_12px);
         this.underLab.x = this.centerLab.x;
         this.underLab.y = this.centerLab.y + 25;
         addChild(this.underLab);
      }
      
      private function timeUpdataHandler(param1:Event) : void
      {
         this.cTimeLb.text = this.cTimer.nextTimeFormat;
      }
      
      private function timeCompleteHandler(param1:Event) : void
      {
         this.cTimer.stop();
      }
      
      private function timeIconVisible(param1:Boolean) : void
      {
         this.timeSkBg.visible = param1;
         this.timeTxtSk.visible = param1;
         this.shalouIcon.visible = param1;
         this.cTimeLb.visible = param1;
         this.notOpenSK.visible = !param1;
      }
      
      private function isInShowTime() : Boolean
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc4_:Number = NaN;
         var _loc1_:Boolean = false;
         if(int(this.showAciTime) != 0)
         {
            _loc2_ = Number(ModelUtilities.timeStringToNumber(this.curEndTime));
            _loc3_ = int(this.showAciTime) * 1000 + _loc2_;
            _loc4_ = Number(TimeManager.getInstance().getTime());
            if(_loc4_ > _loc2_ && _loc4_ < _loc3_)
            {
               _loc1_ = true;
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      private function actEndTime() : Boolean
      {
         var _loc1_:Number = Number(StringToDate.praseTimeStrToNum("040000"));
         var _loc2_:Number = Number(StringToDate.praseTimeStrToNum(this.dayEndTime));
         var _loc3_:Boolean = false;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc4_ < _loc1_ || _loc2_ < _loc4_)
         {
            _loc3_ = true;
         }
         return _loc3_;
      }
      
      private function notOpenIconVisible() : Boolean
      {
         var _loc1_:Number = Number(StringToDate.praseTimeStrToNum("040000"));
         var _loc2_:Number = Number(StringToDate.praseTimeStrToNum(this.dayStartTime));
         var _loc3_:Boolean = false;
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         if(_loc1_ < _loc4_ && _loc4_ < _loc2_)
         {
            _loc3_ = true;
         }
         return _loc3_;
      }
      
      public function initHis() : void
      {
         var _loc1_:String = Globalization.getString("underGroundShop.13");
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc1_,
            "textFormat":TextFormatLib.format_0xFF0000_12px,
            "offsetX":100,
            "offsetY":-90
         });
         this.tab.selectedIndex = this.curtabIndex;
         this.changeTabHandler(null);
      }
      
      public function showHisHandler() : void
      {
         this.curtabIndex = 1;
         this.bidHistoryComp.visible = true;
         this.curBidComp.visible = false;
         this.itemShowComp.visible = false;
      }
      
      private function tipsVisible(param1:Boolean) : void
      {
         this.topLab.visible = param1;
         this.centerLab.visible = param1;
         this.underLab.visible = param1;
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         var _loc3_:String = null;
         var _loc4_:Date = null;
         var _loc5_:Boolean = false;
         var _loc2_:Boolean = false;
         if(this.tab.selectedIndex == 0)
         {
            this.curBidComp._btn_page.currentPage = 1;
            this.curBidComp.changePageHandler(null);
            this.curBidComp.visible = true;
            this.itemShowComp.visible = false;
            this.bidHistoryComp.visible = false;
            this.timeLb.visible = true;
            this.tipsVisible(true);
            this.curtabIndex = this.tab.selectedIndex;
         }
         else if(this.tab.selectedIndex == 1)
         {
            this.timeLb.visible = true;
            this.tipsVisible(true);
            _loc2_ = Boolean(StringToDate.judeIsOneDay(this.curStartTime));
            if(_loc2_)
            {
               _loc4_ = new Date(TimeManager.getInstance().getTime());
               _loc5_ = this.checkOpenOrEndTime(this.dayEndTime,_loc4_);
               if(_loc5_)
               {
                  _loc2_ = false;
                  AppFacade.instance.sendNotification(NoticeConst.CS_UNDER_GROUND_HISTORY_BID);
               }
               else
               {
                  _loc3_ = Globalization.getString("underGroundShop.13");
                  this.tab.selectedIndex = this.curtabIndex;
                  this.changeTabHandler(null);
               }
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_UNDER_GROUND_HISTORY_BID);
            }
         }
         else
         {
            this.timeLb.visible = false;
            this.tipsVisible(false);
            _loc2_ = Boolean(StringToDate.judeIsOneDay(this.curEndTime));
            if(_loc2_)
            {
               _loc3_ = Globalization.getString("underGroundShop.14");
               this.tab.selectedIndex = this.curtabIndex;
               this.changeTabHandler(null);
            }
            else
            {
               this.curBidComp.visible = false;
               this.itemShowComp.visible = true;
               this.bidHistoryComp.visible = false;
               this.curtabIndex = this.tab.selectedIndex;
            }
         }
         if(_loc2_)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "offsetX":100,
               "offsetY":-90
            });
         }
      }
      
      private function checkOpenOrEndTime(param1:String, param2:Date) : Boolean
      {
         var _loc3_:Date = null;
         if(param1 == "0")
         {
            return true;
         }
         var _loc4_:String = param1;
         var _loc5_:Date = new Date(TimeManager.getInstance().getTime());
         _loc5_.hours = parseInt(_loc4_.slice(0,2));
         _loc5_.minutes = parseInt(_loc4_.slice(2,4));
         _loc5_.seconds = parseInt(_loc4_.slice(4));
         _loc3_ = _loc5_;
         if(Number(_loc3_.time) < param2.time)
         {
            return true;
         }
         return false;
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
      }
      
      override public function close() : void
      {
         if(this.cTimer)
         {
            this.cTimer.stop();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(UndergroundAuctionMediator.NAME);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.updatePos();
      }
      
      override protected function updatePos() : void
      {
         this.y = 80;
         this.x = -50;
         this.closeBtn.x = 1200 - 48;
         this.closeBtn.y = 98;
         this.lblTile.x = this.bg.width - lblTile.width >> 1;
         this.titleBmp.x = (this.bg.width - this.titleBmp.width) / 2 >> 0;
         titleBmp.x += 140;
      }
      
      override public function get posHeight() : Number
      {
         return 650;
      }
      
      override public function get posWidth() : Number
      {
         return 1450;
      }
   }
}

