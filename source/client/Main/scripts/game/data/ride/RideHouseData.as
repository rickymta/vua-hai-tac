package game.data.ride
{
   import game.data.BindableData;
   import game.net.NetConst;
   
   public class RideHouseData extends BindableData
   {
      
      private var _cur_id:int;
      
      private var _show:int;
      
      private var _ridids:Array;
      
      public function RideHouseData()
      {
         super();
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_RIDE_INFO;
      }
      
      public function set cur_ride(param1:int) : void
      {
         this._cur_id = param1;
      }
      
      public function get cur_ride() : int
      {
         return this._cur_id;
      }
      
      public function set is_show(param1:int) : void
      {
         this._show = param1;
      }
      
      public function get is_show() : int
      {
         return this._show;
      }
      
      public function set ridids(param1:Array) : void
      {
         this._ridids = param1;
      }
      
      public function get ridids() : Array
      {
         return this._ridids;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
   }
}

