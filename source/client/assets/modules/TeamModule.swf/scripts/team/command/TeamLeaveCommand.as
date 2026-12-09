package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamLeaveCommand extends SimpleCommand
   {
      
      public function TeamLeaveCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamProxy = param1.getBody() as TeamProxy;
         _loc2_.RegCbAndSendMsgTeamLeaveCommand();
      }
   }
}

