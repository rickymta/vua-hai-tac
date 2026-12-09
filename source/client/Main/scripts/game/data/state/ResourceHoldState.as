package game.data.state
{
   import flash.utils.Dictionary;
   import game.data.BindableData;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class ResourceHoldState extends BindableData
   {
      
      private var _due_times:Array;
      
      private var ids:Dictionary;
      
      public function ResourceHoldState()
      {
         super();
         BabelTimeSocket.getInstance().regCallback("re.resource.dueTime",this.updateDueTimeHandler);
      }
      
      private function updateDueTimeHandler(param1:SocketDataEvent) : void
      {
         if(param1.data)
         {
            this.updateDueTime(param1.data.page_id,param1.data.port_id,param1.data.resource_id,param1.data.due_time);
         }
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_PORT_SELFRESOURCEINFO;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         var _loc4_:Number = NaN;
         if(param1 == "err")
         {
            return;
         }
         this.due_times = [];
         this.ids = new Dictionary();
         for(_loc2_ in param1)
         {
            _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_].due_time * 1000);
            _loc4_ = int(_loc3_.time / 1000);
            this.due_times.push(_loc4_);
            _loc2_ = param1[_loc2_].page_id + "_" + param1[_loc2_].port_id + "_" + param1[_loc2_].resource_id;
            this.ids[_loc2_] = _loc4_;
         }
      }
      
      public function updateDueTime(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc8_:String = null;
         var _loc9_:Number = NaN;
         var _loc5_:String = param1 + "_" + param2 + "_" + param3;
         var _loc6_:Date = TimeManager.setTimezoneOffset(param4 * 1000);
         this.ids[_loc5_] = int(_loc6_.time / 1000);
         var _loc7_:* = [];
         for(_loc8_ in this.ids)
         {
            _loc9_ = int(this.ids[_loc8_]) * 1000 - TimeManager.getInstance().getTime();
            if(_loc9_ < 0)
            {
               delete this.ids[_loc8_];
            }
            else
            {
               _loc7_.push(this.ids[_loc8_]);
            }
         }
         this.due_times = _loc7_;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat(["due_times"]);
      }
      
      [Bindable(event="propertyChange")]
      public function get due_times() : Array
      {
         return this._due_times;
      }
      
      private function set _332748485due_times(param1:Array) : void
      {
         this._due_times = param1;
         if(param1.length == 0)
         {
            this.ids = new Dictionary();
         }
      }
      
      public function set due_times(param1:Array) : void
      {
         var _loc2_:Object = this.due_times;
         if(_loc2_ !== param1)
         {
            this._332748485due_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"due_times",_loc2_,param1));
            }
         }
      }
   }
}

