package game.modules.shopBuy
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ShopBuyCommand extends SimpleCommand
   {
      
      public function ShopBuyCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ShopBuyProxy = null;
         if(!facade.retrieveProxy(ShopBuyProxy.NAME))
         {
            facade.registerProxy(new ShopBuyProxy());
         }
         _loc2_ = facade.retrieveProxy(ShopBuyProxy.NAME) as ShopBuyProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_BUY_KONGDAOBEI:
               _loc2_.buyKongdaobeiHandler(ShopBuyTypeConfig.BUY_KONG_DAO_BEI,_loc3_.num,_loc3_.site);
         }
      }
   }
}

