package mmo.utils
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import util.time.TimeManager;
   
   public class CountTimer extends EventDispatcher
   {
      
      public static const EVENT_TIMER:String = "CountTimer_EVENT_TIMER";
      
      public static const EVENT_TIMERCOMPLETE:String = "CountTimer_EVENT_TIMERCOMPLETE";
      
      public static const showType_hour_minutes_seconds:int = 0;
      
      public static const showType_minutes_seconds:int = 1;
      
      public static const showType_seconds:int = 2;
      
      private var timer:Timer;
      
      private var _nextTime:Number;
      
      private var startTime:Number;
      
      public var _interval:int = 1000;
      
      public var showType:int;
      
      public function CountTimer()
      {
         super();
         this.timer = new Timer(this._interval);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerExecute);
      }
      
      public static function formatTime(param1:Number, param2:int) : String
      {
         var _loc6_:String = null;
         var _loc3_:String = (param1 / 3600 >> 0).toString();
         if(_loc3_.length < 2)
         {
            _loc3_ = "0" + _loc3_;
         }
         param1 -= (param1 / 3600 >> 0) * 3600;
         var _loc4_:String = (param1 / 60 >> 0).toString();
         if(_loc4_.length < 2)
         {
            _loc4_ = "0" + _loc4_;
         }
         var _loc5_:String = (param1 % 60 >> 0).toString();
         if(_loc5_.length < 2 && param2 != showType_seconds)
         {
            _loc5_ = "0" + _loc5_;
         }
         switch(param2)
         {
            case showType_hour_minutes_seconds:
               _loc6_ = _loc3_ + ":" + _loc4_ + ":" + _loc5_;
               break;
            case showType_minutes_seconds:
               _loc6_ = _loc4_ + ":" + _loc5_;
               break;
            case showType_seconds:
               _loc6_ = _loc5_;
         }
         return _loc6_;
      }
      
      public function get nextTime() : Number
      {
         return this._nextTime;
      }
      
      public function set nextTime(param1:Number) : void
      {
         this._nextTime = param1;
      }
      
      public function set interval(param1:int) : void
      {
         this.timer.delay = param1;
      }
      
      private function getCurTimer() : Number
      {
         return TimeManager.getInstance().getTime();
      }
      
      private function timerExecute(param1:TimerEvent) : void
      {
         var _loc2_:Number = this.getCurTimer() - this.startTime;
         if(_loc2_ < 1000)
         {
            return;
         }
         this.nextTime -= _loc2_ / 1000 >> 0;
         this.startTime = this.getCurTimer() - _loc2_ % 1000;
         if(this.nextTime <= 0)
         {
            this.nextTime = 0;
         }
         this.dispatchEvent(new Event(EVENT_TIMER));
         if(this.nextTime <= 0)
         {
            this.timer.stop();
            this.dispatchEvent(new Event(EVENT_TIMERCOMPLETE));
         }
      }
      
      public function get nextTimeFormat() : String
      {
         var _loc1_:Number = this.nextTime;
         return CountTimer.formatTime(_loc1_,this.showType);
      }
      
      public function start(param1:Number) : void
      {
         this.startTime = this.getCurTimer();
         this.nextTime = param1;
         this.dispatchEvent(new Event(EVENT_TIMER));
         this.timer.stop();
         this.timer.start();
      }
      
      public function stop() : void
      {
         this.timer.stop();
      }
   }
}

