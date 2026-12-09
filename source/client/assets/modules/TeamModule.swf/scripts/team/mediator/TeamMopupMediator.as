package team.mediator
{
   import botTeam.proxy.TeamBotFriendProxy;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import team.config.TeamMopupAttackConfig;
   import team.events.TeamEvent;
   import team.proxy.ActivityTeamChooserProxy;
   import team.proxy.MemberModel;
   import team.proxy.TeamProxy;
   import team.ui.TeamMopupWindow;
   import util.Globalization;
   
   public class TeamMopupMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamMopupMediator";
      
      private var _vc:TeamMopupWindow;
      
      private var _joinTeamId:int = -1;
      
      private var _minNum:int = 0;
      
      private var _maxNum:int = 0;
      
      private var _currentCount:int = 0;
      
      private var allTime:int;
      
      public function TeamMopupMediator(param1:TeamMopupWindow = null)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.addEventListener(TeamEvent.MEMBER_ORDER_CHANGE,this.onMemeberOrderChange);
         this._vc.ui.btnInvitFriends.addEventListener(MouseEvent.CLICK,this.onInvitClick);
         this._vc.ui.beginAttackBtn.addEventListener(MouseEvent.CLICK,this.beginMopupTeamRoom);
         this._vc.addEventListener(TeamEvent.LEAVE,this.onLeaveHandle);
         this._vc.showHander = this.onVCShow;
      }
      
      public function get isJoinedTeam() : Boolean
      {
         return this._joinTeamId != -1;
      }
      
      private function onInvitClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         var _loc3_:TeamProxy = null;
         if(ModuleManager.instance.chkModuleIsOpen(ModuleName.TeamRobotSelectWin))
         {
            _loc2_ = new ModuleParams(ModuleName.TeamRobotSelectWin,ModuleParams.act_Close);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
         else
         {
            _loc3_ = facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
            _loc2_ = new ModuleParams(ModuleName.TeamRobotSelectWin,ModuleParams.act_Open);
            _loc2_.data = _loc3_.settingList;
            sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function creatARoom(param1:Boolean = false) : void
      {
         this._vc.ui.ctrlMembers[0].uid = this.teamProxy.uid;
         this._vc.ui.ctrlMembers[0].lblName.htmlText = MainData.getInstance().userData.uname;
         this._vc.ui.ctrlMembers[0].lblLevel.text = "Lv." + MainData.getInstance().groupData.roleModle.level;
         this._vc.ui.ctrlMembers[0].fightforce.text = MainData.getInstance().groupData.allHeroesfightingCapacity.toString();
         this._vc.ui.ctrlMembers[0].visible = true;
         this._vc.ui.lblTempMemberNum.text = "1";
         this._joinTeamId = this.teamProxy.uid;
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      private function onVCShow(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:ActivityTeamChooserProxy = null;
         var _loc4_:int = 0;
         var _loc5_:* = undefined;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:TeamBotFriendProxy = null;
         this._vc.ui.btnInvitFriends.mouseEnabled = this._vc.ui.btnInvitFriends.mouseChildren = false;
         this._vc.ui.beginAttackBtn.mouseEnabled = this._vc.ui.beginAttackBtn.mouseChildren = false;
         this._minNum = 0;
         this._maxNum = int.MAX_VALUE;
         for each(_loc2_ in XmlManager.copyTeamConf.copy_team)
         {
            if(int(_loc2_.@numLimitType) == 0)
            {
               this._minNum = Math.max(this._minNum,int(_loc2_.@minPlayerNum));
               this._maxNum = Math.min(this._maxNum,int(_loc2_.@maxPlayerNum));
            }
         }
         _loc3_ = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         _loc4_ = 0;
         for each(_loc5_ in _loc3_.activityInfos)
         {
            _loc4_ += _loc5_.hitTimes;
         }
         this._vc.ui.lblMaxMemberNum.text = "/" + this._maxNum;
         this._vc.ui.attackCount.text = StringUtil.substitute(Globalization.getString("teamModule.71"),_loc4_);
         this.allTime = _loc4_ * TeamMopupAttackConfig.perBattleTime;
         _loc6_ = int(this.allTime / 60);
         _loc7_ = this.allTime % 60;
         this._vc.ui.attackNeedTime.text = StringUtil.substitute(Globalization.getString("teamModule.72"),_loc6_,_loc7_);
         this.teamProxy.roomID = param1.roomId;
         this.teamProxy.isActivity = param1.isActivity;
         _loc8_ = facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
         if(param1.isActivity)
         {
            _loc8_.reInit(int.MAX_VALUE);
         }
         else
         {
            _loc8_.reInit(TeamBotFriendProxy.MAX_LEGION_NUM);
         }
         this.checkDataAvialable(this.onChecked);
      }
      
      protected function onChecked() : void
      {
         sendNotification(NoticeConst.CS_TEAM_CREATE_ROBOT);
      }
      
      public function get vc() : TeamMopupWindow
      {
         return this._vc;
      }
      
      protected function get teamProxy() : TeamProxy
      {
         return facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
      }
      
      private function onMemeberOrderChange(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_ADJUST,{
            "proxy":this.teamProxy,
            "originalIndex":param1.originalIndex,
            "targetIndex":param1.targetIndex
         });
      }
      
      override public function onRegister() : void
      {
      }
      
      override public function onRemove() : void
      {
         this._vc = null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.JOIN_TEAM,NoticeConst.QUIT_TEAM,NoticeConst.SC_TEAM_CREATE,NoticeConst.SC_SAVE_SETTING_END,NoticeConst.RE_COPY_GETINVITESETTING,NoticeConst.SC_TEAM_ADJUST];
      }
      
      public function beginMopupTeamRoom(param1:MouseEvent) : void
      {
         var _loc3_:String = null;
         if(this.allTime == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.40")});
            return;
         }
         if(this._currentCount > this._maxNum || this._currentCount < this._minNum)
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("teamModule.73"),this._minNum);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_mopup_attack_Team,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         _loc2_.data = {};
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var o:uint = 0;
         var t:uint = 0;
         var bodyData:Object = null;
         var members:Vector.<MemberModel> = null;
         var quitData:Object = null;
         var notification:INotification = param1;
         var teamId:int = -1;
         switch(notification.getName())
         {
            case NoticeConst.SC_TEAM_CREATE:
               if(notification.getBody().toString() == "robot")
               {
                  this.creatARoom(true);
               }
               break;
            case NoticeConst.SC_SAVE_SETTING_END:
               setTimeout(function():void
               {
                  sendNotification(NoticeConst.CS_TEAM_CREATE_ROBOT);
               },50);
               break;
            case NoticeConst.RE_COPY_GETINVITESETTING:
               this._vc.ui.btnInvitFriends.mouseEnabled = this._vc.ui.btnInvitFriends.mouseChildren = true;
               this._vc.ui.beginAttackBtn.mouseEnabled = this._vc.ui.beginAttackBtn.mouseChildren = true;
               break;
            case NoticeConst.JOIN_TEAM:
               bodyData = notification.getBody();
               if(bodyData.bySaveSetting)
               {
                  return;
               }
               if(this._joinTeamId == bodyData.teamId)
               {
                  members = this.teamProxy.findTeamMembersByTeamId(bodyData.teamId);
                  this._currentCount = members.length;
                  this._vc.setMemberList(members,this._joinTeamId == this.teamProxy.uid,!notification.getBody().isRobot);
               }
               break;
            case NoticeConst.QUIT_TEAM:
               quitData = notification.getBody();
               teamId = int(quitData.teamId);
               if(this._joinTeamId == teamId)
               {
                  this._vc.setMemberList(this.teamProxy.findTeamMembersByTeamId(quitData.teamId),this._joinTeamId == this.teamProxy.uid);
               }
               break;
            case NoticeConst.SC_TEAM_ADJUST:
               o = uint(notification.getBody().originIndex);
               t = uint(notification.getBody().targetIndex);
               this._vc.changeMember(o,t);
         }
      }
      
      private function onLeaveHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_LEAVE,this.teamProxy);
      }
   }
}

