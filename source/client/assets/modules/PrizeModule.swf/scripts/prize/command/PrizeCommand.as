package prize.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import prize.proxy.PrizeProxy;
   
   public class PrizeCommand extends SimpleCommand
   {
      
      public function PrizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PrizeProxy = facade.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         _loc2_.handleCMD(param1.getName(),param1.getBody());
      }
   }
}

