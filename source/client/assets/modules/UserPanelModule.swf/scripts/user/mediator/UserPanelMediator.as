package user.mediator
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.CheckIsToday;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.group.HeroDataUtil;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import mmo.ext.filter.FilterLib;
   import org.puremvc.as3.interfaces.INotification;
   import user.commands.ReceivePayCommand;
   import user.proxy.UserReceivePayProxy;
   import user.proxy.achievement.AchievementProxy;
   import user.view.UserInfoBoard;
   import user.view.UserPanel;
   import user.view.UserRewardInfoPane;
   import util.Globalization;
   
   public class UserPanelMediator extends PirateMediator
   {
      
      public static const NAME:String = "UserPanelMediator";
      
      public function UserPanelMediator(param1:Object)
      {
         super(NAME,param1);
         UserPanel(param1).showPanelHandler = this.showWinHandler;
         UserPanel(param1).closePanelHander = this.closePanelHandler;
         UserRewardInfoPane(param1.userReward).addEventListener(UserRewardInfoPane.RECEIVE_PEY,this.receivePayHandler);
         UserInfoBoard(param1.userInfo).btn_changeTitle.addEventListener(MouseEvent.CLICK,this.clickHandler);
         UserInfoBoard(param1.userInfo).btn_changeCamp.addEventListener(MouseEvent.CLICK,this.onCampHandler);
         UserInfoBoard(param1.userInfo).btn_changeName.addEventListener(MouseEvent.CLICK,this.onNameHandler);
         UserInfoBoard(param1.userInfo).btn_changeRole.addEventListener(MouseEvent.CLICK,this.onChangeRoleHandler);
         UserPanel(param1).userInfo.sp.addEventListener(MouseEvent.CLICK,this.showClickHandler);
      }
      
      private function showClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = int(MainData.getInstance().userData.show_vip);
         var _loc3_:int = _loc2_ == 0 ? 1 : 0;
         sendNotification(NoticeConst.CS_SHOWVIP_DESIGNATION,_loc3_);
         if(_loc3_ == 0)
         {
            UserPanel(viewComponent).userInfo.sp.filters = [FilterLib.enbaleFilter];
            UserPanel(viewComponent).userInfo.sp.setToolTip(Globalization.getString("UserPanelBox.2"));
         }
         else
         {
            UserPanel(viewComponent).userInfo.sp.filters = [];
            UserPanel(viewComponent).userInfo.sp.setToolTip(Globalization.getString("UserPanelBox.1"));
         }
      }
      
      private function onCampHandler(param1:MouseEvent) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.GROUP_SWITCH_MODULE))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.GROUP_SWITCH_MODULE,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.GROUP_SWITCH_MODULE,ModuleParams.act_Open));
         }
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_TITLE,ModuleParams.act_Open,null,true));
      }
      
      private function onNameHandler(param1:MouseEvent) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MODULE_UNAMECHANGE_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_UNAMECHANGE_WINDOW,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_UNAMECHANGE_WINDOW,ModuleParams.act_Open));
         }
      }
      
      private function onChangeRoleHandler(param1:MouseEvent) : void
      {
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.MODULE_USERCHANGEROLE_WINDOW))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_USERCHANGEROLE_WINDOW,ModuleParams.act_Close));
         }
         else
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_USERCHANGEROLE_WINDOW,ModuleParams.act_Open));
         }
      }
      
      private function installItemHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_USER_EQUIPITEM,param1.data);
      }
      
      private function unInstallHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_USER_UNEQUIPITEM,param1.data);
      }
      
      private function receivePayHandler(param1:DataEvent) : void
      {
         sendNotification(NoticeConst.CS_USER_RECEIVEPAY,param1.data);
      }
      
      private function showUserPanelInfo() : void
      {
         var _loc1_:String = "";
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
         {
            _loc1_ = MainData.getInstance().shipData.boadName;
         }
         UserPanel(viewComponent).userInfo.setInfo(MainData.getInstance().userData,_loc1_,MainData.getInstance().groupData.roleModle.level,HeroDataUtil.indexNextTranforGetTitle(MainData.getInstance().groupData.roleModle.transfer_num,MainData.getInstance().groupData.roleModle.htid),MainData.getInstance().groupData.allHeroesfightingCapacity);
      }
      
      private function changeBtnPayModel() : void
      {
         if(CheckIsToday.isTodayUse(MainData.getInstance().userData.last_salary_time * 1000))
         {
            UserRewardInfoPane(viewComponent.userReward).btn_pay.filters = [FilterLib.enbaleFilter];
            UserRewardInfoPane(viewComponent.userReward).canRecievePay(false);
            UserRewardInfoPane(viewComponent.userReward).btn_pay.setToolTip(Globalization.getString("user.46"));
         }
         else
         {
            UserRewardInfoPane(viewComponent.userReward).btn_pay.filters = [];
            UserRewardInfoPane(viewComponent.userReward).canRecievePay(true);
            UserRewardInfoPane(viewComponent.userReward).btn_pay.unSetToolTip();
         }
      }
      
      private function closePanelHandler() : void
      {
         MainData.getInstance().userData.unBindSetter("title",this.changeTitleHandler);
         MainData.getInstance().userData.unBindSetter("group_id",this.changGroupHandler);
      }
      
      private function showWinHandler(param1:Object) : void
      {
         MainData.getInstance().userData.bindSetter("title",this.changeTitleHandler);
         MainData.getInstance().userData.bindSetter("group_id",this.changGroupHandler);
         sendNotification(NoticeConst.CS_GET_ACHIEVEMENTS_POINTS);
         checkDataAvialable(this.showUserPanelInfo);
      }
      
      private function changeUnameHandler() : void
      {
         UserInfoBoard(viewComponent.userInfo).updateUname(MainData.getInstance().userData);
      }
      
      private function changGroupHandler(param1:Object) : void
      {
         UserInfoBoard(viewComponent.userInfo).updateGroup(MainData.getInstance().userData.guild_id);
      }
      
      private function changeTitleHandler(param1:Object) : void
      {
         UserInfoBoard(viewComponent.userInfo).updateTitle(MainData.getInstance().userData.title);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(ReceivePayCommand,NoticeConst.CS_GET_ACHIEVEMENTS_POINTS,NoticeConst.CS_USER_RECEIVEPAY,NoticeConst.CS_SHOWVIP_DESIGNATION);
         facade.registerProxy(new UserReceivePayProxy());
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_USER_RECEIVEPAY,NoticeConst.CS_GET_ACHIEVEMENTS_POINTS);
         facade.removeProxy(UserReceivePayProxy.NAME);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6),RoomsLib.getNoticeName(RoomsLib.PET_ROOM),NoticeConst.SC_USER_RECEIVEPAY,NoticeConst.SC_GET_ACHIEVEMENTS_POINTS,NoticeConst.CHANGE_NAME_BACK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc3_:AchievementProxy = null;
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step6):
               this.showWinHandler(null);
               break;
            case NoticeConst.SC_USER_RECEIVEPAY:
               this.changeBtnPayModel();
               _loc2_ = "";
               if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step6))
               {
                  _loc2_ = MainData.getInstance().shipData.boadName;
               }
               UserPanel(viewComponent).userInfo.setInfo(MainData.getInstance().userData,_loc2_,MainData.getInstance().groupData.roleModle.level,HeroDataUtil.indexNextTranforGetTitle(MainData.getInstance().groupData.roleModle.rebirthNum,MainData.getInstance().groupData.roleModle.htid),MainData.getInstance().groupData.allHeroesfightingCapacity);
               break;
            case NoticeConst.SC_GET_ACHIEVEMENTS_POINTS:
               this.changeBtnPayModel();
               _loc3_ = facade.retrieveProxy(AchievementProxy.NAME) as AchievementProxy;
               UserRewardInfoPane(viewComponent.userReward).setData(MainData.getInstance().userData,int(param1.getBody()));
               break;
            case NoticeConst.CHANGE_NAME_BACK:
               this.changeUnameHandler();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().groupData,MainData.getInstance().userData,MainData.getInstance().shipData,MainData.getInstance().petGroupData];
      }
   }
}

