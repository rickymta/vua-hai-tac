package christmas2013module.mvc.controller
{
   import christmas2013module.mvc.model.DataProxy;
   import christmas2013module.mvc.model.ServiceProxy;
   import org.puremvc.as3.interfaces.ICommand;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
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

