package friend.mediators
{
   import friend.view.*;
   import game.data.*;
   import game.modules.friend.commands.*;
   import game.modules.friend.proxys.*;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.*;
   import mmo.ui.control.menu.Menu;
   import org.puremvc.as3.interfaces.*;
   
   public class FriendMediator extends PirateMediator
   {
      
      public static const NAME:String = "FriendMediator";
      
      private var _window:FriendWindow;
      
      public function FriendMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._window = param1 as FriendWindow;
         this._window.showHander = this.showWindow_Handler;
         this._window.closeHander = this.closeWindow_Handler;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SET_FRIENDLIST,NoticeConst.FRIENDNOTIFY,NoticeConst.FRIEND_SET_RECOMMEND,NoticeConst.SC_ADD_FRIENDBYRECOMMEND,NoticeConst.CS_REFRESH_ORDERDATA,NoticeConst.SC_GETFRIENDINFO];
      }
      
      private function showWindow_Handler(param1:Object = null) : void
      {
         GuideManager.getInstance().getRunningGuide(Step.COMPANY,this._window);
         this._window.selectBG.visible = false;
         Menu.hide();
         var _loc2_:MainData = MainData.getInstance();
         this._window.updateFriendWindow(_loc2_.userData.uname,_loc2_.groupData.roleModle.htid);
         checkDataAvialable(this.friendDataAvailable_Handler);
      }
      
      private function friendDataAvailable_Handler() : void
      {
         sendNotification(NoticeConst.CS_GETFRIENDINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().friendData];
      }
      
      private function closeWindow_Handler() : void
      {
         AppFacade.instance.sendNotification(NoticeConst.GUIDE_REMOVEBYMODULE,this._window);
         this._window.selectBG.visible = false;
         Menu.hide();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SET_FRIENDLIST:
               this._window.updateFriendList((_loc2_ as Array)[0],(_loc2_ as Array)[1]);
               break;
            case NoticeConst.FRIENDNOTIFY:
               this._window.updateFriendList(MainData.getInstance().friendData.friendList,MainData.getInstance().friendData.blackList);
               break;
            case NoticeConst.FRIEND_SET_RECOMMEND:
               this._window.setRecommend(_loc2_);
               break;
            case NoticeConst.SC_ADD_FRIENDBYRECOMMEND:
               this._window.resetRecommend();
               break;
            case NoticeConst.CS_REFRESH_ORDERDATA:
               this._window.updateFriendList(MainData.getInstance().friendData.friendList,MainData.getInstance().friendData.blackList);
               break;
            case NoticeConst.SC_GETFRIENDINFO:
               this._window.updateFriendList(MainData.getInstance().friendData.friendList,MainData.getInstance().friendData.blackList);
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(FriendProxy.NAME))
         {
            facade.registerProxy(new FriendProxy());
         }
         facade.registerCommand(NoticeConst.ADD_BLACK,FriendCommand);
         facade.registerCommand(NoticeConst.ADD_FRIEND,FriendCommand);
         facade.registerCommand(NoticeConst.DELETE_FRIEND,FriendCommand);
         facade.registerCommand(NoticeConst.ADD_FRIEND_BYID,FriendCommand);
         facade.registerCommand(NoticeConst.GETORDERBYID,FriendCommand);
         facade.registerCommand(NoticeConst.FRIEND_RECOMMEND,FriendCommand);
         facade.registerCommand(NoticeConst.ADD_FRIENDBYRECOMMEND,FriendCommand);
         facade.registerCommand(NoticeConst.CS_GETFRIENDINFO,FriendCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.ADD_BLACK);
         facade.removeCommand(NoticeConst.ADD_FRIEND);
         facade.removeCommand(NoticeConst.DELETE_FRIEND);
         facade.removeCommand(NoticeConst.ADD_FRIEND_BYID);
         facade.removeCommand(NoticeConst.GETORDERBYID);
         facade.removeCommand(NoticeConst.FRIEND_RECOMMEND);
         facade.removeCommand(NoticeConst.ADD_FRIENDBYRECOMMEND);
         facade.removeCommand(NoticeConst.CS_GETFRIENDINFO);
      }
   }
}

