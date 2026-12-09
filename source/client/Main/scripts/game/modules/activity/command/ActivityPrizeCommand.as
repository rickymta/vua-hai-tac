package game.modules.activity.command
{
   import game.modules.activity.proxy.ActivityPrizeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityPrizeCommand extends SimpleCommand
   {
      
      public function ActivityPrizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ActivityPrizeProxy = facade.retrieveProxy(ActivityPrizeProxy.NAME) as ActivityPrizeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_WORLD_PRIZE_INFO:
               _loc2_.getWorldTreePrizeInfo();
               break;
            case NoticeConst.CS_TEAM_CHALLENGE_GETPRIZE:
               _loc2_.getTeamChallengePrize(_loc3_ as int);
         }
      }
   }
}

