package allBlue.command
{
   import allBlue.proxy.MarketProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MarketCommand extends SimpleCommand
   {
      
      public function MarketCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:MarketProxy = facade.retrieveProxy(MarketProxy.NAME) as MarketProxy;
         _loc2_.handleNotice(param1.getName(),param1.getBody());
      }
   }
}

