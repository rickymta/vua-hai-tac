package game.modules.onhook.proxy
{
   import flash.events.Event;
   import game.Environment;
   import game.data.BindableData;
   import game.data.MainData;
   import game.modules.onhook.mediator.PracticeMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.utils.CountTimer;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class PracticeProxy extends Proxy
   {
      
      public static const NAME:String = "PracticeProxy";
      
      private var _isCompleteTimer:CountTimer;
      
      public function PracticeProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         MainData.getInstance().groupData.addEventListener(BindableData.AVAILABLE,this.onGroupAvailable);
      }
      
      private function onGroupAvailable(param1:Event) : void
      {
         var _loc2_:int = MainData.getInstance().groupData.roleModle.level;
         if(_loc2_ >= Environment.USER_MAX_LEVEL)
         {
            this.stopTimerWhenLevelMax();
         }
      }
      
      private function onTimerComplete(param1:Event) : void
      {
         sendNotification(NoticeConst.PRACTICE_BALL_FULL);
         this._isCompleteTimer.stop();
      }
      
      public function setPracticeTimer() : void
      {
         var _loc1_:int = MainData.getInstance().userData.practice_last_time;
         if(_loc1_ == -1)
         {
            AppFacade.instance.registerMediator(new PracticeMediator());
            return;
         }
         this.createTimer(_loc1_);
      }
      
      public function createTimer(param1:int) : void
      {
         if(param1 >= 0)
         {
            this._isCompleteTimer = new CountTimer();
            this._isCompleteTimer.start(param1);
            this._isCompleteTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.onTimerComplete);
         }
      }
      
      public function changeTimer(param1:int) : void
      {
         if(this._isCompleteTimer)
         {
            this._isCompleteTimer.start(param1);
         }
      }
      
      public function stopTimerWhenLevelMax() : void
      {
         if(this._isCompleteTimer)
         {
            this._isCompleteTimer.stop();
            sendNotification(NoticeConst.PRACTICE_GET_EXP);
         }
      }
   }
}

