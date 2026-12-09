package user.mediator
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import user.commands.UserChangeRoleCommand;
   import user.view.UserChangeRoleWindow;
   
   public class UserChangeRoleMediator extends PirateMediator
   {
      
      public static const NAME:String = "UserChangeRoleMediator";
      
      public function UserChangeRoleMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_USERROLE_CHANGE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_USERROLE_CHANGE:
               this.getView().close();
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_USERROLE_CHANGE,UserChangeRoleCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_USERROLE_CHANGE);
      }
      
      public function getView() : UserChangeRoleWindow
      {
         return this.viewComponent as UserChangeRoleWindow;
      }
   }
}

