package game.modules.mainUI.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class HasRewardCommand extends SimpleCommand
   {
      
      public function HasRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME) as ReceiveBattlePrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_REWARD_ISREGRESSPLAYER:
               _loc2_.isRegressPlayer();
               break;
            case NoticeConst.CS_HAS_BATTLEPRIZE:
               _loc2_.hasBattlePrize();
               break;
            case NoticeConst.CS_GROWPLAN_GETINFO:
               _loc2_.getGrowPlanInfo();
         }
      }
   }
}

