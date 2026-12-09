package challenge.mvc.command
{
   import challenge.mvc.proxy.ChallengeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ChallengeBattleCommand extends SimpleCommand
   {
      
      public function ChallengeBattleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:ChallengeProxy = facade.retrieveProxy(ChallengeProxy.NAME) as ChallengeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CHALLENGE_LEAVE:
               _loc2_.leaveChallenge();
               break;
            case NoticeConst.CS_CHALLENGE_ENTER:
               _loc2_.enterChallenge();
               break;
            case NoticeConst.CS_CHALLENGE_GETFIGHTINFO:
               _loc2_.getFightInfo();
               break;
            case NoticeConst.CS_CHALLENGE_CLEARCD:
               _loc2_.clearCD();
               break;
            case NoticeConst.CS_CHALLENGE_SIGNUP:
               _loc3_ = param1.getBody();
               _loc2_.signUp(_loc3_.index,_loc3_.groupID);
               break;
            case NoticeConst.CS_CHALLENGE_CHALLENGE:
               _loc3_ = param1.getBody();
               _loc2_.challenge(_loc3_.index,_loc3_.groupID);
               break;
            case NoticeConst.CS_CHALLENGE_CHEER:
               _loc2_.cheer(int(param1.getBody()));
               break;
            case NoticeConst.CS_CHALLENGE_GETUSEROLYMPICINFO:
               _loc2_.getUserOlympicInfo();
         }
      }
   }
}

