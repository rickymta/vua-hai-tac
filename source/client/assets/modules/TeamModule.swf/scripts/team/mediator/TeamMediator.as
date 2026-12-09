package team.mediator
{
   import botTeam.proxy.TeamBotFriendProxy;
   import flash.events.MouseEvent;
   import flash.utils.setTimeout;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.PageNavigatorEvent;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.text.TextLayoutManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import team.events.TeamEvent;
   import team.events.TeamMemberListEvent;
   import team.proxy.ActivityTeamChooserProxy;
   import team.proxy.MemberModel;
   import team.proxy.NormalTeamChooserProxy;
   import team.proxy.TeamProxy;
   import team.ui.TeamWindow;
   import team.util.TeamUtil;
   import util.Globalization;
   
   public class TeamMediator extends PirateMediator
   {
      
      public static const NAME:String = "TeamMediator";
      
      public static const CREATE_TEAM:String = "createTeam";
      
      public static const DISMISS_TEAM:String = "dismissTeam";
      
      public static const QUIT_TEAM:String = "quitTeam";
      
      public static const JOIN_TEAM:String = "joinTeam";
      
      private var _vc:TeamWindow;
      
      private var _joinTeamId:int = -1;
      
      private const FRIEND:int = 4;
      
      private var autoJoinTeamId:int;
      
      public function TeamMediator(param1:TeamWindow = null)
      {
         super(NAME,param1);
         this._vc = param1;
         this._vc.addEventListener(TeamEvent.CREATE,this.onTeamCreateHandle);
         this._vc.addEventListener(TeamEvent.JOIN,this.onTeamJoinHandle);
         this._vc.addEventListener(TeamEvent.DISMISS,this.onTeamDismissHandle);
         this._vc.addEventListener(TeamEvent.QUIT,this.onTeamQuitHandle);
         this._vc.addEventListener(TeamEvent.KICKOUT,this.onTeamKickoutHandle);
         this._vc.addEventListener(TeamEvent.MEMBER_ORDER_CHANGE,this.onMemeberOrderChange);
         this._vc.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this._vc.addEventListener(TeamEvent.SETAUTOSTART,this.onSetAutoStartHandle);
         this._vc.addEventListener(TeamEvent.LEAVE,this.onLeaveHandle);
         this._vc.addEventListener(TeamMemberListEvent.MEMBER_SELECTED,this.onMemberSelectedHandle);
         this._vc.addEventListener(TeamEvent.START,this.onStart);
         this._vc.addEventListener(TeamEvent.SHOUT,this.onShout);
         this._vc.addEventListener(TeamEvent.BACK,this.onBack);
         this._vc.addEventListener(TeamEvent.NO_TIMES,this.onNoTimes);
         this._vc.addEventListener(TeamEvent.CREAT_ROBOT,this.onCreatRobot);
         this._vc.ui.btnInvitFriends.addEventListener(MouseEvent.CLICK,this.onInvitClick);
         this._vc.showHander = this.onVCShow;
         this._vc.visible = false;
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
      
      private function onCreatRobot(param1:TeamEvent) : void
      {
         if(!TeamUtil.isCanJoinOrCreateTeamAndAlertMsg())
         {
            return;
         }
         this.creatARoom(true);
         sendNotification(NoticeConst.CS_TEAM_CREATE_ROBOT);
      }
      
      private function creatARoom(param1:Boolean = false) : void
      {
         this._vc.showCreatedUIs(this.teamProxy.canShout(),param1);
         this._vc.ui.ctrlMembers[0].uid = this.teamProxy.uid;
         this._vc.ui.ctrlMembers[0].lblName.htmlText = MainData.getInstance().userData.uname;
         this._vc.ui.ctrlMembers[0].lblLevel.text = "Lv." + MainData.getInstance().groupData.roleModle.level;
         this._vc.ui.ctrlMembers[0].fightforce.text = MainData.getInstance().groupData.allHeroesfightingCapacity.toString();
         this._vc.ui.ctrlMembers[0].visible = true;
         this._vc.ui.lblTempMemberNum.text = "1";
         this._vc.ui.ckbAutoStartSet.isCheck = this._vc.ui.ckbAutoStartPrev.isCheck;
         this._joinTeamId = this.teamProxy.uid;
         this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
      }
      
      private function onNoTimes(param1:TeamEvent) : void
      {
         if(this.teamProxy.isActivity)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.39")});
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.40")});
         }
      }
      
      protected function onBack(param1:TeamEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(this.teamProxy.isActivity ? ModuleName.module_ActivityTeamChooserWindow : ModuleName.module_CopyLegionChoose,ModuleParams.act_Open,{"goLastOpenPage":true});
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function onShout(param1:TeamEvent) : void
      {
         var _loc7_:String = null;
         var _loc2_:int = this.teamProxy.roomID;
         var _loc3_:String = (this.teamProxy.isActivity ? ModuleName.module_ActivityTeamChooserWindow : ModuleName.module_CopyLegionChoose) + "|" + _loc2_ + "|" + MainData.getInstance().userData.uid;
         var _loc4_:String = "<a href = \'event:" + TextLayoutManager.LINK_TEAM + "_" + _loc3_ + "\'><font color=\'#ff6600\'>{0}</font></a>";
         var _loc5_:String = StringUtil.substitute(Globalization.getString("teamModule.4"),_loc4_);
         var _loc6_:String = StringUtil.substitute(Globalization.getString("teamModule.5"),_loc4_);
         var _loc8_:CopyTeam = CopyManager.getCopyTeam(_loc2_);
         if(CopyManager.getCopyTeam(_loc2_).numLimitType == 0)
         {
            _loc7_ = StringUtil.substitute(_loc5_,_loc8_.name);
         }
         else
         {
            _loc7_ = StringUtil.substitute(_loc6_,_loc8_.name);
         }
         sendNotification(NoticeConst.CHAT_SENDMSG,{
            "channel":ChannelLib.CHANNEL_GROUP,
            "msg":_loc7_,
            "ignore":true
         });
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      private function onVCShow(param1:Object) : void
      {
         if(this.teamProxy.teamArr)
         {
            this.teamProxy.teamArr.length = 0;
         }
         this.teamProxy.roomID = param1.roomId;
         this.teamProxy.isActivity = param1.isActivity;
         this._vc.ui.fixUIPosition(this.teamProxy.isActivity,this.teamProxy.isActivity || !param1.lastFlag);
         this.autoJoinTeamId = 0;
         if(Boolean(param1) && Boolean(param1.hasOwnProperty("autoJoinTeamId")) && param1.autoJoinTeamId != 0)
         {
            this.autoJoinTeamId = param1.autoJoinTeamId;
         }
         else
         {
            this._vc.mouseChildren = true;
            this._vc.mouseEnabled = true;
            this._vc.alpha = 1;
         }
         var _loc2_:TeamBotFriendProxy = facade.retrieveProxy(TeamBotFriendProxy.NAME) as TeamBotFriendProxy;
         if(param1.isActivity)
         {
            _loc2_.reInit(int.MAX_VALUE);
         }
         else
         {
            _loc2_.reInit(TeamBotFriendProxy.MAX_LEGION_NUM);
         }
         this.checkDataAvialable(this.onChecked);
      }
      
      protected function onChecked() : void
      {
         this.teamProxy.autoJoinTeamId = this.autoJoinTeamId;
         sendNotification(NoticeConst.CS_ENTER_ROOM,this.teamProxy);
      }
      
      public function get vc() : TeamWindow
      {
         return this._vc;
      }
      
      public function get joinTeamId() : int
      {
         return this._joinTeamId;
      }
      
      private function onStart(param1:TeamEvent) : void
      {
         var _loc2_:uint = this.teamProxy.findTeamMembersByTeamId(this._joinTeamId).length;
         var _loc3_:uint = uint(this.teamProxy.getCurrentCopyTeam().minPlayerNum);
         if(_loc2_ < _loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("teamModule.33"),_loc3_)});
         }
         else
         {
            this.sendNotification(NoticeConst.CS_TEAM_START);
         }
      }
      
      private function onMemberSelectedHandle(param1:TeamMemberListEvent) : void
      {
         this._vc.ui.btnKickOut.enabled = true;
      }
      
      private function onLeaveHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_LEAVE,this.teamProxy);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
      }
      
      private function onSetAutoStartHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_SETAUTOSTART,{
            "isAutoStart":param1.isAutoStart,
            "proxy":this.teamProxy
         });
      }
      
      private function onTeamCreateHandle(param1:TeamEvent) : void
      {
         if(!TeamUtil.isCanJoinOrCreateTeamAndAlertMsg())
         {
            return;
         }
         var _loc2_:uint = uint(this._vc.ui.cbLimit.selectedData.value);
         sendNotification(NoticeConst.CS_TEAM_CREATE,{
            "proxy":this.teamProxy,
            "isAutoStart":param1.isAutoStart,
            "limitType":_loc2_
         });
      }
      
      protected function get teamProxy() : TeamProxy
      {
         return facade.retrieveProxy(TeamProxy.NAME) as TeamProxy;
      }
      
      protected function get activityTeamChooserProxy() : ActivityTeamChooserProxy
      {
         return facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
      }
      
      protected function get normalTeamChooserProxy() : NormalTeamChooserProxy
      {
         return facade.retrieveProxy(NormalTeamChooserProxy.NAME) as NormalTeamChooserProxy;
      }
      
      private function onTeamJoinHandle(param1:TeamEvent) : void
      {
         this.joinTeam(param1.teamId);
      }
      
      private function joinTeam(param1:int) : void
      {
         TeamUtil.joinTeam(param1,this._joinTeamId);
      }
      
      private function onTeamDismissHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_DISMISS,{"proxy":this.teamProxy});
      }
      
      private function onTeamQuitHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_QUIT,{
            "proxy":this.teamProxy,
            "teamId":-1
         });
      }
      
      private function onTeamKickoutHandle(param1:TeamEvent) : void
      {
         facade.sendNotification(NoticeConst.CS_TEAM_KICKOUT,{
            "proxy":this.teamProxy,
            "uid":param1.uid
         });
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
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_TEAM_ENTER,NoticeConst.CREATE_TEAM,NoticeConst.DISMISS_TEAM,NoticeConst.QUIT_TEAM,NoticeConst.JOIN_TEAM,NoticeConst.SETAUTOSTART_TEAM,NoticeConst.ADJUST_TEAM,NoticeConst.SC_TEAM_CREATE,NoticeConst.SC_TEAM_DISMISS,NoticeConst.SC_TEAM_JOIN,NoticeConst.SC_TEAM_QUIT,NoticeConst.SC_TEAM_LACK_MEMBER,NoticeConst.TEAM_CLOSE_WIN,NoticeConst.SC_TEAM_ADJUST,NoticeConst.TEAM_COPY_TEAMS_OK,NoticeConst.SC_SAVE_SETTING_END,NoticeConst.CS_TEAM_JOIN_END];
      }
      
      private function leaveHandle() : void
      {
         this._joinTeamId = -1;
         this._vc.resetUI();
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_UPDATE,this.teamProxy.teamUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_COPY_GETCURRENTBLOODBAG,this.teamProxy.setBloodbag);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var o:uint = 0;
         var t:uint = 0;
         var dataMsg:String = null;
         var quitData:Object = null;
         var bodyData:Object = null;
         var mm:MemberModel = null;
         var notification:INotification = param1;
         var teamId:int = -1;
         switch(notification.getName())
         {
            case NoticeConst.TEAM_CLOSE_WIN:
               this.leaveHandle();
               break;
            case NoticeConst.SC_TEAM_ENTER:
               this._vc.showNoJoinCreateUIs();
               this._vc.setCopyTeamInfo(this.teamProxy.roomID);
               this._vc.ui.pageNav.currentPage = 1;
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               this._vc.visible = true;
               break;
            case NoticeConst.SC_TEAM_CREATE:
               if(notification.getBody().toString() == "err")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.41")});
                  return;
               }
               if(notification.getBody().toString() == "hp")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.42")});
                  sendNotification(NoticeConst.BLOOD_OVER);
                  return;
               }
               if(notification.getBody().toString() == "robot")
               {
                  this.creatARoom(true);
               }
               else
               {
                  this.creatARoom(false);
               }
               break;
            case NoticeConst.SC_TEAM_DISMISS:
               if(notification.getBody() != -1)
               {
                  sendNotification(NoticeConst.CS_TEAM_JOIN,{
                     "proxy":this.teamProxy,
                     "teamId":notification.getBody(),
                     "roomId":this.teamProxy.roomID
                  });
               }
               break;
            case NoticeConst.SC_TEAM_QUIT:
               this._joinTeamId = -1;
               this._vc.showNoJoinCreateUIs();
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               if(notification.getBody() != -1)
               {
                  sendNotification(NoticeConst.CS_TEAM_JOIN,{
                     "proxy":this.teamProxy,
                     "teamId":notification.getBody(),
                     "roomId":this.teamProxy.roomID
                  });
               }
               break;
            case NoticeConst.SC_TEAM_JOIN:
               dataMsg = notification.getBody().toString();
               switch(dataMsg)
               {
                  case "full":
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.45")});
                     break;
                  case "err":
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.41")});
                     break;
                  case "hp":
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.42")});
                     sendNotification(NoticeConst.BLOOD_OVER);
               }
               break;
            case NoticeConst.CREATE_TEAM:
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               break;
            case NoticeConst.DISMISS_TEAM:
               teamId = int(uint(notification.getBody()));
               if(this._joinTeamId == teamId)
               {
                  this._joinTeamId = -1;
                  this._vc.showNoJoinCreateUIs();
               }
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               break;
            case NoticeConst.QUIT_TEAM:
               quitData = notification.getBody();
               teamId = int(quitData.teamId);
               if(quitData.actor == this.teamProxy.uid)
               {
                  this.vc.showNoJoinCreateUIs();
                  this._joinTeamId = -1;
               }
               else if(this._joinTeamId == teamId)
               {
                  this._vc.setMemberList(this.teamProxy.findTeamMembersByTeamId(quitData.teamId),this._joinTeamId == this.teamProxy.uid);
               }
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               break;
            case NoticeConst.JOIN_TEAM:
               bodyData = notification.getBody();
               if(bodyData.actor == this.teamProxy.uid)
               {
                  this.vc.showJoinedUIs();
                  this._joinTeamId = bodyData.teamId;
                  this.vc.ui.ckbAutoStartShow.isCheck = this.teamProxy.findTeamById(this._joinTeamId).autoStart;
                  mm = this.teamProxy.getTeamLeaderInfoByTeamId(bodyData.teamId);
                  this._vc.ui.ctrlMembers[0].lblName.htmlText = StringUtil.substitute("<a href=\'event:{0}\'>{1}</a>",this._joinTeamId,mm.uname);
                  this._vc.ui.ctrlMembers[0].lblLevel.text = "lv." + mm.level.toString();
                  this._vc.ui.ctrlMembers[0].fightforce.text = mm.fightforce.toString();
                  this._vc.ui.ctrlMembers[0].visible = true;
                  this._vc.setMemberList(this.teamProxy.findTeamMembersByTeamId(bodyData.teamId),this._joinTeamId == this.teamProxy.uid);
               }
               if(this._joinTeamId == bodyData.teamId)
               {
                  this._vc.setMemberList(this.teamProxy.findTeamMembersByTeamId(bodyData.teamId),this._joinTeamId == this.teamProxy.uid,!notification.getBody().isRobot);
               }
               this._vc.setTeamListInfo(this.teamProxy.teamArr,this._joinTeamId);
               break;
            case NoticeConst.ADJUST_TEAM:
               if(this._joinTeamId == notification.getBody().teamId)
               {
                  this._vc.setMemberList(this.teamProxy.findTeamMembersByTeamId(notification.getBody().teamId),this._joinTeamId == this.teamProxy.uid);
               }
               break;
            case NoticeConst.SETAUTOSTART_TEAM:
               if(this._joinTeamId == notification.getBody().teamId)
               {
                  this._vc.ui.ckbAutoStartShow.isCheck = notification.getBody().autoStart;
               }
               break;
            case NoticeConst.SC_TEAM_LACK_MEMBER:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.46")});
               break;
            case NoticeConst.SC_TEAM_ADJUST:
               o = uint(notification.getBody().originIndex);
               t = uint(notification.getBody().targetIndex);
               this._vc.changeMember(o,t);
               break;
            case NoticeConst.TEAM_COPY_TEAMS_OK:
               this._vc.ui.fixUIPosition(this.teamProxy.isActivity || this.activityTeamChooserProxy.ifRobot);
               break;
            case NoticeConst.SC_SAVE_SETTING_END:
               this._vc.setMemberList(new Vector.<MemberModel>(),true);
               setTimeout(function():void
               {
                  sendNotification(NoticeConst.CS_TEAM_CREATE_ROBOT);
               },50);
               break;
            case NoticeConst.CS_TEAM_JOIN_END:
               if(Boolean(notification) && Boolean(notification.getBody() != null) && notification.getBody() == 0)
               {
                  this._vc.visible = false;
               }
               else
               {
                  this._vc.mouseChildren = true;
                  this._vc.mouseEnabled = true;
                  this._vc.alpha = 1;
                  this._vc.visible = true;
               }
         }
      }
   }
}

