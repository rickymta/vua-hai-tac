package game.data.kitchen
{
   import game.data.BindableData;
   import game.data.MainData;
   import game.net.NetConst;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.KitchenRoom;
   import game.rooms.framework.templates.Template_KitchenRoom;
   import mx.events.PropertyChangeEvent;
   import util.time.TimeManager;
   
   public class KitchenData extends BindableData
   {
      
      public var uid:int;
      
      private var _519905780cook_cd_time:int;
      
      public var order_cd_time:int;
      
      public var lv:int;
      
      public var exp:int;
      
      public var gold_cook_times:int;
      
      public var gold_cook_date:int;
      
      private var _1851751537cook_times:int;
      
      public var cook_date:int;
      
      private var _517219047be_order_times:int;
      
      private var _1973862165order_times:int;
      
      public var order_date:int;
      
      public var belly:int;
      
      public var va_kitchen_info:Object;
      
      private var _1842442567cook_accumulate:int;
      
      private var _729901325order_accumulate:int;
      
      public var isCrit:Boolean = false;
      
      public function KitchenData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_ENTER_KITCHEN;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Date = null;
         for(_loc2_ in param1)
         {
            if(_loc2_ == "cook_cd_time")
            {
               _loc3_ = TimeManager.setTimezoneOffset(param1[_loc2_] * 1000);
               this[_loc2_] = _loc3_.time / 1000;
            }
            else
            {
               this[_loc2_] = param1[_loc2_];
            }
         }
      }
      
      public function get kitchenLevel() : int
      {
         var _loc1_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         return _loc1_.level;
      }
      
      public function get makeTimesTotal() : int
      {
         var _loc1_:Template_KitchenRoom = Template_KitchenRoom(RoomManager.instance.getRoomTemplate(RoomsLib.KITCHEN_ROOM));
         return _loc1_.produceNumperDay;
      }
      
      public function get maxOrder() : int
      {
         var _loc1_:Template_KitchenRoom = Template_KitchenRoom(RoomManager.instance.getRoomTemplate(RoomsLib.KITCHEN_ROOM));
         return _loc1_.giveOrderNum;
      }
      
      public function get receiveOrderTotal() : int
      {
         var _loc1_:Template_KitchenRoom = Template_KitchenRoom(RoomManager.instance.getRoomTemplate(RoomsLib.KITCHEN_ROOM));
         return _loc1_.receiveOrderNum;
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("cook_cd_time","cook_times","be_order_times","order_times","cook_accumulate","order_accumulate");
      }
      
      public function updateKitchenData(param1:Object) : void
      {
         this.lv = param1.lv;
         this.exp = param1.exp;
         var _loc2_:Date = TimeManager.setTimezoneOffset(param1.cook_cd_time * 1000);
         this.cook_cd_time = _loc2_.time / 1000;
         this.cook_accumulate = param1.cook_accumulate;
         this.cook_times = param1.cook_times;
         this.gold_cook_times = param1.gold_cook_times;
         this.va_kitchen_info.stock = param1.va_kitchen_info.stock;
      }
      
      public function changeCoolTime(param1:Object) : void
      {
         if(param1 != "err")
         {
            this.cook_cd_time = TimeManager.getInstance().getTime() / 1000;
         }
      }
      
      public function get clearCoolTimeNeedGold() : int
      {
         var _loc1_:Template_KitchenRoom = Template_KitchenRoom(RoomManager.instance.getRoomTemplate(RoomsLib.KITCHEN_ROOM));
         var _loc2_:int = _loc1_.timepergold;
         var _loc3_:int = this.cook_cd_time - TimeManager.getInstance().getTime() / 1000;
         return Math.ceil(_loc3_ / _loc2_);
      }
      
      public function get surplusTimes() : int
      {
         return this.makeTimesTotal - this.cook_times + this.cook_accumulate;
      }
      
      public function get surOrderTimes() : int
      {
         return this.maxOrder - this.order_times + this.order_accumulate;
      }
      
      public function get surBeorderTimes() : int
      {
         return this.receiveOrderTotal - this.be_order_times;
      }
      
      override public function getOpenSwitchEnums() : Array
      {
         return [36];
      }
      
      override public function dependsDataList() : Array
      {
         return [];
      }
      
      [Bindable(event="propertyChange")]
      public function get cook_cd_time() : int
      {
         return this._519905780cook_cd_time;
      }
      
      public function set cook_cd_time(param1:int) : void
      {
         var _loc2_:Object = this._519905780cook_cd_time;
         if(_loc2_ !== param1)
         {
            this._519905780cook_cd_time = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cook_cd_time",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cook_times() : int
      {
         return this._1851751537cook_times;
      }
      
      public function set cook_times(param1:int) : void
      {
         var _loc2_:Object = this._1851751537cook_times;
         if(_loc2_ !== param1)
         {
            this._1851751537cook_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cook_times",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get be_order_times() : int
      {
         return this._517219047be_order_times;
      }
      
      public function set be_order_times(param1:int) : void
      {
         var _loc2_:Object = this._517219047be_order_times;
         if(_loc2_ !== param1)
         {
            this._517219047be_order_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"be_order_times",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get order_times() : int
      {
         return this._1973862165order_times;
      }
      
      public function set order_times(param1:int) : void
      {
         var _loc2_:Object = this._1973862165order_times;
         if(_loc2_ !== param1)
         {
            this._1973862165order_times = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"order_times",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get cook_accumulate() : int
      {
         return this._1842442567cook_accumulate;
      }
      
      public function set cook_accumulate(param1:int) : void
      {
         var _loc2_:Object = this._1842442567cook_accumulate;
         if(_loc2_ !== param1)
         {
            this._1842442567cook_accumulate = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"cook_accumulate",_loc2_,param1));
            }
         }
      }
      
      [Bindable(event="propertyChange")]
      public function get order_accumulate() : int
      {
         return this._729901325order_accumulate;
      }
      
      public function set order_accumulate(param1:int) : void
      {
         var _loc2_:Object = this._729901325order_accumulate;
         if(_loc2_ !== param1)
         {
            this._729901325order_accumulate = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"order_accumulate",_loc2_,param1));
            }
         }
      }
   }
}

