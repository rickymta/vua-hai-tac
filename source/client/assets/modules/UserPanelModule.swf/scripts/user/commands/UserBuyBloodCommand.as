package user.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.UserNetProxy;
   
   public class UserBuyBloodCommand extends SimpleCommand
   {
      
      public function UserBuyBloodCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         var _loc3_:UserNetProxy = facade.retrieveProxy(UserNetProxy.NAME) as UserNetProxy;
         _loc3_.buyBlood(_loc2_);
      }
   }
}

