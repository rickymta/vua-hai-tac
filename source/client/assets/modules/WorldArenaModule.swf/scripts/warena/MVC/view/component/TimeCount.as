package warena.MVC.view.component
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import warena.ArenaBaseControler;
   
   public class TimeCount extends ArenaBaseControler
   {
      
      private var timer:Timer;
      
      private var secondCallBack:Function;
      
      private var completeCallBack:Function;
      
      private var _totalTime:uint;
      
      private var _totalSeconds:uint;
      
      private var delaySecond:uint = 5;
      
      private var currentDealyTime:uint = 0;
      
      private var second:uint = 1000;
      
      private var _timeString:String;
      
      private const SECOND_TIME:uint = 1000;
      
      public function TimeCount()
      {
         super();
      }
      
      public function start(param1:uint, param2:Function, param3:Function, param4:uint = 0) : void
      {
         if(param1 > 0)
         {
            this._totalTime = param1;
            this.secondCallBack = param2;
            this._totalSeconds = Math.ceil(this._totalTime / this.SECOND_TIME);
            this.completeCallBack = param3;
            this.delaySecond = param4;
            this.second = Math.ceil((this.delaySecond * this.SECOND_TIME + this._totalTime) / this._totalSeconds);
            this.addTimer();
         }
         else
         {
            this.completeCallBack();
         }
      }
      
      public function stop() : void
      {
         this.removeTime();
      }
      
      public function dispose() : void
      {
         this.removeTime();
         this.completeCallBack = null;
         this.secondCallBack = null;
      }
      
      private function addTimer() : void
      {
         this.removeTime();
         this.timer = new Timer(this.second,this._totalSeconds);
         this.timer.addEventListener(TimerEvent.TIMER,this.onSecond);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimeComplete);
         this.timer.start();
      }
      
      private function removeTime() : void
      {
         if(this.timer)
         {
            this.timer.stop();
            this.timer.removeEventListener(TimerEvent.TIMER,this.onSecond);
            this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onTimeComplete);
            this.timer = null;
         }
      }
      
      private function onSecond(param1:TimerEvent) : void
      {
         if(this.secondCallBack != null)
         {
            this.secondCallBack();
         }
      }
      
      private function onTimeComplete(param1:TimerEvent) : void
      {
         if(this.completeCallBack != null)
         {
            this.completeCallBack();
         }
      }
      
      public function get totalTime() : uint
      {
         var _loc1_:uint = uint(this.timer.currentCount);
         return this._totalTime;
      }
      
      public function get minTimeString() : String
      {
         var _loc1_:uint = this._totalSeconds - this.timer.currentCount;
         var _loc2_:uint = Math.floor(_loc1_ / (60 * 60));
         var _loc3_:uint = Math.floor((_loc1_ - _loc2_ * 60 * 60) / 60);
         var _loc4_:uint = _loc1_ - _loc3_ * 60 - _loc2_ * 60 * 60;
         var _loc5_:String = _loc2_ < 10 ? "0" + _loc2_.toString() : _loc2_.toString();
         var _loc6_:String = _loc3_ < 10 ? "0" + _loc3_.toString() : _loc3_.toString();
         var _loc7_:String = _loc4_ < 10 ? "0" + _loc4_.toString() : _loc4_.toString();
         this._timeString = _loc6_ + ":" + _loc7_;
         return this._timeString;
      }
      
      public function get hourTimeString() : String
      {
         var _loc1_:uint = this._totalSeconds - this.timer.currentCount;
         var _loc2_:uint = Math.floor(_loc1_ / (60 * 60));
         var _loc3_:uint = Math.floor((_loc1_ - _loc2_ * 60 * 60) / 60);
         var _loc4_:uint = _loc1_ - _loc3_ * 60 - _loc2_ * 60 * 60;
         var _loc5_:String = _loc2_ < 10 ? "0" + _loc2_.toString() : _loc2_.toString();
         var _loc6_:String = _loc3_ < 10 ? "0" + _loc3_.toString() : _loc3_.toString();
         var _loc7_:String = _loc4_ < 10 ? "0" + _loc4_.toString() : _loc4_.toString();
         this._timeString = _loc5_ + ":" + _loc6_ + ":" + _loc7_;
         return this._timeString;
      }
   }
}

