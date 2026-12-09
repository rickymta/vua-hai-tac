package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.controller
{
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.DataProxy;
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.ServiceProxy;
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

