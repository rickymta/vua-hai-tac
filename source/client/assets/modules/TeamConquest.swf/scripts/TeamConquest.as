package
{
   import flash.display.Sprite;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import teamconquest.commands.TeamConquestCommand;
   import teamconquest.proxy.TeamConquestProxy;
   
   [SWF(width="500",height="375",backgroundColor="#ffffff",frameRate="24")]
   public class TeamConquest extends Sprite implements IModule
   {
      
      public function TeamConquest()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerProxy(new TeamConquestProxy());
         AppFacade.instance.registerMultiCommand(TeamConquestCommand,NoticeConst.CS_TEAM_CONQUEST_INIT,NoticeConst.CS_TEAM_CONQUEST_GET_RANK,NoticeConst.CS_TEAM_CONQUEST_MATCHING,NoticeConst.CS_TEAM_CONQUEST_ADD_VIEW_COUNT,NoticeConst.CS_TEAM_CONQUEST_ADD_MATCH_COUNT,NoticeConst.CS_TEAM_CONQUEST_PK,NoticeConst.CS_BLOOD_WAR_SERVER_RANK,NoticeConst.CS_TEAM_CONQUEST_UPDATA_MSG,NoticeConst.CS_TEAM_CONQUEST_UPDATA_FIGHT_INFO,NoticeConst.CS_CROSSTEAM_LOOKWINDOW);
      }
      
      public function dispose() : void
      {
      }
   }
}

