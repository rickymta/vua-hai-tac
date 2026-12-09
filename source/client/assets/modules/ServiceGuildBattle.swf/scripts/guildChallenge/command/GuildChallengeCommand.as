package guildChallenge.command
{
   import game.mvc.NoticeConst;
   import guildChallenge.proxy.GuildChallengeProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class GuildChallengeCommand extends SimpleCommand
   {
      
      public function GuildChallengeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:GuildChallengeProxy = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         _loc2_ = facade.retrieveProxy(GuildChallengeProxy.NAME) as GuildChallengeProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GUILDSERVICEWAR_CHEER:
               _loc2_.cheer(_loc3_.guildID,_loc3_.server_id);
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_LEAVE:
               _loc2_.leaveChallenge();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_ENTER:
               _loc2_.enterChallenge();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_GETFIGHTRSULT:
               _loc2_.getGuildFightResults();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_GETHISTORYCHEERINFO:
               _loc2_.getMyCheersInfo();
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_GETREPLAYS:
               _loc2_.getReplay(_loc3_);
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_GETRECORD:
               _loc4_ = _loc2_.getRecordByID(_loc3_.replay,_loc3_.type);
               if(_loc3_.type == 1)
               {
                  if(_loc4_)
                  {
                     sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETRECORD,_loc4_);
                  }
                  else
                  {
                     _loc2_.getRecord(_loc3_.replay,_loc3_.type);
                  }
               }
               else if(_loc4_)
               {
                  sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETRECORD);
               }
               else
               {
                  _loc2_.getRecord(_loc3_.replay,_loc3_.type);
               }
         }
      }
   }
}

