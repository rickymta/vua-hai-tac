package userHookOn.command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import userHookOn.proxy.UserOnHookProxy;
   
   public class userOnHookCommand extends SimpleCommand
   {
      
      public function userOnHookCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UserOnHookProxy = facade.retrieveProxy(UserOnHookProxy.NAME) as UserOnHookProxy;
         _loc2_.handlerCommand(param1.getName(),param1.getBody());
      }
   }
}

