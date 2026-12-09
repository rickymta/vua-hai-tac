package game.data.strengthen
{
   import game.data.BindableData;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import mx.events.PropertyChangeEvent;
   
   public class StrengthenData extends BindableData
   {
      
      private var _962485943reinforce_probability:int;
      
      public var reinforce_direction:int;
      
      private var _1004112699is_max_probability:int;
      
      public function StrengthenData()
      {
         super();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_GETREINFORCE_PROBABILITY,this.onGetData);
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         param1.is_max_probability && (this.is_max_probability = param1.is_max_probability);
         param1.reinforce_direction && (this.reinforce_direction = param1.reinforce_direction);
         param1.reinforce_probability && (this.reinforce_probability = param1.reinforce_probability);
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_FORGE_GETREINFORCE_PROBABILITY;
      }
      
      private function onGetData(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.parseProtoData(param1.data);
         }
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["reinforce_probability","is_max_probability"]);
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [2];
      }
      
      [Bindable(event="propertyChange")]
      public function get reinforce_probability() : int
      {
         return this._962485943reinforce_probability;
      }
      
      public function set reinforce_probability(param1:int) : void
      {
         var _loc2_:Object = this._962485943reinforce_probability;
         if(_loc2_ !== param1)
         {
            this._962485943reinforce_probability = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"reinforce_probability",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get is_max_probability() : int
      {
         return this._1004112699is_max_probability;
      }
      
      public function set is_max_probability(param1:int) : void
      {
         var _loc2_:Object = this._1004112699is_max_probability;
         if(_loc2_ !== param1)
         {
            this._1004112699is_max_probability = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"is_max_probability",_loc2_,param1));
            }
         }
      }
   }
}

