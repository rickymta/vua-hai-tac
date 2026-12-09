package strengthen.mvc.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class TransferCommand extends SimpleCommand
   {
      
      public function TransferCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         _loc3_.tranferEquip(_loc2_.srcID,_loc2_.targetID,_loc2_.useOre);
      }
   }
}

