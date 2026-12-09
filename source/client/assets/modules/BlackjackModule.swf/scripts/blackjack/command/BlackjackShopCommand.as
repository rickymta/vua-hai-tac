package blackjack.command
{
   import blackjack.proxy.BlackjackShopProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BlackjackShopCommand extends SimpleCommand
   {
      
      public function BlackjackShopCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BlackjackShopProxy = facade.retrieveProxy(BlackjackShopProxy.NAME) as BlackjackShopProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_BLACKJACK_SHOP_BUYITEM:
               _loc2_.buyItem(_loc3_);
               break;
            case NoticeConst.CS_BLACKJACK_SHOP_GETINFO:
               _loc2_.getInfo();
         }
      }
   }
}

