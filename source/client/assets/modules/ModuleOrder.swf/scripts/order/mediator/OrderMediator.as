package order.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import order.command.OrderCommand;
   import order.proxy.KitchenOrderProxy;
   import order.view.OrdersWindow;
   import org.puremvc.as3.interfaces.INotification;
   
   public class OrderMediator extends PirateMediator
   {
      
      public static const NAME:String = "OrderMediator";
      
      private var _orderWindow:OrdersWindow;
      
      public function OrderMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._orderWindow = param1 as OrdersWindow;
         this._orderWindow.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:int = int(MainData.getInstance().userData.uid);
         sendNotification(NoticeConst.CS_KITCHEN_ORDER,[_loc1_]);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      private function setOrderWindow() : void
      {
         var _loc1_:KitchenOrderProxy = facade.retrieveProxy(KitchenOrderProxy.NAME) as KitchenOrderProxy;
         this._orderWindow.setOrder(_loc1_.userOrderData);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new KitchenOrderProxy());
         facade.registerCommand(NoticeConst.CS_KITCHEN_ORDER,OrderCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(KitchenOrderProxy.NAME);
         facade.removeCommand(NoticeConst.CS_KITCHEN_ORDER);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_KITCHEN_ORDER:
               this.setOrderWindow();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_KITCHEN_ORDER];
      }
   }
}

