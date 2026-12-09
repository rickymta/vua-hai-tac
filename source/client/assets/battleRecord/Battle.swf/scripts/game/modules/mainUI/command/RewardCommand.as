package game.modules.mainUI.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RewardCommand extends SimpleCommand
   {
      
      public function RewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME) as ReceiveBattlePrizeProxy;
         _loc2_.getRewardGold();
      }
   }
}

