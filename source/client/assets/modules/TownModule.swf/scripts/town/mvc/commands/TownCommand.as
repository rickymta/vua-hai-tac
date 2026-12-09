package town.mvc.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import town.mvc.proxys.TownProxy;
   
   public class TownCommand extends SimpleCommand
   {
      
      public function TownCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc4_:int = 0;
         var _loc5_:String = null;
         var _loc2_:TownProxy = this.facade.retrieveProxy(TownProxy.NAME) as TownProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_USER_ENTERTOWN:
               _loc2_.enterTown(_loc3_);
               break;
            case NoticeConst.CS_TOWN_MOVE:
               _loc2_.move(_loc3_ as Array);
               break;
            case NoticeConst.CS_TOWN_LEAVE:
               _loc2_.leaveTown();
               break;
            case NoticeConst.CS_TOWN_PETMOVE:
               _loc2_.petMove(_loc3_.pid,_loc3_.arr);
               break;
            case NoticeConst.ENTER_TOWN_ANDLEAVE:
               _loc2_.leaveTownForEnter(int(_loc3_));
               break;
            case NoticeConst.CS_GUILD_ENTERCLUB:
               _loc2_.enterClub(_loc3_);
               break;
            case NoticeConst.CS_BOSS_ENTERBOSSCOPY:
               _loc2_.enterBossCopy(_loc3_);
               break;
            case NoticeConst.LEAVE_TOWN_SCENE:
               TownProxy.moveLock = true;
               break;
            case NoticeConst.TOWM_UNLOCKMOVE:
               TownProxy.moveLock = false;
               break;
            case NoticeConst.CS_TOWN_TEAM_BOX_OPEN:
               _loc2_.townTeamBoxOpen(_loc3_);
               break;
            case NoticeConst.CS_TOWN_TEAM_BOTTEL_USE:
               _loc2_.townTeamBottelUse(_loc3_);
               break;
            case NoticeConst.CS_TOWN_TEAM_BOSS_ATTACK:
               _loc2_.townTeamBossAttack(_loc3_);
               break;
            case NoticeConst.CS_USER_ENTER_TOWN_TEAM:
               _loc2_.townTeamEnterRoom({});
               break;
            case NoticeConst.CS_USER_ENTER_TOWN_TEAM_ROOM_FROM_TELEPORT:
               _loc2_.townTeamEnterRoomFromTeleport(param1.getBody().gotoRoomId,param1.getBody().teleportId,param1.getBody().townId);
               break;
            case NoticeConst.RANDOM_BOSS_ATTACK:
               _loc2_.doRandomBossAttack(int(param1.getBody().id));
               break;
            case NoticeConst.RANDOM_BOSS_CLEAR_CD:
               _loc2_.doClearBossCd();
               break;
            case NoticeConst.FLOWERS_BEGIN_BY_TIMES:
               _loc4_ = Boolean(param1.getBody()) && Boolean(param1.getBody().playTimes) ? int(param1.getBody().playTimes) : -1;
               _loc5_ = Boolean(param1.getBody()) && Boolean(param1.getBody().playClassKey) ? String(param1.getBody().playClassKey) : null;
               _loc2_.beginFlowersByTimes(_loc4_,_loc5_);
               break;
            case NoticeConst.CS_ENTER_PIRATE_ARENA_TOWN:
               _loc2_.enterToPirateArena(_loc3_);
               break;
            case NoticeConst.CS_PIRATE_ARENA_PLAYER_ATTACK:
               _loc2_.doPiratePlayerAttack(int(_loc3_.id));
               break;
            case NoticeConst.CS_GUILD_DEFEND_MONSTER_ATTACK:
               _loc2_.attackGuildBoss(int(_loc3_.id));
         }
      }
   }
}

