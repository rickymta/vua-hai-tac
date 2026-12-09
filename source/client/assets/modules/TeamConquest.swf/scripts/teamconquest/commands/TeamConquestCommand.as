package teamconquest.commands
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import teamconquest.proxy.TeamConquestProxy;
   
   public class TeamConquestCommand extends SimpleCommand
   {
      
      public function TeamConquestCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamConquestProxy = AppFacade.instance.retrieveProxy(TeamConquestProxy.NAME) as TeamConquestProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_TEAM_CONQUEST_INIT:
               _loc2_.init();
               break;
            case NoticeConst.CS_TEAM_CONQUEST_GET_RANK:
               _loc2_.rank(int(param1.getBody()));
               break;
            case NoticeConst.CS_TEAM_CONQUEST_MATCHING:
               _loc2_.matching(Boolean(param1.getBody()));
               break;
            case NoticeConst.CS_TEAM_CONQUEST_ADD_VIEW_COUNT:
               _loc2_.addViewCount(int(param1.getBody().count),int(param1.getBody().gold));
               break;
            case NoticeConst.CS_TEAM_CONQUEST_ADD_MATCH_COUNT:
               _loc2_.addMatchingCount(int(param1.getBody().count),int(param1.getBody().gold));
               break;
            case NoticeConst.CS_TEAM_CONQUEST_PK:
               _loc2_.pk();
               break;
            case NoticeConst.CS_BLOOD_WAR_SERVER_RANK:
               _loc2_.rank(int(param1.getBody()));
               break;
            case NoticeConst.CS_TEAM_CONQUEST_UPDATA_FIGHT_INFO:
               _loc2_.updateFightInfo();
               break;
            case NoticeConst.CS_CROSSTEAM_LOOKWINDOW:
               _loc2_.getLookWindow();
         }
      }
   }
}

