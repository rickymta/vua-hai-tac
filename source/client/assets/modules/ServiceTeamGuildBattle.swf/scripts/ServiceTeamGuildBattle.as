package
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import mmo.ui.control.UISprite;
   import teamguildchallenge.command.TeamGuildChallengeCommand;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class ServiceTeamGuildBattle extends UISprite implements IModule
   {
      
      public function ServiceTeamGuildBattle()
      {
         super();
      }
      
      public function ServiceGuildBattle() : *
      {
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(TeamGuildChallengeCommand,NoticeConst.CS_TEAM_GUILDSERVICEWAR_CHEER,NoticeConst.CS_TEAM_GUILDSERVICEWAR_LEAVE,NoticeConst.CS_TEAM_GUILDSERVICEWAR_ENTER,NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT,NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETHISTORYCHEERINFO,NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS,NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETRECORD,NoticeConst.CS_TEAM_GUILDWAR_CHANGE_ORDER,NoticeConst.CS_TEAM_GUILDWAR_UPDATE,NoticeConst.CS_TEAM_GUILDSERVICEWAR_CLEARCD);
         AppFacade.instance.registerProxy(new TeamGuildChallengeProxy());
      }
   }
}

