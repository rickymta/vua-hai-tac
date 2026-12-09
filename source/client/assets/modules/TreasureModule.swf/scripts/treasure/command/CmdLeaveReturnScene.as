package treasure.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import treasure.proxy.TreasureProxy;
   
   public class CmdLeaveReturnScene extends SimpleCommand
   {
      
      public function CmdLeaveReturnScene()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TreasureProxy = facade.retrieveProxy(TreasureProxy.NAME) as TreasureProxy;
         _loc2_.RegCbAndSendMsgCmdLeaveReturnScene();
      }
   }
}

