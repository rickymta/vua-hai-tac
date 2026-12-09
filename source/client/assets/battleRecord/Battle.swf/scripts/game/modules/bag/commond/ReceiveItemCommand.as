package game.modules.bag.commond
{
   import game.modules.bag.proxy.ReceiveItemProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ReceiveItemCommand extends SimpleCommand
   {
      
      public function ReceiveItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         ReceiveItemProxy(AppFacade.instance.retrieveProxy(ReceiveItemProxy.NAME)).receiveItem(param1.getBody());
      }
   }
}

