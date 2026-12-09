package game.data.gift
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.CheckIsToday;
   import game.Environment;
   import game.data.BindableData;
   import game.manager.XmlManager;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class SignData extends BindableData
   {
      
      private var _919810697runing:Boolean = false;
      
      private var _step:int;
      
      private var _sign_time:Number;
      
      private var _549743021canSign:Boolean;
      
      public var timer:Timer;
      
      public var id:int = 1;
      
      public function SignData()
      {
         super();
         this.timer = new Timer(60000);
         this.timer.addEventListener(TimerEvent.TIMER,this.changeTimerHandler);
      }
      
      private function changeTimerHandler(param1:TimerEvent) : void
      {
         if(TimeManager.getNormalDate(XmlManager.signXML.children()[0].@end_time) <= TimeManager.getInstance().getTime())
         {
            this.runing = false;
            this.timer.stop();
         }
         else if(TimeManager.getInstance().getHour() == Environment.DAILY_FRESHTIME)
         {
            if(TimeManager.getInstance().getMinutes() == 0)
            {
               this.canSign = true;
            }
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_SIGNINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         if(param1.ret == "ok")
         {
            this.runing = true;
            this._sign_time = TimeManager.setTimezoneOffset(param1.res.sign_time * 1000).time;
            this._step = param1.res.step;
            this.id = param1.res.id;
            this.canSign = !CheckIsToday.isTodayUse(this.sign_time);
            this.timer.start();
         }
         else
         {
            this.runing = false;
         }
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("canSign","runing");
      }
      
      public function get sign_time() : Number
      {
         return this._sign_time;
      }
      
      public function set sign_time(param1:Number) : void
      {
         this._sign_time = param1;
      }
      
      public function get step() : int
      {
         var _loc1_:Date = new Date(TimeManager.getInstance().getTime() - Environment.DAILY_FRESHTIME * 3600000);
         var _loc2_:Date = new Date(this.sign_time - Environment.DAILY_FRESHTIME * 3600000);
         if(this._step == 7 && this.canSign)
         {
            this._step = 0;
            return this._step;
         }
         if(_loc2_.month == _loc1_.month && _loc2_.fullYear == _loc1_.fullYear)
         {
            if(_loc1_.date - _loc2_.date <= 1)
            {
               return this._step;
            }
         }
         else
         {
            _loc2_.date += 1;
            if(_loc2_.fullYear < _loc1_.fullYear)
            {
               this._step = 0;
               return this._step;
            }
            if(_loc2_.month < _loc1_.month)
            {
               this._step = 0;
               return this._step;
            }
            if(_loc1_.date == _loc2_.date)
            {
               return this._step;
            }
         }
         this._step = 0;
         return this._step;
      }
      
      public function set step(param1:int) : void
      {
         this._step = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function get runing() : Boolean
      {
         return this._919810697runing;
      }
      
      public function set runing(param1:Boolean) : void
      {
         var _loc2_:Object = this._919810697runing;
         if(_loc2_ !== param1)
         {
            this._919810697runing = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"runing",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get canSign() : Boolean
      {
         return this._549743021canSign;
      }
      
      public function set canSign(param1:Boolean) : void
      {
         var _loc2_:Object = this._549743021canSign;
         if(_loc2_ !== param1)
         {
            this._549743021canSign = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"canSign",_loc2_,param1));
            }
         }
      }
   }
}

