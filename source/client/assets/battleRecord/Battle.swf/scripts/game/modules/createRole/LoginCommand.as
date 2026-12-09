package game.modules.createRole
{
   import game.Environment;
   import mmo.Config;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class LoginCommand extends SimpleCommand
   {
      
      public function LoginCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(Config.clientDebug)
         {
            CreateRoleProxy(facade.retrieveProxy(CreateRoleProxy.NAME)).login(Config.sessionId);
         }
         else
         {
            CreateRoleProxy(facade.retrieveProxy(CreateRoleProxy.NAME)).login(Environment.loadingParams);
         }
      }
   }
}

