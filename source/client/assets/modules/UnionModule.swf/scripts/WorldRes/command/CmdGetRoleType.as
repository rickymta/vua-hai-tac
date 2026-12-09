package WorldRes.command
{
   import WorldRes.proxy.WorldResProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CmdGetRoleType extends SimpleCommand
   {
      
      public function CmdGetRoleType()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:WorldResProxy = facade.retrieveProxy(WorldResProxy.NAME) as WorldResProxy;
         _loc2_.RegCbAndSendMsgCmdGetRoleType();
      }
   }
}

