package copy.commands
{
   import copy.proxy.CopyInfoProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CopyBattleCommand extends SimpleCommand
   {
      
      public function CopyBattleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CopyInfoProxy = facade.retrieveProxy(CopyInfoProxy.NAME) as CopyInfoProxy;
         _loc2_.attackArmy(param1.getBody());
      }
   }
}

