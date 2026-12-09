package game.modules.createRole
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SelectRoleCommand extends SimpleCommand
   {
      
      public function SelectRoleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         CreateRoleProxy(facade.retrieveProxy(CreateRoleProxy.NAME)).getUser();
      }
   }
}

