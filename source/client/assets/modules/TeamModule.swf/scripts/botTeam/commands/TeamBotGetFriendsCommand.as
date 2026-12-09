package botTeam.commands
{
   import botTeam.proxy.TeamBotFriendProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamBotGetFriendsCommand extends SimpleCommand
   {
      
      public function TeamBotGetFriendsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamBotFriendProxy = facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
         _loc2_.getBestFriends(int(param1.getBody()));
      }
   }
}

