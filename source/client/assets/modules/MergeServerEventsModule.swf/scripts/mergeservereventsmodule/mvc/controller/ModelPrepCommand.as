package mergeservereventsmodule.mvc.controller
{
   import mergeservereventsmodule.mvc.model.DataProxy;
   import mergeservereventsmodule.mvc.model.ServiceProxy;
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
         var _loc2_:DataProxy = new DataProxy();
         facade.registerProxy(_loc2_);
         _loc2_.setNeedDataSourceNum(4);
         facade.registerProxy(new ServiceProxy());
      }
   }
}

