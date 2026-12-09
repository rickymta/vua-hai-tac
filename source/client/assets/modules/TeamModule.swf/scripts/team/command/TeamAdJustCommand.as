package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.TeamProxy;
   
   public class TeamAdJustCommand extends SimpleCommand
   {
      
      public function TeamAdJustCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:TeamProxy = _loc2_.proxy as TeamProxy;
         _loc3_.RegCbAndSendMsgTeamAdJustCommand(_loc2_.originalIndex,_loc2_.targetIndex);
      }
   }
}

