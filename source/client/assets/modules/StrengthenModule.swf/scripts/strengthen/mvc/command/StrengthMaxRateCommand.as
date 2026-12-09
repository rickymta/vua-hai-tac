package strengthen.mvc.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class StrengthMaxRateCommand extends SimpleCommand
   {
      
      public function StrengthMaxRateCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         StrengthenProxy(facade.retrieveProxy(StrengthenProxy.NAME)).setMaxRate();
      }
   }
}

