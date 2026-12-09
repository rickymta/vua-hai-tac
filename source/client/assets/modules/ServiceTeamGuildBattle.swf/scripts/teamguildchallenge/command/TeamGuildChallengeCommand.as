package teamguildchallenge.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import teamguildchallenge.proxy.TeamGuildChallengeProxy;
   
   public class TeamGuildChallengeCommand extends SimpleCommand
   {
      
      public function TeamGuildChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamGuildChallengeProxy = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         _loc2_ = facade.retrieveProxy(TeamGuildChallengeProxy.NAME) as TeamGuildChallengeProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_CHEER:
               _loc2_.cheer(_loc3_.leaderId,_loc3_.server_id,_loc3_.key,_loc3_.index);
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_LEAVE:
               _loc2_.leaveChallenge();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_ENTER:
               _loc2_.enterChallenge();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT:
               _loc2_.getGuildFightResults();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETHISTORYCHEERINFO:
               _loc2_.getMyCheersInfo();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETREPLAYS:
               _loc2_.getReplay(_loc3_);
               break;
            case NoticeConst.CS_TEAM_GUILDWAR_CHANGE_ORDER:
               _loc2_.changeOrder(_loc3_ as Array);
               break;
            case NoticeConst.CS_TEAM_GUILDWAR_UPDATE:
               _loc2_.update();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_CLEARCD:
               _loc2_.sendClearCd();
               break;
            case NoticeConst.CS_TEAM_GUILDSERVICEWAR_GETRECORD:
               _loc4_ = _loc2_.getRecordByID(_loc3_.replay,_loc3_.type);
               if(_loc3_.type == 1)
               {
                  if(_loc4_)
                  {
                     sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD,_loc4_);
                  }
                  else
                  {
                     _loc2_.getRecord(_loc3_.replay,_loc3_.type);
                  }
               }
               else if(_loc4_)
               {
                  sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD);
               }
               else
               {
                  _loc2_.getRecord(_loc3_.replay,_loc3_.type);
               }
         }
      }
   }
}

