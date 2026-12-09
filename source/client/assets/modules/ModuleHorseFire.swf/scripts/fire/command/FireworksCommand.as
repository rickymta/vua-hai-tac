package fire.command
{
   import fire.proxy.FireworksProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FireworksCommand extends SimpleCommand
   {
      
      public function FireworksCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:FireworksProxy = facade.retrieveProxy(FireworksProxy.NAME) as FireworksProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_EXCHANGE_FIREWORKS:
               _loc2_.exchangeHandler(_loc3_.id,_loc3_.tempId,_loc3_.num,_loc3_.costGold,_loc3_.point);
               break;
            case NoticeConst.CS_EXCHANGE_FIREWORKS_INFO:
               _loc2_.getExchangeInfo();
         }
      }
   }
}

