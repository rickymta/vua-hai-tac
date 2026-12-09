package preferenceshop.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import preferenceshop.proxy.PreferenceShopProxy;
   
   public class PreferenceShopCommand extends SimpleCommand
   {
      
      public function PreferenceShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:PreferenceShopProxy = facade.retrieveProxy(PreferenceShopProxy.NAME) as PreferenceShopProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_PREFRENCE_ITEMINFO:
               _loc2_.getPreShopInfo();
               break;
            case NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM:
               _loc3_ = param1.getBody();
               _loc2_.buyItem(_loc3_.type,_loc3_.id,_loc3_.index,_loc3_.itemCost);
         }
      }
   }
}

