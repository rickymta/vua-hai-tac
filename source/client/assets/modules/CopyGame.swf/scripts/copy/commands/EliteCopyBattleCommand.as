package copy.commands
{
   import copy.proxy.EliteCopyInfoProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EliteCopyBattleCommand extends SimpleCommand
   {
      
      public function EliteCopyBattleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:EliteCopyInfoProxy = facade.retrieveProxy(EliteCopyInfoProxy.NAME) as EliteCopyInfoProxy;
         _loc2_.attackArmy(int(param1.getBody()));
      }
   }
}

