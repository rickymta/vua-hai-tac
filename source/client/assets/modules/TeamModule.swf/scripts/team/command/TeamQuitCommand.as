package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamQuitCommand extends SimpleCommand
   {
      
      public function TeamQuitCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:* = param1.getBody();
         var _loc3_:TeamProxy = _loc2_.proxy as TeamProxy;
         _loc3_.RegCbAndSendMsgTeamQuitCommand(_loc2_.teamId);
      }
   }
}

