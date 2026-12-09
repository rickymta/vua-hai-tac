package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.NormalTeamChooserProxy;
   
   public class LCGetEnemiesDefeatNumCommand extends SimpleCommand
   {
      
      public function LCGetEnemiesDefeatNumCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:NormalTeamChooserProxy = facade.retrieveProxy(NormalTeamChooserProxy.NAME) as NormalTeamChooserProxy;
         var _loc3_:int = param1.getBody() != null && Boolean(param1.getBody().hasOwnProperty("autoJoinTeamId")) ? int(param1.getBody().autoJoinTeamId) : 0;
         _loc2_.RegCbAndSendMsgLCGetEnemiesDefeatNumCommand(_loc3_);
      }
   }
}

