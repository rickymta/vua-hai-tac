package botTeam.commands
{
   import botTeam.proxy.TeamBotFriendProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SelectRobotCommand extends SimpleCommand
   {
      
      public function SelectRobotCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:* = param1.getBody();
         var _loc3_:TeamBotFriendProxy = facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
         if(_loc2_.isChecked)
         {
            _loc3_.selectRobot(_loc2_.uid);
         }
         else
         {
            _loc3_.cancelRobot(_loc2_.uid);
         }
      }
   }
}

