package cardLucky.view.ui
{
   import cardLucky.manager.CardLuckyManager;
   import flash.display.Sprite;
   import flash.events.Event;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.StringToDate;
   import util.time.TimeManager;
   
   public class CardTimeMc extends Sprite
   {
      
      private var _actiTimeLabel:Label;
      
      private var _prizeOpenBefore:Sprite;
      
      private var _prizeOpenValue:Label;
      
      private var _betEndValue:Label;
      
      private var _openCountValue:Label;
      
      private var _openCountTimer:CountTimer;
      
      private var _prizeOpenAfter:Sprite;
      
      private var _nextOpenCountValue:Label;
      
      private var _endStateLabel:Label;
      
      private var _curState:String;
      
      public function CardTimeMc()
      {
         super();
         var _loc1_:Label = new Label(Globalization.getString("LuckyLottery.15"),TextFormatLib.format_0xffb932_12px);
         _loc1_.x = 8;
         _loc1_.y = 6;
         this.addChild(_loc1_);
         var _loc2_:Label = new Label("",TextFormatLib.format_0xFFED89_12px);
         _loc2_.x = 75;
         _loc2_.y = 6;
         _loc2_.width = 308;
         _loc2_.wordWrap = true;
         _loc2_.htmlText = Globalization.getString("cardLucky.37");
         this.addChild(_loc2_);
         var _loc3_:XML = ActivityManager.getCurCardLuckyXML();
         var _loc4_:String = StringUtil.substitute(Globalization.getString("cardLucky.38"),StringToDate.parseTimeString(_loc3_.@startTime,true),StringToDate.parseTimeString(_loc3_.@endTime,true));
         this._actiTimeLabel = new Label(_loc4_,TextFormatLib.format_0x00FF00_12px);
         this._actiTimeLabel.y = 80;
         this._actiTimeLabel.width = 390;
         this._actiTimeLabel.autoSize = "center";
         this.addChild(this._actiTimeLabel);
         this._prizeOpenBefore = new Sprite();
         this._prizeOpenBefore.x = 8;
         this._prizeOpenBefore.y = 98;
         this.addChild(this._prizeOpenBefore);
         this._prizeOpenAfter = new Sprite();
         this._prizeOpenAfter.x = 8;
         this._prizeOpenAfter.y = 92;
         this.addChild(this._prizeOpenAfter);
         var _loc5_:Label = new Label(Globalization.getString("cardLucky.3"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._prizeOpenBefore.addChild(_loc5_);
         this._prizeOpenValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._prizeOpenValue.x = 88;
         this._prizeOpenBefore.addChild(this._prizeOpenValue);
         var _loc6_:Label = new Label(Globalization.getString("cardLucky.4"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         _loc6_.y = 18;
         this._prizeOpenBefore.addChild(_loc6_);
         this._betEndValue = new Label("",TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._betEndValue.x = 88;
         this._betEndValue.y = 18;
         this._prizeOpenBefore.addChild(this._betEndValue);
         var _loc7_:Label = new Label(Globalization.getString("cardLucky.5"),TextFormatLib.format_verdana_0xff0000_12px);
         _loc7_.x = 236;
         _loc7_.y = 32;
         this._prizeOpenBefore.addChild(_loc7_);
         this._openCountValue = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
         this._openCountValue.x = 314;
         this._openCountValue.y = 32;
         this._prizeOpenBefore.addChild(this._openCountValue);
         var _loc8_:Label = new Label(Globalization.getString("cardLucky.11"),TextFormatLib.format_verdana_0xff0000_12px);
         _loc8_.x = 75;
         _loc8_.y = 18;
         this._prizeOpenAfter.addChild(_loc8_);
         this._nextOpenCountValue = new Label("",TextFormatLib.format_verdana_0xff0000_12px);
         this._nextOpenCountValue.x = 170;
         this._nextOpenCountValue.y = 18;
         this._prizeOpenAfter.addChild(this._nextOpenCountValue);
         this._endStateLabel = new Label(Globalization.getString("cardLucky.13"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._endStateLabel.y = 112;
         this._endStateLabel.width = 390;
         this._endStateLabel.autoSize = "center";
         this._openCountTimer = new CountTimer();
         this._openCountTimer.addEventListener(CountTimer.EVENT_TIMER,this.onCountTimerHandler);
         this._openCountTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onCountTimerComplete);
      }
      
      private function onCountTimerComplete(param1:Event) : void
      {
         if(this._curState == CardLuckyManager.BETTING_STATE)
         {
            this.setPrizeOpenAfter();
            AppFacade.instance.sendNotification(NoticeConst.CS_WIN_CARDS_CARDLUCKY);
         }
         else if(this._curState == CardLuckyManager.OPEN_PRIZE_STATE)
         {
            this.setPrizeOpenBefore();
            this.dispatchEvent(new Event(CardLuckyManager.NEXT_OPEN));
         }
      }
      
      private function onCountTimerHandler(param1:Event) : void
      {
         if(this._curState == CardLuckyManager.BETTING_STATE)
         {
            this._openCountValue.text = this._openCountTimer.nextTimeFormat;
         }
         else if(this._curState == CardLuckyManager.OPEN_PRIZE_STATE)
         {
            this._nextOpenCountValue.text = this._openCountTimer.nextTimeFormat;
         }
      }
      
      private function setPrizeOpenBefore() : void
      {
         this.resetTimeArea();
         var _loc1_:int = CardLuckyManager.getCurPeriods();
         if(_loc1_ == -1)
         {
            this.addChild(this._endStateLabel);
            return;
         }
         this.addChild(this._prizeOpenBefore);
         var _loc2_:XML = ActivityManager.getCurCardLuckyXML();
         var _loc3_:Array = String(_loc2_.@betTime).split(",");
         var _loc4_:String = _loc3_[_loc1_];
         var _loc5_:Array = _loc4_.split("|");
         this._prizeOpenValue.text = StringToDate.parseTimeString(_loc5_[1],true);
         var _loc6_:Number = Number(StringToDate.parseTimeStrToDate(_loc5_[1]).time);
         var _loc7_:Number = _loc6_ - int(_loc2_.@betEndTime) * 60 * 1000;
         this._betEndValue.text = StringToDate.parseDateString(_loc7_,"english");
         var _loc8_:Number = _loc6_ - TimeManager.getInstance().getTime();
         _loc8_ = _loc8_ + 3000;
         this._openCountTimer.start(Math.ceil(_loc8_ / 1000));
         this._curState = CardLuckyManager.BETTING_STATE;
      }
      
      private function setPrizeOpenAfter() : void
      {
         this.resetTimeArea();
         var _loc1_:int = CardLuckyManager.getCurPeriods();
         if(_loc1_ == -1)
         {
            this.addChild(this._endStateLabel);
            return;
         }
         this.addChild(this._prizeOpenAfter);
         var _loc2_:XML = ActivityManager.getCurCardLuckyXML();
         var _loc3_:Array = String(_loc2_.@betTime).split(",");
         var _loc4_:String = _loc3_[_loc1_];
         var _loc5_:Array = _loc4_.split("|");
         var _loc6_:Number = Number(StringToDate.parseTimeStrToDate(_loc5_[0]).time);
         var _loc7_:Number = Number(TimeManager.getInstance().getTime());
         var _loc8_:Number = _loc6_ - _loc7_;
         _loc8_ = _loc8_ + 3000;
         this._openCountTimer.start(Math.ceil(_loc8_ / 1000));
         this._curState = CardLuckyManager.OPEN_PRIZE_STATE;
      }
      
      private function resetTimeArea() : void
      {
         this._prizeOpenBefore.parent && this._prizeOpenBefore.parent.removeChild(this._prizeOpenBefore);
         this._prizeOpenAfter.parent && this._prizeOpenAfter.parent.removeChild(this._prizeOpenAfter);
         this._endStateLabel.parent && this._endStateLabel.parent.removeChild(this._endStateLabel);
      }
      
      public function updatePrizeAreaTime() : void
      {
         this.resetTimeArea();
         var _loc1_:String = CardLuckyManager.getCurState();
         if(_loc1_ == CardLuckyManager.OPEN_PRIZE_STATE)
         {
            this.setPrizeOpenAfter();
         }
         else if(_loc1_ == CardLuckyManager.OVER_STATE)
         {
            this.addChild(this._endStateLabel);
         }
         else
         {
            this.setPrizeOpenBefore();
         }
      }
      
      public function clearTimer() : void
      {
         this._openCountTimer.stop();
         this._openCountTimer = null;
      }
   }
}

