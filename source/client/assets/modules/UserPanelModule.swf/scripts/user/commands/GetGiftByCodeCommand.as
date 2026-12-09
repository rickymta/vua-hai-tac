package user.commands
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.UserNetProxy;
   
   public class GetGiftByCodeCommand extends SimpleCommand
   {
      
      public function GetGiftByCodeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UserNetProxy = facade.retrieveProxy(UserNetProxy.NAME) as UserNetProxy;
         _loc2_.getGiftByCode(String(param1.getBody()));
      }
   }
}

