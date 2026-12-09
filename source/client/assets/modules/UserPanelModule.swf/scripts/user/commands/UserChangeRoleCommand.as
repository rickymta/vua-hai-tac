package user.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import user.proxy.UserNetProxy;
   
   public class UserChangeRoleCommand extends SimpleCommand
   {
      
      public function UserChangeRoleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:UserNetProxy = facade.retrieveProxy(UserNetProxy.NAME) as UserNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_USERROLE_CHANGE:
               _loc2_.userChangeRole(param1.getBody());
         }
      }
   }
}

