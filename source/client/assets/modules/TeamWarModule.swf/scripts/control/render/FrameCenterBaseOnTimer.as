package control.render
{
   import flash.events.Event;
   import flash.events.TimerEvent;
   import flash.utils.Dictionary;
   import flash.utils.Timer;
   import mmo.utils.FrameCenter;
   
   public class FrameCenterBaseOnTimer extends FrameCenter
   {
      
      private var timer:Timer;
      
      private var dic:Dictionary;
      
      private var _delay:uint = 2;
      
      private var _speed:uint = 1;
      
      public function FrameCenterBaseOnTimer()
      {
         super();
      }
      
      override public function addFrame(param1:Function) : void
      {
         this.dic[param1] = param1;
      }
      
      override public function hasFrame(param1:Function) : Boolean
      {
         return this.dic[param1];
      }
      
      override public function removeFrame(param1:Function) : void
      {
         delete this.dic[param1];
      }
      
      override public function start() : void
      {
         this.dic = new Dictionary(true);
         this.addTimer();
      }
      
      private function addTimer() : void
      {
         this.removeTimer();
         this.timer = new Timer(uint(this._delay / this._speed));
         this.timer.addEventListener(TimerEvent.TIMER,this.run);
         this.timer.start();
      }
      
      private function removeTimer() : void
      {
         if(this.timer)
         {
            this.timer.stop();
            this.timer.removeEventListener(TimerEvent.TIMER,this.run);
            this.timer = null;
         }
      }
      
      override public function stop() : void
      {
         this.dic = null;
         this.removeTimer();
      }
      
      public function speedUpTo(param1:uint) : void
      {
         if(param1 >= 1 && param1 <= this._delay)
         {
            this._speed = param1;
         }
         else
         {
            this._speed = 30;
         }
         this.addTimer();
      }
      
      override public function run(param1:Event) : void
      {
         var _loc2_:Function = null;
         for each(_loc2_ in this.dic)
         {
            _loc2_.call();
         }
      }
   }
}

