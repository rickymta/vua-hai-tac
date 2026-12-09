package redpaper.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import redpaper.command.PaperFriendCommand;
   import redpaper.proxy.PaperFriendProxy;
   import redpaper.view.RedPaperFriendWin;
   
   public class PaperFriendMediator extends PirateMediator
   {
      
      public static const NAME:String = "PaperFriendMediator";
      
      private var _window:RedPaperFriendWin;
      
      public function PaperFriendMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._window = param1 as RedPaperFriendWin;
         this._window.showHander = this.showWindow_Handler;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_REDPAPER_FRIENDS_INFO];
      }
      
      private function showWindow_Handler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_REDPAPER_FRIENDS_INFO);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_REDPAPER_FRIENDS_INFO:
               this._window.updateFriendList(MainData.getInstance().friendData.friendList);
               return;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(PaperFriendProxy.NAME))
         {
            facade.registerProxy(new PaperFriendProxy());
         }
         facade.registerCommand(NoticeConst.CS_REDPAPER_FRIENDS_INFO,PaperFriendCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_REDPAPER_FRIENDS_INFO);
         facade.removeProxy(PaperFriendProxy.NAME);
      }
   }
}

