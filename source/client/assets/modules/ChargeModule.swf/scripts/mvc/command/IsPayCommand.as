package mvc.command
{
   import mvc.proxy.PayRewardProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class IsPayCommand extends SimpleCommand
   {
      
      public function IsPayCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PayRewardProxy = facade.retrieveProxy(PayRewardProxy.NAME) as PayRewardProxy;
         _loc2_.isPay();
      }
   }
}

