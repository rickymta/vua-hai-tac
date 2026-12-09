package ordeal.mvc.control
{
   import game.mvc.NoticeConst;
   import ordeal.mvc.proxy.PertnerOrdealShopProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PertnerOrdealShopCommand extends SimpleCommand
   {
      
      public static const NAME:String = "ordeal.mvc.control.PertnerOrdealShopCommand";
      
      public function PertnerOrdealShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PertnerOrdealShopProxy = facade.retrieveProxy(PertnerOrdealShopProxy.NAME) as PertnerOrdealShopProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PERTNERORDEAL_SHOP_INIT:
               _loc2_.initShop();
               break;
            case NoticeConst.CS_PERTNERORDEAL_EXCHANGE_ITEM:
               _loc2_.exchangeItem(_loc3_);
         }
      }
   }
}

