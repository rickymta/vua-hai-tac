package game.data.state
{
   import flash.events.Event;
   import flash.events.EventDispatcher;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import util.time.TimeManager;
   
   public class RoomBuilding extends EventDispatcher
   {
      
      public var _status:String;
      
      private var _endTime:int;
      
      private var timer:Timer;
      
      public function RoomBuilding(param1:Object)
      {
         super();
         this.timer = new Timer(1000);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimerHandler);
         this._status = param1.state;
         this.endTime = param1.endtime;
      }
      
      public function get endTime() : int
      {
         return this._endTime;
      }
      
      public function set endTime(param1:int) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._endTime = _loc2_.time / 1000;
         var _loc3_:Number = this.endTime * 1000 - TimeManager.getInstance().getTime();
         if(_loc3_ > 0)
         {
            this.timer.reset();
            this.timer.delay = _loc3_;
            this.timer.start();
         }
         else
         {
            this.timer.stop();
         }
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
         if(TimeManager.getInstance().getTime() >= this.endTime * 1000)
         {
            this._status = "F";
            this.timer.stop();
            dispatchEvent(new Event("Build_CDOver"));
         }
      }
      
      public function isFreeze() : Boolean
      {
         if(TimeManager.getInstance().getTime() >= this.endTime * 1000)
         {
            this._status = "F";
         }
         return this._status == "B";
      }
   }
}

