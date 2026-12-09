package game.modules.bag.commond
{
   import game.modules.bag.proxy.BagProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class DestroyItemCommand extends SimpleCommand
   {
      
      public function DestroyItemCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         BagProxy(facade.retrieveProxy(BagProxy.NAME)).destroyItem(param1.getBody());
      }
   }
}

