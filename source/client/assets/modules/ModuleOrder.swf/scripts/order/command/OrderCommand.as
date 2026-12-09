package order.command
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import order.proxy.KitchenOrderProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OrderCommand extends SimpleCommand
   {
      
      private var _proxy:KitchenOrderProxy;
      
      public function OrderCommand()
      {
         super();
         this._proxy = facade.retrieveProxy(KitchenOrderProxy.NAME) as KitchenOrderProxy;
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = param1.getBody() as Array;
         switch(param1.getName())
         {
            case NoticeConst.CS_KITCHEN_ORDER:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_KITCHEN_ORDER,this.onKitchenOrder);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KITCHEN_ORDER,new SocketCallback(NetConst.RE_KITCHEN_ORDER),_loc2_[0]);
         }
      }
      
      private function onKitchenOrder(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KITCHEN_ORDER,this.onKitchenOrder);
         this._proxy.setData(param1.data);
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.belly);
         sendNotification(NoticeConst.SC_KITCHEN_ORDER);
      }
   }
}

