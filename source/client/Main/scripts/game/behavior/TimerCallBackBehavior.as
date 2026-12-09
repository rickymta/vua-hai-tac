package game.behavior
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   
   public class TimerCallBackBehavior extends AbstractBehabior
   {
      
      private var timer:Timer;
      
      private var callBack:Function;
      
      private var durtion:uint;
      
      private var target:Object;
      
      public function TimerCallBackBehavior()
      {
         super();
      }
      
      private function addTimer() : void
      {
         this.timer = new Timer(this.durtion,1);
         this.timer.addEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
         this.timer.start();
      }
      
      private function removeTimer() : void
      {
         this.timer.stop();
         this.timer.removeEventListener(TimerEvent.TIMER_COMPLETE,this.onTimerComplete);
      }
      
      private function onTimerComplete(param1:TimerEvent) : void
      {
         param1.stopImmediatePropagation();
         this.removeTimer();
         if(this.callBack != null)
         {
            this.callBack();
            this.callBack = null;
         }
         BehaviorManager.getInstance().removeBehavior(TimerCallBackBehavior,this.target);
         this.removeBehavior();
      }
      
      override public function addBehaviorAt(param1:Object, ... rest) : void
      {
         this.target = param1;
         if(!rest || rest.length != 2 || !(rest[1] is Function))
         {
            throw new Error("::bug id : 2012-8-15 11:28:43");
         }
         super.addBehaviorAt.apply(null,[param1].concat(rest));
         this.durtion = rest[0];
         this.callBack = rest[1];
         this.addTimer();
      }
      
      override public function removeBehavior() : void
      {
         super.removeBehavior();
         this.target = null;
         this.callBack = null;
      }
   }
}

