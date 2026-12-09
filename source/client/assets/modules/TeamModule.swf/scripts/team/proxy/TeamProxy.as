package team.proxy
{
   import game.data.MainData;
   import game.data.bag.BagsData;
   import game.data.battle.TeamWarModuleParams;
   import game.data.group.GroupData;
   import game.data.user.RolesManager;
   import game.data.user.UserData;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.copy.CopyManager;
   import game.xmlParsers.copy.CopyTeam;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import team.mediator.TeamMediator;
   import team.util.TeamUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class TeamProxy extends Proxy
   {
      
      public static const NAME:String = "TeamProxy";
      
      private const CREATE:uint = 1;
      
      private const DISMISS:uint = 2;
      
      private const JOIN:uint = 3;
      
      private const QUIT:uint = 4;
      
      private const ADJUST:uint = 5;
      
      private const SETAUTOSTART:uint = 6;
      
      public var roomID:int;
      
      private var __teamArr:Vector.<TeamModel> = new Vector.<TeamModel>();
      
      private var _residueHitTimes:int;
      
      private var _isActivity:Boolean = true;
      
      private var _isRobot:Boolean;
      
      private var _settingList:Object;
      
      private var _autoJoinTeamId:int;
      
      public function TeamProxy()
      {
         super(NAME);
      }
      
      public function get autoJoinTeamId() : int
      {
         return this._autoJoinTeamId;
      }
      
      public function set autoJoinTeamId(param1:int) : void
      {
         this._autoJoinTeamId = param1;
      }
      
      public function get _teamArr() : Vector.<TeamModel>
      {
         return this.__teamArr;
      }
      
      public function set _teamArr(param1:Vector.<TeamModel>) : void
      {
         this.__teamArr = param1;
      }
      
      public function get isActivity() : Boolean
      {
         return this._isActivity;
      }
      
      public function set isActivity(param1:Boolean) : void
      {
         this._isActivity = param1;
      }
      
      public function get residueHitTimes() : int
      {
         return this._residueHitTimes;
      }
      
      public function set residueHitTimes(param1:int) : void
      {
         this._residueHitTimes = param1;
      }
      
      public function get settingList() : Object
      {
         return this._settingList;
      }
      
      public function canShout() : Boolean
      {
         return this.roomID != 100001;
      }
      
      public function get teamArr() : Vector.<TeamModel>
      {
         return this._teamArr;
      }
      
      public function create(param1:Object) : void
      {
         var _loc3_:Object = null;
         var _loc4_:MemberModel = null;
         var _loc2_:TeamModel = new TeamModel(param1.autoStart,param1.limitType,param1.guildName,param1.guildId,param1.groupId);
         for each(_loc3_ in param1.members)
         {
            _loc4_ = new MemberModel(_loc3_.uid,_loc3_.uname,_loc3_.level,RolesManager.instance.getSexIsMan(_loc3_.utid) ? 1 : 0,_loc3_.fightForce);
            _loc2_.members.push(_loc4_);
         }
         this._teamArr.push(_loc2_);
      }
      
      private function sortTeams() : void
      {
         var _loc6_:TeamModel = null;
         var _loc1_:int = int(MainData.getInstance().userData.group_id);
         var _loc2_:int = int(MainData.getInstance().userData.guild_id);
         var _loc3_:Vector.<TeamModel> = new Vector.<TeamModel>();
         var _loc4_:Vector.<TeamModel> = new Vector.<TeamModel>();
         var _loc5_:Vector.<TeamModel> = new Vector.<TeamModel>();
         var _loc7_:uint = this._teamArr.length;
         var _loc8_:uint = 0;
         for(; _loc8_ < _loc7_; _loc8_++)
         {
            if(this._teamArr[_loc8_].members[0].uid == MainData.getInstance().userData.uid)
            {
               _loc6_ = this._teamArr[_loc8_];
            }
            else
            {
               if(_loc2_ != 0)
               {
                  if(this._teamArr[_loc8_].guildId == _loc2_)
                  {
                     _loc5_.push(this._teamArr[_loc8_]);
                     continue;
                  }
               }
               if(_loc1_ != 0)
               {
                  if(this._teamArr[_loc8_].groupId == _loc1_)
                  {
                     _loc4_.push(this._teamArr[_loc8_]);
                     continue;
                  }
               }
               _loc3_.push(this._teamArr[_loc8_]);
            }
         }
         this._teamArr.splice(0,this._teamArr.length);
         if(_loc6_)
         {
            this._teamArr.push(_loc6_);
         }
         this._teamArr = this._teamArr.concat(_loc5_).concat(_loc4_).concat(_loc3_);
      }
      
      public function teamUpdate(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:* = undefined;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            _loc3_ = uint(_loc2_[0]);
            _loc4_ = uint(_loc2_[1]);
            _loc5_ = _loc2_[2];
            switch(_loc4_)
            {
               case this.CREATE:
                  this.create(Object(_loc5_));
                  this.sortTeams();
                  facade.sendNotification(NoticeConst.CREATE_TEAM,_loc3_);
                  break;
               case this.DISMISS:
                  this.dismiss(uint(_loc5_));
                  this.sortTeams();
                  facade.sendNotification(NoticeConst.DISMISS_TEAM,_loc3_);
                  break;
               case this.JOIN:
                  this.join(_loc3_,_loc5_);
                  facade.sendNotification(NoticeConst.JOIN_TEAM,{
                     "actor":_loc3_,
                     "teamId":_loc5_.teamId
                  });
                  facade.sendNotification(NoticeConst.CS_TEAM_JOIN_END);
                  break;
               case this.QUIT:
                  this.quit(_loc3_,uint(_loc5_));
                  facade.sendNotification(NoticeConst.QUIT_TEAM,{
                     "actor":_loc3_,
                     "teamId":uint(_loc5_)
                  });
                  break;
               case this.ADJUST:
                  this.adJust(Object(_loc5_).sourceIndex,Object(_loc5_).targetIndex,_loc3_);
                  facade.sendNotification(NoticeConst.ADJUST_TEAM,{"teamId":_loc3_});
                  break;
               case this.SETAUTOSTART:
                  this.setAutoStart(_loc3_,_loc5_);
                  facade.sendNotification(NoticeConst.SETAUTOSTART_TEAM,{
                     "autoStart":_loc5_,
                     "teamId":_loc3_
                  });
            }
         }
      }
      
      public function reBattleResddddddd(param1:SocketDataEvent, param2:Boolean = false, param3:int = -1) : void
      {
         var _loc13_:TeamWarModuleParams = null;
         var _loc14_:String = null;
         var _loc15_:Object = null;
         var _loc16_:ActivityTeamChooserProxy = null;
         var _loc17_:int = 0;
         if(param1.data == "hp")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.42")});
            sendNotification(NoticeConst.BLOOD_OVER);
            return;
         }
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.MOP_ERR);
            return;
         }
         var _loc4_:Boolean = Boolean(param1.data.server.result);
         var _loc5_:String = param1.data.client;
         var _loc6_:Object = param1.data.reward;
         var _loc7_:UserData = MainData.getInstance().userData;
         var _loc8_:BagsData = MainData.getInstance().bagData;
         facade.sendNotification(NoticeConst.SEND_BATTLE_RESUALT,{
            "battleResult":_loc4_,
            "armyId":this.roomID
         });
         var _loc9_:ModuleParams = new ModuleParams(ModuleName.module_Team,ModuleParams.act_Close);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc9_);
         if(this.isActivity && !param2)
         {
            _loc9_ = new ModuleParams(ModuleName.module_ActivityTeamChooserWindow);
            sendNotification(NoticeConst.HANDLE_MODULE,_loc9_);
         }
         if(param2)
         {
            sendNotification(NoticeConst.TEAM_WAR_END_BY_MOPUP,{
               "data":param1.data,
               "roomId":param3
            });
         }
         else
         {
            _loc13_ = new TeamWarModuleParams();
            _loc13_.battleString = _loc5_;
            _loc13_.hid = MainData.getInstance().groupData.roleModle.hid;
            _loc13_.gainItem = _loc6_;
            facade.sendNotification(NoticeConst.ENTER_TEAM_WAR,_loc13_);
            facade.sendNotification(NoticeConst.TEAM_CLOSE_WIN);
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_REBATTLERESAULT,this.reBattleResddddddd);
         var _loc10_:Object = _loc6_.curHp;
         if(MainData.getInstance().groupData.available)
         {
            for(_loc14_ in _loc10_)
            {
               MainData.getInstance().groupData.getHeroDataByHeroID(int(_loc14_)).curHp = int(_loc10_[_loc14_]);
            }
         }
         var _loc11_:* = _loc6_.arrHero;
         var _loc12_:GroupData = MainData.getInstance().groupData;
         if(_loc12_.available)
         {
            for(_loc14_ in _loc11_)
            {
               _loc12_.addExpTo(int(_loc14_),_loc11_[_loc14_].current_exp,_loc11_[_loc14_].current_level);
            }
         }
         if(_loc7_.available)
         {
            _loc7_.belly_num += _loc6_.belly;
            _loc7_.blood_package = _loc6_.bloodPackage;
            _loc7_.cur_execution = _loc6_.execution;
            _loc7_.experience_num += _loc6_.experience;
            _loc7_.prestige_num += _loc6_.prestige;
            _loc7_.fight_cdtime = TimeManager.setTimezoneOffset(_loc6_.cd * 1000).time / 1000;
         }
         if(_loc8_.available)
         {
            _loc15_ = _loc6_.equip.bag;
            if(_loc15_)
            {
               for(_loc14_ in _loc15_)
               {
                  _loc8_.setGridItem(int(_loc14_),ItemFactory.creatItem(_loc15_[_loc14_]));
               }
            }
         }
         if(!_loc4_)
         {
            return;
         }
         _loc16_ = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         if(!_loc16_)
         {
            sendNotification(NoticeConst.ACTIVITY_COPY_STATE,true);
         }
         else if(_loc16_.activityInfoObj is int)
         {
            if(_loc16_.activityInfoObj == -1)
            {
               sendNotification(NoticeConst.ACTIVITY_COPY_STATE,true);
            }
         }
         else
         {
            for(_loc14_ in _loc16_.activityInfoObj)
            {
               _loc17_ += _loc16_.activityInfoObj[_loc14_];
            }
            if(--_loc17_ <= 0)
            {
               sendNotification(NoticeConst.ACTIVITY_COPY_STATE,true);
            }
         }
      }
      
      public function setBloodbag(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data);
         if(MainData.getInstance().userData.available)
         {
            MainData.getInstance().userData.blood_package = _loc2_;
         }
      }
      
      public function dismissSelf() : void
      {
         this.dismiss(this.uid);
      }
      
      public function joinSelf(param1:int) : void
      {
         this.join(this.userData.uid,{
            "teamId":param1,
            "uname":this.userData.uname,
            "level":MainData.getInstance().groupData.roleModle.level,
            "fightforce":MainData.getInstance().groupData.allHeroesfightingCapacity
         });
      }
      
      public function setAutoStartSelf(param1:Boolean) : void
      {
         this.setAutoStart(this.uid,param1);
      }
      
      public function createSelf(param1:Boolean, param2:uint, param3:Boolean = false) : void
      {
         this._isRobot = param3;
         var _loc4_:MemberModel = new MemberModel(MainData.getInstance().userData.uid,MainData.getInstance().userData.uname,MainData.getInstance().groupData.roleModle.level,1,MainData.getInstance().groupData.allHeroesfightingCapacity);
         var _loc5_:TeamModel = new TeamModel(param1,param2,MainData.getInstance().userData.guild_name,MainData.getInstance().userData.guild_id,MainData.getInstance().userData.group_id);
         _loc5_.members.push(_loc4_);
         this._teamArr.push(_loc5_);
         this.sortTeams();
         if(this._isRobot)
         {
            sendNotification(NoticeConst.SC_TEAM_CREATE,"robot");
            this.getSetting();
         }
      }
      
      private function get socket() : BabelTimeSocket
      {
         return BabelTimeSocket.getInstance();
      }
      
      public function getSetting() : void
      {
         this.socket.regCallback(NetConst.RE_COPY_GETINVITESETTING,this.onGetInvaiteSetting);
         var _loc1_:String = this.isActivity ? NetConst.CS_COPY_GETINVITESETTING : NetConst.CS_COPY_GETCOMMONGROUPBATTLEINVITESETTING;
         this.socket.sendMessage(_loc1_,new SocketCallback(NetConst.RE_COPY_GETINVITESETTING));
      }
      
      private function onGetInvaiteSetting(param1:SocketDataEvent) : void
      {
         this.socket.removeCallback(NetConst.RE_COPY_GETINVITESETTING,this.onGetInvaiteSetting);
         this.setSetting(param1.data);
      }
      
      public function setSetting(param1:*, param2:Boolean = false) : void
      {
         var _loc9_:* = undefined;
         var _loc10_:MemberModel = null;
         var _loc11_:* = undefined;
         this._settingList = param1;
         var _loc3_:int = int(MainData.getInstance().userData.uid);
         var _loc4_:Vector.<MemberModel> = this.findTeamMembersByTeamId(_loc3_);
         var _loc5_:int = int(_loc4_.length);
         var _loc6_:* = int(_loc5_ - 1);
         while(_loc6_ >= 0)
         {
            _loc10_ = _loc4_[_loc6_];
            if(_loc10_.uid != _loc3_)
            {
               this.quit(_loc10_.uid,_loc3_);
               sendNotification(NoticeConst.QUIT_TEAM,{
                  "actor":_loc10_.uid,
                  "teamId":_loc3_
               });
            }
            _loc6_--;
         }
         var _loc7_:int = this.roomID == 0 ? int.MAX_VALUE : int(this.getCurrentCopyTeam().maxPlayerNum);
         var _loc8_:int = 0;
         for(_loc9_ in this._settingList)
         {
            _loc11_ = this._settingList[_loc9_];
            _loc11_.teamId = _loc3_;
            this.join(_loc9_,_loc11_);
            sendNotification(NoticeConst.JOIN_TEAM,{
               "actor":_loc9_,
               "teamId":_loc11_.teamId,
               "isRobot":true,
               "bySaveSetting":param2
            });
            if(++_loc8_ == _loc7_ - 1)
            {
               break;
            }
         }
         sendNotification(NoticeConst.RE_COPY_GETINVITESETTING);
      }
      
      public function join(param1:uint, param2:Object) : void
      {
         var _loc3_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param2.teamId);
         _loc3_.push(new MemberModel(param1,param2.uname,param2.level,1,param2.fightForce));
      }
      
      public function dismiss(param1:uint) : void
      {
         var _loc2_:uint = uint(this.findTeamIndexByTeamId(param1));
         this._teamArr.splice(_loc2_,1);
      }
      
      public function quit(param1:uint, param2:uint) : void
      {
         var _loc3_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param2);
         var _loc4_:uint = uint(this.findMemberIndexByUid(param1,_loc3_));
         _loc3_.splice(_loc4_,1);
      }
      
      public function adJust(param1:uint, param2:uint, param3:uint) : void
      {
         var _loc4_:uint = param1;
         var _loc5_:uint = param2;
         var _loc6_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param3);
         _loc6_.splice(_loc5_,0,_loc6_.splice(_loc4_,1)[0]);
      }
      
      public function setAutoStart(param1:uint, param2:Boolean) : void
      {
         this._teamArr[this.findTeamIndexByTeamId(param1)]["autoStart"] = param2;
      }
      
      public function containUser(param1:uint, param2:uint) : Boolean
      {
         var _loc3_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param1);
         return this.findMemberIndexByUid(param2,_loc3_) != -1;
      }
      
      public function isJoinGuild() : Boolean
      {
         return MainData.getInstance().userData.guild_id != 0;
      }
      
      public function findTeamById(param1:int) : TeamModel
      {
         var _loc2_:uint = this._teamArr.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._teamArr[_loc3_].members[0].uid == param1)
            {
               return this._teamArr[_loc3_];
            }
            _loc3_++;
         }
         return null;
      }
      
      private function findMemberIndexByUid(param1:uint, param2:Vector.<MemberModel>) : int
      {
         var _loc3_:uint = param2.length;
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            if(param2[_loc4_].uid == param1)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
      
      private function findTeamIndexByTeamId(param1:uint) : int
      {
         var _loc2_:uint = this._teamArr.length;
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._teamArr[_loc3_].members[0].uid == param1)
            {
               return _loc3_;
            }
            _loc3_++;
         }
         return -1;
      }
      
      public function RegCbAndSendMsgTeamAdJustCommand(param1:uint, param2:uint) : void
      {
         var _loc3_:uint = param1;
         var _loc4_:uint = param2;
         if(this._isRobot)
         {
            this.leaderChange(_loc3_,_loc4_);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ADJUST,this.CallbackTeamAdJustCommand);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ADJUST,new SocketCallback(NetConst.RE_TEAM_ADJUST,[_loc3_,_loc4_]),_loc3_,_loc4_);
         }
      }
      
      private function leaderChange(param1:int, param2:int) : void
      {
         this.adJust(param1,param2,this.uid);
         this.sendNotification(NoticeConst.SC_TEAM_ADJUST,{
            "originIndex":param1,
            "targetIndex":param2
         });
      }
      
      private function CallbackTeamAdJustCommand(param1:SocketDataEvent) : void
      {
         var _loc2_:uint = uint(param1.callbackParames[0]);
         var _loc3_:uint = uint(param1.callbackParames[1]);
         this.leaderChange(_loc2_,_loc3_);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ADJUST,this.CallbackTeamAdJustCommand);
      }
      
      public function RegCbAndSendMsgTeamCreateCommand(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CREATE,this.CallbackTeamCreateCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CREATE,new SocketCallback(NetConst.RE_TEAM_CREATE),param1.roomId,param1.isAutoStart,param1.limitType);
      }
      
      private function CallbackTeamCreateCommand(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            this.createSelf(this.teamMediator.vc.ui.ckbAutoStartPrev.isCheck,uint(this.teamMediator.vc.ui.cbLimit.selectedData.value));
         }
         facade.sendNotification(NoticeConst.SC_TEAM_CREATE,param1.data);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_CREATE,this.CallbackTeamCreateCommand);
      }
      
      protected function get teamMediator() : TeamMediator
      {
         return facade.retrieveMediator(TeamMediator.NAME) as TeamMediator;
      }
      
      public function RegCbAndSendMsgTeamDismissCommand(param1:Object) : void
      {
         var _loc2_:int = -1;
         if(param1)
         {
            _loc2_ = int(param1);
         }
         if(this._isRobot)
         {
            sendNotification(NoticeConst.SC_TEAM_DISMISS,_loc2_);
            this.dismiss(MainData.getInstance().userData.uid);
            this.sortTeams();
            sendNotification(NoticeConst.DISMISS_TEAM,MainData.getInstance().userData.uid);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_DISMISS,this.CallbackTeamDismissCommand);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_DISMISS,new SocketCallback(NetConst.RE_TEAM_DISMISS,[_loc2_]));
         }
      }
      
      private function CallbackTeamDismissCommand(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         facade.sendNotification(NoticeConst.SC_TEAM_DISMISS,_loc2_);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this.CallbackTeamDismissCommand);
      }
      
      public function RegCbAndSendMsgTeamEnterCommand() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ENTER,this.CallbackTeamEnterCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ENTER,new SocketCallback(NetConst.RE_TEAM_ENTER),this.roomID);
      }
      
      private function CallbackTeamEnterCommand(param1:SocketDataEvent) : void
      {
         this.setTeamArrContent(param1.data as Array);
         facade.sendNotification(NoticeConst.SC_TEAM_ENTER);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_UPDATE,this.teamUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_REBATTLERESAULT,this.reBattleResddddddd);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_COPY_GETCURRENTBLOODBAG,this.setBloodbag);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ENTER,this.CallbackTeamEnterCommand);
         if(this.autoJoinTeamId != 0)
         {
            TeamUtil.joinTeam(this.autoJoinTeamId,-1,true);
         }
         this.autoJoinTeamId = 0;
      }
      
      public function RegCbAndSendMsgTeamJoinCommand(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_JOIN,this.CallbackTeamJoinCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_JOIN,new SocketCallback(NetConst.RE_TEAM_JOIN),param1.roomId,param1.teamId);
      }
      
      private function CallbackTeamJoinCommand(param1:SocketDataEvent) : void
      {
         facade.sendNotification(NoticeConst.SC_TEAM_JOIN,param1.data);
         MainData.getInstance().userData.autoJoinTeamLock = false;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_JOIN,this.CallbackTeamJoinCommand);
      }
      
      public function RegCbAndSendMsgTeamKickoutCommand(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_KICKOUT,this.CallbackTeamKickoutCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_KICKOUT,new SocketCallback(NetConst.RE_TEAM_KICKOUT),uint(param1));
      }
      
      private function CallbackTeamKickoutCommand(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this.CallbackTeamKickoutCommand);
      }
      
      public function RegCbAndSendMsgTeamLeaveCommand() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_LEAVE,this.CallbackTeamLeaveCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_LEAVE,new SocketCallback(NetConst.RE_TEAM_LEAVE));
      }
      
      private function CallbackTeamLeaveCommand(param1:SocketDataEvent) : void
      {
         facade.sendNotification(NoticeConst.TEAM_CLOSE_WIN);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_LEAVE,this.CallbackTeamLeaveCommand);
      }
      
      public function RegCbAndSendMsgTeamQuitCommand(param1:Object) : void
      {
         var _loc2_:int = -1;
         if(param1)
         {
            _loc2_ = int(param1);
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_QUIT,this.CallbackTeamQuitCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_QUIT,new SocketCallback(NetConst.RE_TEAM_QUIT,[_loc2_]));
      }
      
      private function CallbackTeamQuitCommand(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         facade.sendNotification(NoticeConst.SC_TEAM_QUIT,_loc2_);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_QUIT,this.CallbackTeamQuitCommand);
      }
      
      public function RegCbAndSendMsgTeamSetAutoSizeCommand(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_SETAUTOSTART,this.CallbackTeamSetAutoSizeCommand);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_SETAUTOSTART,new SocketCallback(NetConst.RE_TEAM_SETAUTOSTART),Boolean(param1));
      }
      
      private function CallbackTeamSetAutoSizeCommand(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_SETAUTOSTART,this.CallbackTeamSetAutoSizeCommand);
      }
      
      public function RegCbAndSendMsgTeamStartCommandByGold() : void
      {
         var proxy:ActivityTeamChooserProxy;
         var maxVip:int;
         var currentVip:* = undefined;
         var allCount:int = 0;
         var needGold:int = 0;
         var len:int = 0;
         var i:int = 0;
         var obj:* = undefined;
         var cur:int = 0;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_startAutoAttackByGold,this.onAutoAttackByGold);
         proxy = facade.retrieveProxy(ActivityTeamChooserProxy.NAME) as ActivityTeamChooserProxy;
         maxVip = int.MAX_VALUE;
         for each(currentVip in XmlManager.vipConfing.vip)
         {
            if(int(currentVip.@canSweep) != 0)
            {
               maxVip = Math.min(int(currentVip.@level),maxVip);
            }
         }
         allCount = 0;
         needGold = 0;
         len = int(proxy.activityInfos.length);
         i = 0;
         while(i < len)
         {
            obj = proxy.activityInfos[i];
            allCount += obj.hitTimes;
            cur = int(XmlManager.copyTeamConf.copy_team.(@id == obj.armyId)[0].@needGold);
            needGold += cur * obj.hitTimes;
            i++;
         }
         if(MainData.getInstance().userData.vip < maxVip)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":StringUtil.substitute(Globalization.getString("teamModule.79"),3)});
            return;
         }
         if(allCount == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.76")});
            return;
         }
         if(needGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("teamModule.77")});
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("teamModule.78"),needGold),function():void
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_COPY_startAutoAttackByGold,new SocketCallback(NetConst.RE_COPY_startAutoAttackByGold,[needGold]));
         },null,0,true);
      }
      
      public function RegCbAndSendMsgTeamStartCommand(param1:Boolean, param2:int = 0) : void
      {
         var _loc3_:Vector.<MemberModel> = null;
         var _loc4_:Array = null;
         var _loc5_:MemberModel = null;
         var _loc6_:String = null;
         if(param1)
         {
            this.roomID = param2;
         }
         if(param1 || this._isRobot)
         {
            _loc3_ = this.findTeamMembersByTeamId(this.uid);
            _loc4_ = [];
            for each(_loc5_ in _loc3_)
            {
               _loc4_.push(_loc5_.uid);
            }
            _loc6_ = this.isActivity ? NetConst.CS_COPY_startAutoAttack : NetConst.CS_COPY_startCommonGroupBattleAutoAttack;
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_COPY_startAutoAttack,this.onAutoAttack);
            BabelTimeSocket.getInstance().sendMessage(_loc6_,new SocketCallback(NetConst.RE_COPY_startAutoAttack,[param1,this.roomID]),_loc4_,this.roomID);
         }
         else
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_START,this.CallbackTeamStartCommand);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_START,new SocketCallback(NetConst.RE_TEAM_START));
         }
      }
      
      private function onAutoAttackByGold(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_startAutoAttackByGold,this.onAutoAttackByGold);
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.TEAM_ATTACK_BY_WINDOW,ModuleParams.act_Open,param1.data);
         sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function CallbackTeamStartCommand(param1:SocketDataEvent) : void
      {
         if(param1.data == "lack_member")
         {
            facade.sendNotification(NoticeConst.SC_TEAM_LACK_MEMBER);
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_START,this.CallbackTeamStartCommand);
      }
      
      private function onAutoAttack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_COPY_startAutoAttack,this.onAutoAttack);
         this.reBattleResddddddd(param1,param1.callbackParames[0] as Boolean,param1.callbackParames[1] as int);
      }
      
      public function get uid() : int
      {
         return MainData.getInstance().userData.uid;
      }
      
      public function get userData() : UserData
      {
         return MainData.getInstance().userData;
      }
      
      public function setTeamArrContent(param1:Array) : void
      {
         var _loc2_:Object = null;
         this._teamArr = this._teamArr || new Vector.<TeamModel>();
         for each(_loc2_ in param1)
         {
            this.create(_loc2_);
         }
      }
      
      public function findTeamMembersByTeamId(param1:uint) : Vector.<MemberModel>
      {
         var _loc2_:Vector.<MemberModel> = null;
         var _loc3_:TeamModel = null;
         for each(_loc3_ in this._teamArr)
         {
            _loc2_ = _loc3_.members;
            if(_loc2_[0].uid == param1)
            {
               break;
            }
         }
         if(!_loc2_)
         {
            throw new Error("there is no team with the teamId");
         }
         return _loc2_;
      }
      
      public function set teamArr(param1:Vector.<TeamModel>) : void
      {
         this._teamArr = param1;
      }
      
      public function getCopyTeamInfoByCopyTeamId(param1:uint) : CopyTeam
      {
         return CopyManager.getCopyTeam(param1);
      }
      
      public function getTeamLeaderInfoByTeamId(param1:uint) : MemberModel
      {
         var _loc2_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param1);
         return _loc2_[0];
      }
      
      public function getMemberNum(param1:uint) : int
      {
         var _loc2_:Vector.<MemberModel> = this.findTeamMembersByTeamId(param1);
         return _loc2_.length;
      }
      
      public function quitSelf(param1:uint) : void
      {
         this.quit(this.uid,param1);
      }
      
      public function getCurrentCopyTeam() : CopyTeam
      {
         return this.getCopyTeamInfoByCopyTeamId(this.roomID);
      }
   }
}

