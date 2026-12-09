package redpaper.command
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import redpaper.proxy.PaperFriendProxy;
   
   public class PaperFriendCommand extends SimpleCommand
   {
      
      public static const NAME:String = "PaperFriendCommand";
      
      public function PaperFriendCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(PaperFriendProxy.NAME))
         {
            AppFacade.instance.registerProxy(new PaperFriendProxy());
         }
         var _loc2_:PaperFriendProxy = facade.retrieveProxy(PaperFriendProxy.NAME) as PaperFriendProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_REDPAPER_FRIENDS_INFO:
               _loc2_.getPaperFriendInfo();
               return;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

