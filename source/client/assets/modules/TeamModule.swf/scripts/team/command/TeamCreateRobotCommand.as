package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamCreateRobotCommand extends SimpleCommand
   {
      
      public function TeamCreateRobotCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamProxy = facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
         _loc2_.createSelf(false,4,true);
      }
   }
}

