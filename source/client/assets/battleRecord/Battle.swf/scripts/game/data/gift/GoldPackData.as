package game.data.gift
{
   import game.CheckIsToday;
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class GoldPackData extends BindableData
   {
      
      private var _receive_time:Number;
      
      public var canReceive:Boolean;
      
      private var _3540684step:int;
      
      public function GoldPackData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_GET_GOLDPACKINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:Date = null;
         if(param1.ret == "ok")
         {
            _loc2_ = TimeManager.setTimezoneOffset(Number(param1.res.reward_time) * 1000);
            this._receive_time = _loc2_.time / 1000;
            this.step = param1.res.step;
            this.canReceive = !CheckIsToday.isTodayUse(this._receive_time * 1000) && this.step <= 2;
         }
         else if(param1.ret == "over")
         {
            this.canReceive = false;
         }
      }
      
      public function getGoldCanReceive() : Boolean
      {
         return this.canReceive && Boolean(!CheckIsToday.isTodayUse(this._receive_time * 1000) && this.step <= 2);
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("step");
      }
      
      public function set receive_time(param1:Number) : void
      {
         this._receive_time = param1;
      }
      
      [Bindable(event="propertyChange")]
      public function get step() : int
      {
         return this._3540684step;
      }
      
      public function set step(param1:int) : void
      {
         var _loc2_:Object = this._3540684step;
         if(_loc2_ !== param1)
         {
            this._3540684step = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"step",_loc2_,param1));
            }
         }
      }
   }
}

