package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamStartCommand extends SimpleCommand
   {
      
      public function TeamStartCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamProxy = facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         var _loc3_:Boolean = param1.getBody() != null && Boolean(param1.getBody().mopup);
         var _loc4_:int = param1.getBody() != null ? int(param1.getBody().roomId) : 0;
         _loc2_.RegCbAndSendMsgTeamStartCommand(_loc3_,_loc4_);
      }
   }
}

