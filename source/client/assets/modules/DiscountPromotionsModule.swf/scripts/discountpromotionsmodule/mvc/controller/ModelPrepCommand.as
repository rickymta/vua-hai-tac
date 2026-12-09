package discountpromotionsmodule.mvc.controller
{
   import discountpromotionsmodule.mvc.model.DataProxy;
   import discountpromotionsmodule.mvc.model.ServiceProxy;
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
         if(!facade.retrieveProxy(DataProxy.NAME))
         {
            facade.registerProxy(new DataProxy());
         }
         if(!facade.retrieveProxy(ServiceProxy.NAME))
         {
            facade.registerProxy(new ServiceProxy());
         }
      }
   }
}

