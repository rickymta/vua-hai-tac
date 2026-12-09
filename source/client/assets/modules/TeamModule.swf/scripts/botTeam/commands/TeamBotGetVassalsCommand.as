package botTeam.commands
{
   import botTeam.proxy.TeamBotFriendProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TeamBotGetVassalsCommand extends SimpleCommand
   {
      
      public function TeamBotGetVassalsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamBotFriendProxy = facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
         _loc2_.getVassals();
      }
   }
}

