package kitchen.command
{
   import kitchen.proxy.KitchenProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class KitchenCommand extends SimpleCommand
   {
      
      public function KitchenCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:KitchenProxy = facade.retrieveProxy(KitchenProxy.NAME) as KitchenProxy;
         _loc2_.commandHandler(param1.getName(),param1.getBody());
      }
   }
}

