package consumptiontotalmodule.mvc.controller
{
   import consumptiontotalmodule.mvc.model.ServiceProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class VOXMLGetCommand extends SimpleCommand implements ICommand
   {
      
      public function VOXMLGetCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._serviceProxy.getConsumptionTotalXML();
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
   }
}

