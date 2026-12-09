package talks.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import talks.proxy.TalksModuleProxy;
   
   public class OpenFreeModeCommand extends SimpleCommand
   {
      
      public function OpenFreeModeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         _loc2_.RegCbAndSendMsgOpenFreeModeCommand();
      }
   }
}

