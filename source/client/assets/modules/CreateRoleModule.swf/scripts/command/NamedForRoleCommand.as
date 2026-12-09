package command
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import proxy.CreateUserProxy;
   
   public class NamedForRoleCommand extends SimpleCommand
   {
      
      public function NamedForRoleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CreateUserProxy = facade.retrieveProxy(CreateUserProxy.NAME) as CreateUserProxy;
         _loc2_.getRandomName(int(param1.getBody()));
      }
   }
}

