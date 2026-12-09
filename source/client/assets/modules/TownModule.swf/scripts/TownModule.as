package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.ModuleManager;
   import modules.activeStatistics.ActiveStatisticsModule;
   import town.mvc.commands.TownCommand;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class TownModule extends Sprite implements IModule
   {
      
      public function TownModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(TownCommand,NoticeConst.CS_USER_ENTERTOWN,NoticeConst.CS_TOWN_MOVE,NoticeConst.CS_TOWN_LEAVE,NoticeConst.CS_TOWN_PETMOVE,NoticeConst.CS_GUILD_ENTERCLUB,NoticeConst.LEAVE_TOWN_SCENE,NoticeConst.TOWM_UNLOCKMOVE,NoticeConst.CS_BOSS_ENTERBOSSCOPY,NoticeConst.CS_TOWN_TEAM_BOX_OPEN,NoticeConst.CS_TOWN_TEAM_BOTTEL_USE,NoticeConst.CS_TOWN_TEAM_BOSS_ATTACK,NoticeConst.CS_USER_ENTER_TOWN_TEAM,NoticeConst.CS_USER_ENTER_TOWN_TEAM_ROOM_FROM_TELEPORT,NoticeConst.RANDOM_BOSS_ATTACK,NoticeConst.RANDOM_BOSS_CLEAR_CD,NoticeConst.FLOWERS_BEGIN_BY_TIMES,NoticeConst.CS_ENTER_PIRATE_ARENA_TOWN,NoticeConst.CS_PIRATE_ARENA_PLAYER_ATTACK,NoticeConst.CS_GUILD_DEFEND_MONSTER_ATTACK);
         ModuleManager.instance.initModuleGroup(new ActiveStatisticsModule());
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeMultiCommand(TownCommand,NoticeConst.CS_USER_ENTERTOWN,NoticeConst.CS_TOWN_MOVE,NoticeConst.CS_TOWN_LEAVE,NoticeConst.CS_TOWN_PETMOVE,NoticeConst.CS_GUILD_ENTERCLUB,NoticeConst.LEAVE_TOWN_SCENE,NoticeConst.TOWM_UNLOCKMOVE,NoticeConst.CS_BOSS_ENTERBOSSCOPY,NoticeConst.CS_TOWN_TEAM_BOX_OPEN,NoticeConst.CS_TOWN_TEAM_BOTTEL_USE,NoticeConst.CS_TOWN_TEAM_BOSS_ATTACK,NoticeConst.CS_USER_ENTER_TOWN_TEAM,NoticeConst.CS_USER_ENTER_TOWN_TEAM_ROOM_FROM_TELEPORT,NoticeConst.CS_ENTER_PIRATE_ARENA_TOWN,NoticeConst.CS_PIRATE_ARENA_PLAYER_ATTACK,NoticeConst.CS_GUILD_DEFEND_MONSTER_ATTACK);
      }
   }
}

