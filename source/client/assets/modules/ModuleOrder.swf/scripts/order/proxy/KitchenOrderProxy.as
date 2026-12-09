package order.proxy
{
   import game.data.MainData;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.KitchenRoom;
   import game.rooms.framework.templates.Template_KitchenRoom;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class KitchenOrderProxy extends Proxy
   {
      
      public static const NAME:String = "OrderProxy";
      
      private var _orderData:Array = [];
      
      public function KitchenOrderProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get userDegree() : int
      {
         return data.lv;
      }
      
      public function get surOrderTimes() : int
      {
         var _loc1_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         var _loc2_:Template_KitchenRoom = Template_KitchenRoom(_loc1_.templete);
         var _loc3_:int = int(_loc2_.giveOrderNum);
         return _loc3_ - data.order_times + data.order_accumulate;
      }
      
      public function get orderedTimes() : int
      {
         var _loc1_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         var _loc2_:Template_KitchenRoom = Template_KitchenRoom(_loc1_.templete);
         return int(_loc2_.receiveOrderNum);
      }
      
      public function get surOrderedTimes() : int
      {
         var _loc1_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         var _loc2_:Template_KitchenRoom = Template_KitchenRoom(_loc1_.templete);
         var _loc3_:int = int(_loc2_.receiveOrderNum);
         return _loc3_ - data.be_order_times;
      }
      
      public function get userOrderData() : Array
      {
         this._orderData[0] = this.userDegree;
         this._orderData[1] = this.surOrderTimes;
         this._orderData[2] = this.surOrderedTimes;
         this._orderData[3] = this.orderedTimes;
         return this._orderData;
      }
   }
}

