package matchPane.command
{
   import matchPane.proxy.MatchMyGainProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class MatchMyGainCommand extends SimpleCommand
   {
      
      public function MatchMyGainCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:MatchMyGainProxy = facade.retrieveProxy(MatchMyGainProxy.NAME) as MatchMyGainProxy;
         _loc2_.accept();
      }
   }
}

