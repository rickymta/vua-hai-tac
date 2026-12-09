package team.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import team.proxy.ActivityTeamChooserProxy;
   
   public class LCGetActivityGroupArmyDefeatNum extends SimpleCommand
   {
      
      public function LCGetActivityGroupArmyDefeatNum()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ActivityTeamChooserProxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         var _loc3_:int = param1.getBody() != null && Boolean(param1.getBody().hasOwnProperty("autoJoinTeamId")) ? int(param1.getBody().autoJoinTeamId) : 0;
         _loc2_.RegCbAndSendMsgLCGetGroupArmyDefeatNumActivityCommand(_loc3_);
      }
   }
}

