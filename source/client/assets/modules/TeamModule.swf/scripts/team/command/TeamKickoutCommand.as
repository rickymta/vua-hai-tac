package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamKickoutCommand extends SimpleCommand
   {
      
      public function TeamKickoutCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:* = param1.getBody();
         var _loc3_:TeamProxy = _loc2_.proxy as TeamProxy;
         _loc3_.RegCbAndSendMsgTeamKickoutCommand(_loc2_.uid);
      }
   }
}

