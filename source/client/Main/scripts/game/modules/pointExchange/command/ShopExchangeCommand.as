package game.modules.pointExchange.command
{
   import game.modules.pointExchange.proxy.ShopExchangeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShopExchangeCommand extends SimpleCommand
   {
      
      public function ShopExchangeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ShopExchangeProxy = facade.retrieveProxy(ShopExchangeProxy.NAME) as ShopExchangeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ENTER_EXCHANGE_SHOP:
               _loc2_.enterExchangeShop(param1.getBody() as String);
               break;
            case NoticeConst.CS_SHOP_EXCHANGE:
               _loc2_.shopExchangeHandler(param1.getBody());
         }
      }
   }
}

