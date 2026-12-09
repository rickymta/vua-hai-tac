package game.modules.store.commands
{
   import game.modules.store.proxys.StoreProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RepurchaseCommand extends SimpleCommand
   {
      
      public function RepurchaseCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         _loc2_.repurchase(int(param1.getBody()));
      }
   }
}

