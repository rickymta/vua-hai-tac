package valentinesday2014module.mvc.controller
{
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import valentinesday2014module.mvc.model.DataProxy;
   import valentinesday2014module.mvc.model.ServiceProxy;
   
   public class ModelPrepCommand extends SimpleCommand implements ICommand
   {
      
      public function ModelPrepCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         facade.registerProxy(new DataProxy());
         facade.registerProxy(new ServiceProxy());
      }
   }
}

