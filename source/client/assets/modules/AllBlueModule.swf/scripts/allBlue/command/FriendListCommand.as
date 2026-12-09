package allBlue.command
{
   import allBlue.proxy.FriendListProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class FriendListCommand extends SimpleCommand
   {
      
      public function FriendListCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         _loc2_.handleNotice(param1.getName(),param1.getBody());
      }
   }
}

