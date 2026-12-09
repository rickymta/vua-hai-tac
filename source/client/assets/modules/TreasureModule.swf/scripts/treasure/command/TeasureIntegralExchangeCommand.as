package treasure.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.IntegralExchangeProxy;
   
   public class TeasureIntegralExchangeCommand extends SimpleCommand
   {
      
      public function TeasureIntegralExchangeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:IntegralExchangeProxy = facade.retrieveProxy(IntegralExchangeProxy.NAME) as IntegralExchangeProxy;
         _loc2_.exchangeIntegral(param1.getBody());
      }
   }
}

