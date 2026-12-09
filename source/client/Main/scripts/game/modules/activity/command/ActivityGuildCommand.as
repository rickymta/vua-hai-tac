package game.modules.activity.command
{
   import game.modules.activity.proxy.ActivityGuildProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ActivityGuildCommand extends SimpleCommand
   {
      
      public function ActivityGuildCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ActivityGuildProxy = facade.retrieveProxy(ActivityGuildProxy.NAME) as ActivityGuildProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GUILDCHALLENGE_PLAYERS:
               _loc2_.getMyGuildPlays();
               break;
            case NoticeConst.CS_GUILDCHALLENGE_ALL:
               _loc2_.getMyGuildAllMembers(int(_loc3_));
               break;
            case NoticeConst.CS_GUILDCHALLENGE_FIGHTFORCE:
               _loc2_.getFightForceByUid(int(_loc3_));
               break;
            case NoticeConst.CS_GUILDCHALLENGE_ADJUSTPLAYER:
               _loc2_.savePlayers(_loc3_ as Array);
               break;
            case NoticeConst.CS_GUILDSERVICEWAR_CLEARCD:
               _loc2_.clearCD(int(param1.getBody()));
         }
      }
   }
}

