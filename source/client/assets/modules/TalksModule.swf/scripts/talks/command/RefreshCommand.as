package talks.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import talks.proxy.TalksModuleProxy;
   
   public class RefreshCommand extends SimpleCommand
   {
      
      public function RefreshCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         var _loc3_:TalksModuleProxy = facade.retrieveProxy(TalksModuleProxy.NAME) as TalksModuleProxy;
         _loc3_.refreshSingleTalk(_loc2_);
      }
   }
}

