package game.modules.pirateArena.view
{
   import flash.events.Event;
   import flash.filters.GlowFilter;
   import game.modules.pirateArena.PirateArenaManager;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.utils.CountTimer;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class FightingCountDown extends UISprite
   {
      
      private var _txt:Label;
      
      private var _txtValue:Label;
      
      private var _timer:CountTimer;
      
      private var _isOk:Boolean;
      
      public function FightingCountDown()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc1_:GlowFilter = new GlowFilter(16711680,1,5,5,2,2,false,false);
         this._txt = new Label("",TextFormatLib.format_0xFFFF00_23px_s);
         this._txt.x = 10;
         this._txt.y = 5;
         this._txt.textColor = 16776960;
         this._txt.filters = [_loc1_];
         this.addChild(this._txt);
         PirateArenaManager.instance;
         var _loc2_:GlowFilter = new GlowFilter(16711680,1,3,3,2,2,false,false);
         this._txtValue = new Label("00:00:00",TextFormatLib.format_0xFFFF00_35px_s);
         this._txtValue.x = 140;
         this._txtValue.y = -3;
         this._txtValue.filters = [_loc2_];
         this.addChild(this._txtValue);
         this._timer = new CountTimer();
         this._timer.addEventListener(CountTimer.EVENT_TIMER,this.onKCountTimerHandler);
         this._timer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onKTimerCompleteHandler);
      }
      
      public function updateTimer() : void
      {
         this._isOk = false;
         if(PirateArenaManager.instance.returnIsOk())
         {
            if(PirateArenaManager.instance.getEndTime() > 0)
            {
               this._isOk = true;
               this._timer.stop();
               this._timer.start(PirateArenaManager.instance.getEndTime());
            }
            else
            {
               this._txt.text = "";
               this._txtValue.text = "";
            }
         }
         else if(PirateArenaManager.instance.getStartTime() > 0)
         {
            AppFacade.instance.sendNotification(NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,true);
            this._timer.stop();
            this._timer.start(PirateArenaManager.instance.getStartTime());
         }
         else
         {
            this._txt.text = "";
            this._txtValue.text = "";
         }
      }
      
      private function onKCountTimerHandler(param1:Event) : void
      {
         if(this._isOk)
         {
            this._txt.text = Globalization.getString("arenas.29");
         }
         else
         {
            this._txt.text = Globalization.getString("arenas.8");
         }
         this._txtValue.text = this._timer.nextTimeFormat;
      }
      
      private function onKTimerCompleteHandler(param1:Event) : void
      {
         var _loc2_:PirateArenaProxy = null;
         if(this._isOk)
         {
            _loc2_ = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
            _loc2_.activityOver();
         }
         else
         {
            if(PirateArenaManager.isAutoAttack)
            {
               AppFacade.instance.sendNotification(NoticeConst.SC_PIRATE_ARENA_AUTO_ATTACK);
            }
            AppFacade.instance.sendNotification(NoticeConst.UPDATE_PIRATEARENA_POSBTN_STATE,false);
         }
         this.updateTimer();
      }
      
      public function returnIsOverError(param1:int) : void
      {
         var _loc2_:PirateArenaProxy = null;
         param1 *= 1000;
         param1 = (param1 - TimeManager.getInstance().getTime()) / 1000;
         if(param1 < 0)
         {
            _loc2_ = AppFacade.instance.retrieveProxy(PirateArenaProxy.NAME) as PirateArenaProxy;
            _loc2_.activityOver();
         }
         else
         {
            this._isOk = true;
            this._timer.stop();
            this._timer.start(param1);
         }
      }
      
      public function close() : void
      {
         this._timer.stop();
         this._timer = null;
         this._txtValue.filters = [];
      }
   }
}

