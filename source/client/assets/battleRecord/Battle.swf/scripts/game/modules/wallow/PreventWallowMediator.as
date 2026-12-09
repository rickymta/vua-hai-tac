package game.modules.wallow
{
   import flash.events.Event;
   import flash.events.IOErrorEvent;
   import flash.events.TimerEvent;
   import flash.net.URLLoader;
   import flash.net.URLRequest;
   import flash.net.URLRequestMethod;
   import flash.net.URLVariables;
   import flash.net.navigateToURL;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.KeyboardManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.window.AlertWindow;
   import mmo.ui.event.WindowEvent;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class PreventWallowMediator extends PirateMediator
   {
      
      public static var TIPS_TEXT1:String;
      
      public static var TIPS_TEXT2:String;
      
      public static var TIPS_TEXT3:String;
      
      public static var TIPS_TEXT4:String;
      
      public static var TIPS_TEXT5:String;
      
      public static const NAME:String = "PreventWallowMediator";
      
      private static const TIME_STEP:int = 60 * 60;
      
      private static const ALERM_MINUTES:int = 5 * 60;
      
      private var _isFirstEnter:Boolean = true;
      
      private var _startTime:int;
      
      private var _loginContinueTime:int;
      
      private var _tipsTimeSpace:int;
      
      private var _popTipsTimer:Timer;
      
      private var _tipsText:String;
      
      private var _tipsType:int;
      
      private var _tipsWindow:AlertWindow;
      
      private var _userType:int;
      
      private var _platUrl:String;
      
      private var _abroadWallow:int;
      
      private var _renrenTimer:Timer;
      
      private var _renrenUrlRequest:URLRequest;
      
      private var _renrenUrlLoader:URLLoader;
      
      private var _renrenVariable:URLVariables;
      
      public function PreventWallowMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         TIPS_TEXT1 = Globalization.getString("preventWallow.11");
         TIPS_TEXT2 = Globalization.getString("preventWallow.12");
         TIPS_TEXT3 = Globalization.getString("preventWallow.13");
         TIPS_TEXT4 = Globalization.getString("preventWallow.14");
         TIPS_TEXT5 = Globalization.getString("preventWallow.15");
         this._userType = Environment.loadingParams.Addicted;
         this._platUrl = Environment.loadingParams.platUrl;
         this._abroadWallow = Environment.loadingParams.abroadWallow;
         MainData.getInstance().userData.isAntiAddiction = this._userType;
      }
      
      private function initWallow() : void
      {
         var _loc1_:String = null;
         this._isFirstEnter = false;
         if(this._userType == 1 || this._userType == 2)
         {
            this._loginContinueTime = int(Environment.loadingParams.AddictedTime);
            this._startTime = TimeManager.getInstance().getTime() / 1000;
            if(this._abroadWallow == 0)
            {
               if(this._loginContinueTime < TIME_STEP)
               {
                  this.setTipsInfo(TIME_STEP - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT1,0);
               }
               else if(this._loginContinueTime < 2 * TIME_STEP)
               {
                  this.setTipsInfo(2 * TIME_STEP - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT2,1);
               }
               else if(this._loginContinueTime < 3 * TIME_STEP - PreventWallowMediator.ALERM_MINUTES)
               {
                  this.setTipsInfo(3 * TIME_STEP - PreventWallowMediator.ALERM_MINUTES - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT3,2);
               }
               else
               {
                  if(this._loginContinueTime >= 3 * TIME_STEP)
                  {
                     this.arrivedOffTime();
                     return;
                  }
                  this.setTipsInfo(3 * TIME_STEP - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT4,3);
               }
            }
            else if(this._abroadWallow == 10)
            {
               if(this._loginContinueTime < 3 * TIME_STEP - PreventWallowMediator.ALERM_MINUTES)
               {
                  this.setTipsInfo(3 * TIME_STEP - PreventWallowMediator.ALERM_MINUTES - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT3,2);
               }
               else
               {
                  if(this._loginContinueTime >= 3 * TIME_STEP)
                  {
                     TIPS_TEXT4 = Globalization.getString("preventWallow.16");
                     this.arrivedOffTime();
                     return;
                  }
                  this.setTipsInfo(3 * TIME_STEP - this._loginContinueTime,PreventWallowMediator.TIPS_TEXT4,3);
               }
            }
            this._popTipsTimer = new Timer(this._tipsTimeSpace);
            this._popTipsTimer.addEventListener(TimerEvent.TIMER,this.popTipsHandler);
            this._popTipsTimer.start();
            _loc1_ = Environment.loadingParams.renrenAdult;
            if(_loc1_ != null && _loc1_ != "" && this._loginContinueTime < 3 * TIME_STEP - ALERM_MINUTES)
            {
               this._renrenTimer = new Timer(ALERM_MINUTES * 1000);
               this._renrenTimer.addEventListener(TimerEvent.TIMER,this.renrenHandler);
               this._renrenTimer.start();
               this._renrenUrlLoader = new URLLoader();
               this._renrenUrlLoader.addEventListener(Event.CLOSE,this.closeHandler);
               this._renrenUrlLoader.addEventListener(IOErrorEvent.IO_ERROR,this.ioerrorHandler);
               this._renrenUrlRequest = new URLRequest(_loc1_);
               this._renrenUrlRequest.method = URLRequestMethod.POST;
               this._renrenVariable = new URLVariables();
               this._renrenVariable["qid"] = Environment.loadingParams.qid;
               this._renrenUrlRequest.data = this._renrenVariable;
            }
         }
      }
      
      private function renrenHandler(param1:TimerEvent) : void
      {
         this._renrenUrlLoader.load(this._renrenUrlRequest);
      }
      
      private function ioerrorHandler(param1:IOErrorEvent) : void
      {
      }
      
      private function closeHandler(param1:Event) : void
      {
      }
      
      private function setTipsInfo(param1:int, param2:String, param3:int) : void
      {
         this._tipsTimeSpace = param1 * 1000;
         this._tipsText = param2;
         this._tipsType = param3;
      }
      
      private function popTipsHandler(param1:TimerEvent) : void
      {
         if(this._tipsType < 3)
         {
            switch(this._userType)
            {
               case 1:
                  this.popTipsWin();
                  break;
               case 2:
                  this.popInputWin();
            }
            switch(this._tipsType)
            {
               case 0:
                  this._tipsTimeSpace = TIME_STEP * 1000;
                  this._tipsType = 1;
                  break;
               case 1:
                  this._tipsTimeSpace = (TIME_STEP - PreventWallowMediator.ALERM_MINUTES) * 1000;
                  this._tipsType = 2;
                  break;
               case 2:
                  this._tipsTimeSpace = PreventWallowMediator.ALERM_MINUTES * 1000;
                  this._tipsType = 3;
            }
         }
         else if(this._tipsType == 3)
         {
            this._popTipsTimer.removeEventListener(TimerEvent.TIMER,this.popTipsHandler);
            this._popTipsTimer = null;
            if(this._renrenTimer)
            {
               this._renrenTimer.removeEventListener(TimerEvent.TIMER,this.renrenHandler);
               this._renrenTimer = null;
            }
            this.sendOffLineNotice();
            return;
         }
         this._popTipsTimer.delay = this._tipsTimeSpace;
      }
      
      private function getCurTimeText() : void
      {
         var _loc1_:int = int(TimeManager.getInstance().getTime() / 1000) + 2 - this._startTime + this._loginContinueTime;
         if(_loc1_ < 2 * TIME_STEP)
         {
            this._tipsText = PreventWallowMediator.TIPS_TEXT1;
         }
         else if(_loc1_ < 3 * TIME_STEP - ALERM_MINUTES)
         {
            this._tipsText = PreventWallowMediator.TIPS_TEXT2;
         }
         else if(_loc1_ < 3 * TIME_STEP)
         {
            this._tipsText = PreventWallowMediator.TIPS_TEXT3;
         }
      }
      
      private function popTipsWin() : void
      {
         var closeTipsHandler:Function;
         this.getCurTimeText();
         if(this._tipsWindow != null)
         {
            this._tipsWindow.label.text = this._tipsText;
         }
         else
         {
            closeTipsHandler = function():void
            {
               _tipsWindow = null;
               if(_platUrl != null && _platUrl != "")
               {
                  navigateToURL(new URLRequest(_platUrl),"_blank");
               }
            };
            this._tipsWindow = PopUpCenter.alertWin(this._tipsText,null,closeTipsHandler,true);
         }
      }
      
      private function popInputWin() : void
      {
         if(this._tipsWindow != null)
         {
            this._tipsWindow.close();
            this._tipsWindow = null;
         }
         if(PopUpCenter.containsWin(PreventWallowUI.WALLOW_NAME))
         {
            return;
         }
         var _loc1_:PreventWallowUI = new PreventWallowUI();
         PopUpCenter.addPopUp(PreventWallowUI.WALLOW_NAME,_loc1_,true,true);
      }
      
      private function arrivedOffTime() : void
      {
         KeyboardManager.instance.lockState = true;
         if(this._userType == 1)
         {
            this.offLine();
         }
         if(this._userType == 2)
         {
            this.popInputWin();
            this._tipsType = 4;
         }
      }
      
      private function offLine() : void
      {
         var tipsWin:AlertWindow;
         var offLineHandler:Function = null;
         offLineHandler = function():void
         {
            if(_platUrl != null && _platUrl != "")
            {
               navigateToURL(new URLRequest(_platUrl),"_blank");
            }
            if(BabelTimeSocket.getInstance().connected())
            {
               PopUpCenter.alertWin(PreventWallowMediator.TIPS_TEXT5,null,null,true);
               BabelTimeSocket.getInstance().close();
               Core.stg.mouseChildren = false;
            }
         };
         if(this._tipsWindow != null)
         {
            this._tipsWindow.close();
            this._tipsWindow = null;
         }
         this._tipsText = PreventWallowMediator.TIPS_TEXT4;
         tipsWin = PopUpCenter.alertWin(this._tipsText,null,offLineHandler,true);
         tipsWin.addEventListener(WindowEvent.Window_Close,offLineHandler);
      }
      
      private function sendOffLineNotice() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WALLOW_OFFLINE,this.onOffLineBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WALLOW_OFFLINE,new SocketCallback(NetConst.RE_WALLOW_OFFLINE));
      }
      
      private function onOffLineBack(param1:SocketDataEvent) : void
      {
         this.arrivedOffTime();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.TOWN_IN:
               if(this._isFirstEnter)
               {
                  this.initWallow();
               }
               break;
            case PreventWallowUI.WALLOW_NOTICE:
               if(this._tipsType <= 3)
               {
                  this.popTipsWin();
               }
               else if(this._tipsType == 4)
               {
                  this.offLine();
               }
               break;
            case PreventWallowUI.WALLOW_REGISTER_SUCCESS:
               KeyboardManager.instance.lockState = false;
               this._userType = 0;
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TOWN_IN,PreventWallowUI.WALLOW_NOTICE,PreventWallowUI.WALLOW_REGISTER_SUCCESS];
      }
   }
}

