package activity.command
{
   import activity.proxy.ActivityStrideBattleProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityStrideBallteCommand extends SimpleCommand
   {
      
      public function ActivityStrideBallteCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ActivityStrideBattleProxy = facade.retrieveProxy(ActivityStrideBattleProxy.NAME) as ActivityStrideBattleProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_SERVICECHALLENGE_APPLY:
               _loc2_.applyStride();
               break;
            case NoticeConst.CS_GET_SERVICECHALLENGE_PRIZE:
               _loc2_.getStridePrize(int(_loc3_));
               break;
            case NoticeConst.CS_GUILDCHALLENGE_APPLY:
               _loc2_.applyGuildStride();
               break;
            case NoticeConst.CS_GUILDCHALLENGE_GETPRIZE:
               _loc2_.getGuildBattlePrize(int(_loc3_));
               break;
            case NoticeConst.CS_TEAM_CHALLENGE_DISMISS:
               _loc2_.dismissTeam();
               break;
            case NoticeConst.CS_BOAT_CHALLENGE_ISAPPLY:
               _loc2_.getBoatApplyInfo();
               break;
            case NoticeConst.CS_BOAT_CHALLENGE_APPLY:
               _loc2_.boatChallengeApply();
               break;
            case NoticeConst.CS_PIRATE_ARENA_ISAPPLY:
               _loc2_.getPirateArenaApplyInfo();
               break;
            case NoticeConst.CS_PIRATE_ARENA_APPLY:
               _loc2_.pirateArenaApply();
               break;
            case NoticeConst.CS_PIRATE_ARENA_UPDATE_INFO:
               _loc2_.pirateArenaUpdateFightInfo();
               break;
            case NoticeConst.CS_TOGET_STRONGWORLD_FIGHT:
               _loc2_.getStrongWorld();
               break;
            case NoticeConst.CS_STRONG_SAVEFORMATION:
               _loc2_.saveStrongFormation();
               break;
            case NoticeConst.CS_TOGET_STRONG_WORLD_RANK:
               _loc2_.getStrongWorldRank();
               break;
            case NoticeConst.CS_STRONG_HAS_SAVED:
               _loc2_.hasSavedStrongWorld();
         }
      }
   }
}

