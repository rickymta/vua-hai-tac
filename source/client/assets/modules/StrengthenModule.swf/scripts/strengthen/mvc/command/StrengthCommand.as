package strengthen.mvc.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import strengthen.mvc.proxy.StrengthenProxy;
   
   public class StrengthCommand extends SimpleCommand
   {
      
      public function StrengthCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody().isGold);
         var _loc3_:int = int(param1.getBody().itemID);
         var _loc4_:StrengthenProxy = facade.retrieveProxy(StrengthenProxy.NAME) as StrengthenProxy;
         _loc4_.strengthen(_loc2_,_loc3_);
      }
   }
}

