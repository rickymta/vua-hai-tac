package game.modules.bag.commond
{
   import game.modules.bag.proxy.GrideInfoProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GridInfoCommand extends SimpleCommand
   {
      
      public function GridInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         GrideInfoProxy(AppFacade.instance.retrieveProxy(GrideInfoProxy.NAME)).freshGridInfo(param1.getBody());
      }
   }
}

