package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamCreateCommand extends SimpleCommand
   {
      
      public function TeamCreateCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:TeamProxy = _loc2_.proxy as TeamProxy;
         _loc2_.roomId = _loc3_.roomID;
         _loc3_.RegCbAndSendMsgTeamCreateCommand(param1.getBody());
      }
   }
}

