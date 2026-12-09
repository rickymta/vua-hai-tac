package game.modules.ship.proxy
{
   import game.data.MainData;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ShipProxy extends Proxy
   {
      
      public static const NAME:String = "ShipProxy";
      
      public function ShipProxy(param1:String = null, param2:Object = null)
      {
         super(NAME);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BEORDER_UPDATE,this.reOrderUpdata);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_USER_SUPPLY_SOURCE,this.resetOrderData);
      }
      
      private function reOrderUpdata(param1:SocketDataEvent) : void
      {
         if(param1.data != "err")
         {
            MainData.getInstance().kitchenData.be_order_times = int(param1.data.beOrderTimes);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.getBelly);
         }
      }
      
      private function resetOrderData(param1:SocketDataEvent) : void
      {
         if(param1.data != "err")
         {
            MainData.getInstance().kitchenData.be_order_times = int(param1.data.be_order_times);
            MainData.getInstance().kitchenData.order_times = int(param1.data.order_times);
         }
      }
   }
}

