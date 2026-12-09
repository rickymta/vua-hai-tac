package game.modules.otherUser
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OtherUserInfoCommand extends SimpleCommand
   {
      
      public function OtherUserInfoCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:OtherUserInfoProxy = facade.retrieveProxy(OtherUserInfoProxy.NAME) as OtherUserInfoProxy;
         _loc2_.getOtherUserInfo(int(param1.getBody()));
      }
   }
}

