package game.data.state
{
   import game.data.BindableData;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class StrengthenState extends BindableData
   {
      
      private var _reinforce_time:Number = 0;
      
      private var _397530371reinforce_freeze:int;
      
      public function StrengthenState()
      {
         super();
      }
      
      [Bindable(event="propertyChange")]
      public function get reinforce_time() : int
      {
         return this._reinforce_time;
      }
      
      private function set _660629447reinforce_time(param1:int) : void
      {
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1 * 1000);
         this._reinforce_time = _loc2_.time / 1000;
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_FORGE_GETREINFORCECD;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["reinforce_time","reinforce_freeze"]);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [2];
      }
      
      public function checkTimeOver() : void
      {
         var _loc1_:int = this.reinforce_time - TimeManager.getInstance().getTime() / 1000;
         if(_loc1_ <= 0 && Boolean(this.reinforce_freeze))
         {
            this.reinforce_freeze = 0;
         }
      }
      
      public function set reinforce_time(param1:int) : void
      {
         var _loc2_:Object = this.reinforce_time;
         if(_loc2_ !== param1)
         {
            this._660629447reinforce_time = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reinforce_time",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get reinforce_freeze() : int
      {
         return this._397530371reinforce_freeze;
      }
      
      public function set reinforce_freeze(param1:int) : void
      {
         var _loc2_:Object = this._397530371reinforce_freeze;
         if(_loc2_ !== param1)
         {
            this._397530371reinforce_freeze = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reinforce_freeze",_loc2_,param1));
            }
         }
      }
   }
}

