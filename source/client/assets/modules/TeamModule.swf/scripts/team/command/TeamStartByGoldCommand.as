package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamStartByGoldCommand extends SimpleCommand
   {
      
      public function TeamStartByGoldCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamProxy = facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         _loc2_.RegCbAndSendMsgTeamStartCommandByGold();
      }
   }
}

