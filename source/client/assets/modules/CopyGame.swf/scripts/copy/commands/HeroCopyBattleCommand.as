package copy.commands
{
   import copy.proxy.HeroCopyInfoProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HeroCopyBattleCommand extends SimpleCommand
   {
      
      public function HeroCopyBattleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroCopyInfoProxy = facade.retrieveProxy(HeroCopyInfoProxy.NAME) as HeroCopyInfoProxy;
         _loc2_.attackArmy(int(param1.getBody()));
      }
   }
}

