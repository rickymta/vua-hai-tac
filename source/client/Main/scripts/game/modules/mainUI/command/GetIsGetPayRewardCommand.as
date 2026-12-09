package game.modules.mainUI.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GetIsGetPayRewardCommand extends SimpleCommand
   {
      
      public function GetIsGetPayRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME) as ReceiveBattlePrizeProxy;
         _loc2_.isGetPayReward();
      }
   }
}

