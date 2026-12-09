package order.view
{
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import order.mediator.OrderMediator;
   import order.view.mc.KitchenOrderUI;
   import util.Globalization;
   
   public class OrdersWindow extends PopUpWindow
   {
      
      private var _kitchenOrderUI:KitchenOrderUI;
      
      public function OrdersWindow()
      {
         super(416,222);
         this.isLive = true;
         this.title = Globalization.chufangdingdan;
         this._kitchenOrderUI = new KitchenOrderUI();
         pane.addChild(this._kitchenOrderUI);
         AppFacade.instance.registerMediator(new OrderMediator(this));
      }
      
      public function setOrder(param1:Array) : void
      {
         this._kitchenOrderUI.setOrderInfo(param1);
      }
   }
}

