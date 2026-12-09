package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamSetAutoSizeCommand extends SimpleCommand
   {
      
      public function TeamSetAutoSizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:* = param1.getBody();
         var _loc3_:TeamProxy = _loc2_.proxy as TeamProxy;
         _loc3_.RegCbAndSendMsgTeamSetAutoSizeCommand(_loc2_.isAutoStart);
      }
   }
}

