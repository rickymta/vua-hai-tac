package botTeam.mediators
{
   import botTeam.events.FriendsItemRenderEvent;
   import botTeam.proxy.TeamBotFriendProxy;
   import botTeam.ui.FriendsItemRender;
   import botTeam.ui.TeamBotFriendWindow;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.mvc.NoticeConst;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.tab.TabPane;
   import org.puremvc.as3.interfaces.INotification;
   
   public class TeamBotFriendMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamBotFriendMediator";
      
      private var _vc:TeamBotFriendWindow;
      
      public function TeamBotFriendMediator(param1:TeamBotFriendWindow = null)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.showHander = this.showHander;
         this._vc.closeHander = this.closeHandler;
         this._vc.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChangeHandler);
         this._vc.tabBar.addEventListener(MouseEvent.CLICK,this.onTabBarClick);
         this._vc.addEventListener(FriendsItemRenderEvent.CHECK_CHANGE,this.onEvent);
         this._vc.saveConfig.addEventListener(MouseEvent.CLICK,this.onSaveSetting);
         this._vc.isLive = false;
      }
      
      private function closeHandler() : void
      {
         this.proxy.clearRobotMap();
         facade.removeMediator(NAME);
      }
      
      private function onSaveSetting(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CS_SAVE_SETTING);
      }
      
      private function onEvent(param1:FriendsItemRenderEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:FriendsItemRender = param1.target as FriendsItemRender;
         sendNotification(NoticeConst.SELECT_ROBOT,{
            "uid":_loc2_.userID,
            "isChecked":_loc2_.isChecked
         });
      }
      
      protected function onTabBarClick(param1:MouseEvent) : void
      {
         var _loc2_:TabPane = param1.currentTarget as TabPane;
         switch(_loc2_.selectedIndex)
         {
            case 0:
               sendNotification(NoticeConst.CS_TEAM_ROBOT_GET_VASSALS);
               break;
            case 1:
               sendNotification(NoticeConst.CS_TEAM_ROBOT_GET_FRIENDS,1);
         }
      }
      
      protected function onPageChangeHandler(param1:PageNavigatorEvent) : void
      {
         var _loc2_:PageNavigator = param1.currentTarget as PageNavigator;
         switch(this._vc.tabBar.selectedIndex)
         {
            case 0:
               sendNotification(NoticeConst.CS_TEAM_ROBOT_GET_VASSALS);
               break;
            case 1:
               sendNotification(NoticeConst.CS_TEAM_ROBOT_GET_FRIENDS,_loc2_.currentPage);
         }
      }
      
      override public function onRegister() : void
      {
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
      }
      
      private function showHander(param1:*) : void
      {
         sendNotification(NoticeConst.CS_SET_SETTING,param1);
         checkDataAvialable(this.dataChecked);
      }
      
      private function dataChecked() : void
      {
         sendNotification(NoticeConst.CS_TEAM_ROBOT_GET_VASSALS);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:* = undefined;
         switch(param1.getName())
         {
            case NoticeConst.SC_TEAM_ROBOT_GETDATA:
               _loc2_ = param1.getBody();
               this._vc.updateFriendList(this.proxy.currentList,this.proxy.selectedList,_loc2_.currentPage,_loc2_.maxPage);
               this.refreshUI();
               break;
            case NoticeConst.SELECT_ROBOT_OK:
               this.refreshUI();
         }
      }
      
      private function refreshUI() : void
      {
         if(this.proxy.isFrozen())
         {
            this._vc.forzen();
         }
         else
         {
            this._vc.unForzen();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TEAM_ROBOT_GETDATA,NoticeConst.SELECT_ROBOT_OK];
      }
      
      private function get proxy() : TeamBotFriendProxy
      {
         return facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
      }
   }
}

