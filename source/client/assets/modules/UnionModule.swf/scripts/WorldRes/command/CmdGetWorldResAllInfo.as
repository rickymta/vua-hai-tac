package WorldRes.command
{
   import WorldRes.proxy.WorldResProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdGetWorldResAllInfo extends SimpleCommand
   {
      
      public function CmdGetWorldResAllInfo()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:WorldResProxy = facade.retrieveProxy(WorldResProxy.NAME) as WorldResProxy;
         _loc2_.RegCbAndSendMsgCmdGetWorldResAllInfo();
      }
   }
}

