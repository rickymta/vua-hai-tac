package consumptiontotalmodule.mvc.controller
{
   import consumptiontotalmodule.mvc.model.ServiceProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class VOGetInfoCommand extends SimpleCommand implements ICommand
   {
      
      public function VOGetInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         this._serviceProxy.getInfo();
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
   }
}

