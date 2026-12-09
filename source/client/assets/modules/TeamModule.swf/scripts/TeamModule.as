package
{
   import botTeam.commands.SaveSettingCommand;
   import botTeam.commands.SaveSettingOverCommand;
   import botTeam.commands.SelectRobotCommand;
   import botTeam.commands.SetSettingCommand;
   import botTeam.commands.TeamBotGetFriendsCommand;
   import botTeam.commands.TeamBotGetVassalsCommand;
   import botTeam.proxy.TeamBotFriendProxy;
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import team.command.EnterRoomCommand;
   import team.command.LCGetActivityGroupArmyDefeatNum;
   import team.command.LCGetEnemiesDefeatNumCommand;
   import team.command.TeamAdJustCommand;
   import team.command.TeamCreateCommand;
   import team.command.TeamCreateRobotCommand;
   import team.command.TeamDismissCommand;
   import team.command.TeamEnterCommand;
   import team.command.TeamJoinCommand;
   import team.command.TeamKickoutCommand;
   import team.command.TeamLeaveCommand;
   import team.command.TeamQuitCommand;
   import team.command.TeamSetAutoSizeCommand;
   import team.command.TeamStartByGoldCommand;
   import team.command.TeamStartCommand;
   import team.proxy.ActivityTeamChooserProxy;
   import team.proxy.NormalTeamChooserProxy;
   import team.proxy.TeamProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class TeamModule extends Sprite implements IModule
   {
      
      public function TeamModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new ActivityTeamChooserProxy());
         AppFacade.instance.registerProxy(new NormalTeamChooserProxy());
         AppFacade.instance.registerProxy(new TeamProxy());
         AppFacade.instance.registerCommand(NoticeConst.ENTER_TEAM_ROOM,EnterRoomCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_GETACTIVITYGROUPARMYDEFEATNUM,LCGetActivityGroupArmyDefeatNum);
         AppFacade.instance.registerCommand(NoticeConst.CS_LCGET_ENEMIES_DEFEATNUM,LCGetEnemiesDefeatNumCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_ENTER_ROOM,TeamEnterCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_CREATE,TeamCreateCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_CREATE_ROBOT,TeamCreateRobotCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_JOIN,TeamJoinCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_DISMISS,TeamDismissCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_LEAVE,TeamLeaveCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_QUIT,TeamQuitCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_KICKOUT,TeamKickoutCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_ADJUST,TeamAdJustCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_SETAUTOSTART,TeamSetAutoSizeCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_START,TeamStartCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_START_BY_GOLD,TeamStartByGoldCommand);
         AppFacade.instance.registerProxy(new TeamBotFriendProxy());
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_ROBOT_GET_FRIENDS,TeamBotGetFriendsCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_TEAM_ROBOT_GET_VASSALS,TeamBotGetVassalsCommand);
         AppFacade.instance.registerCommand(NoticeConst.SELECT_ROBOT,SelectRobotCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_SAVE_SETTING,SaveSettingCommand);
         AppFacade.instance.registerCommand(NoticeConst.CS_SET_SETTING,SetSettingCommand);
         AppFacade.instance.registerCommand(NoticeConst.SC_SAVE_SETTING,SaveSettingOverCommand);
      }
      
      public function dispose() : void
      {
      }
   }
}

