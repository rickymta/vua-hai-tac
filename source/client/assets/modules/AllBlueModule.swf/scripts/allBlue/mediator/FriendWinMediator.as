package allBlue.mediator
{
   import allBlue.command.FriendListCommand;
   import allBlue.event.FishOrderEvent;
   import allBlue.proxy.FriendListProxy;
   import allBlue.view.fish.FriendListWin;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class FriendWinMediator extends PirateMediator
   {
      
      public static const NAME:String = "AllBlueFriendWinMediator";
      
      private var _friendListWin:FriendListWin;
      
      public function FriendWinMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._friendListWin = param1 as FriendListWin;
         this._friendListWin.addEventListener(FishOrderEvent.ENTER_FRIEND_HOME,this.onEnterFriend);
      }
      
      private function onEnterFriend(param1:FishOrderEvent) : void
      {
         sendNotification(NoticeConst.CS_ENTER_FRIEND_FISH,param1.orderId);
      }
      
      override public function onRegister() : void
      {
         if(!facade.retrieveProxy(FriendListProxy.NAME))
         {
            facade.registerProxy(new FriendListProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_FRIEND_LIST,FriendListCommand);
         facade.registerCommand(NoticeConst.CS_ENTER_FRIEND_FISH,FriendListCommand);
         facade.registerCommand(NoticeConst.CS_GET_SUBORDINATE_LIST,FriendListCommand);
         facade.registerCommand(NoticeConst.CS_GIVEUP_VASSAL_ALLBLUE,FriendListCommand);
         facade.registerCommand(NoticeConst.CS_GET_PORT_ALLBLUE,FriendListCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(FriendListProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_FRIEND_LIST);
         facade.removeCommand(NoticeConst.CS_ENTER_FRIEND_FISH);
         facade.removeCommand(NoticeConst.CS_GET_SUBORDINATE_LIST);
         facade.removeCommand(NoticeConst.CS_GIVEUP_VASSAL_ALLBLUE);
         facade.removeCommand(NoticeConst.CS_GET_PORT_ALLBLUE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:FriendListProxy = facade.retrieveProxy(FriendListProxy.NAME) as FriendListProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_FRIENDLIST:
               this._friendListWin.setFriendList(_loc2_.totalPage,_loc2_.friendList);
               break;
            case NoticeConst.SC_GET_SUBORDINATE_LIST:
               this._friendListWin.setFriendList(_loc2_.totalPage,_loc2_.subordinateList);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_FRIENDLIST,NoticeConst.SC_GET_SUBORDINATE_LIST];
      }
   }
}

