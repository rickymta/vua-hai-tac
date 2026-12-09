package game.modules.store.commands
{
   import game.modules.store.proxys.StoreProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BuyCommand extends SimpleCommand
   {
      
      public function BuyCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Array = param1.getBody() as Array;
         var _loc3_:StoreProxy = facade.retrieveProxy(StoreProxy.NAME) as StoreProxy;
         _loc3_.buyItem(_loc2_[0],_loc2_[1],_loc2_[2]);
      }
   }
}

