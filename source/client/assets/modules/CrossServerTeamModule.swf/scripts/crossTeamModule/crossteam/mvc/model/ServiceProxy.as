package crossTeamModule.crossteam.mvc.model
{
   import crossTeamModule.vo.MemberVO;
   import crossTeamModule.vo.TeamVO;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.RetState;
   import util.openModule;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "crossTeamModule.crossteam.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_LEAVE,this._createLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSSTEAM_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CHALLENGE_EXIT,this._reworldTeamdismiss);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_CROSSTEAM_START,this._startSC);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_LEAVE,this._createLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSSTEAM_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_CHALLENGE_EXIT,this._reworldTeamdismiss);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_CROSSTEAM_START,this._startSC);
      }
      
      public function createLeave() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_LEAVE,new SocketCallback(NetConst.RE_CROSSTEAM_LEAVE));
      }
      
      private function _createLeave(param1:SocketDataEvent) : void
      {
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ENTER,new SocketCallback(NetConst.RE_TEAM_ENTER),this._dataProxy.dataVO.copyID);
      }
      
      private function _reEnter(param1:SocketDataEvent) : void
      {
         this._dataProxy.enterData(param1.data as Array);
      }
      
      public function leave() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_LEAVE,new SocketCallback(NetConst.RE_TEAM_LEAVE));
      }
      
      private function _reLeave(param1:SocketDataEvent) : void
      {
      }
      
      public function create(param1:int, param2:String) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_CREATE,new SocketCallback(NetConst.RE_CROSSTEAM_CREATE,[param1,param2]),this._dataProxy.dataVO.copyID,false,param1,param2);
      }
      
      private function _reCreate(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.data == RetState.OK)
         {
            MainData.getInstance().teamChallengeData.isJoin = true;
            _loc2_ = {
               "limitType":param1.callbackParames[0],
               "guildName":MainData.getInstance().userData.guild_name,
               "guildId":MainData.getInstance().userData.guild_id,
               "groupId":MainData.getInstance().userData.group_id,
               "members":[{
                  "uid":MainData.getInstance().userData.uid,
                  "uname":MainData.getInstance().userData.uname,
                  "level":MainData.getInstance().groupData.roleModle.level,
                  "fightForce":MainData.getInstance().groupData.allHeroesfightingCapacity
               }],
               "crossteamname":param1.callbackParames[1]
            };
            this._dataProxy.addTeamVO(_loc2_);
         }
         else if(param1.data.error == "1")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.11"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.error == "2")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.12"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
         else if(param1.data.error == "3")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("crossServerTeam.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function dismiss() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_DISMISS,new SocketCallback(NetConst.RE_TEAM_DISMISS));
      }
      
      private function _reDismiss(param1:SocketDataEvent) : void
      {
         this._dataProxy.deleteTeamVO(this._dataProxy.dataVO.myTeam.id);
         MainData.getInstance().teamChallengeData.isJoin = false;
         this.worldTeamdismiss();
      }
      
      public function worldTeamdismiss() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CHALLENGE_EXIT,new SocketCallback(NetConst.RE_TEAM_CHALLENGE_EXIT));
      }
      
      private function _reworldTeamdismiss(param1:SocketDataEvent) : void
      {
      }
      
      public function kickout(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_KICKOUT,new SocketCallback(NetConst.RE_TEAM_KICKOUT),param1);
      }
      
      private function _reKickout(param1:SocketDataEvent) : void
      {
      }
      
      public function sort(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ADJUST,new SocketCallback(NetConst.RE_TEAM_ADJUST,[param1,param2]),param1,param2);
      }
      
      private function _reSort(param1:SocketDataEvent) : void
      {
      }
      
      public function startCS() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_START,new SocketCallback(NetConst.RE_TEAM_START));
      }
      
      private function _reStartCS(param1:SocketDataEvent) : void
      {
      }
      
      private function _startSC(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc6_:MemberVO = null;
         var _loc7_:Object = null;
         var _loc8_:MemberVO = null;
         var _loc2_:Array = [];
         var _loc4_:int = int(MainData.getInstance().userData.uid);
         var _loc5_:TeamVO = new TeamVO();
         _loc5_.id = param1.data.teamid;
         _loc5_.members = new Vector.<MemberVO>();
         for each(_loc7_ in param1.data.users)
         {
            _loc6_ = new MemberVO();
            _loc6_.id = _loc7_.uid;
            _loc6_.name = _loc7_.uname;
            _loc6_.isSelf = Boolean(_loc6_.id == _loc4_);
            if(_loc6_.id == _loc5_.id)
            {
               _loc6_.type = 0;
               _loc3_ = int(_loc5_.members.length);
            }
            else
            {
               _loc6_.type = -1;
            }
            _loc5_.members[_loc5_.members.length] = _loc6_;
         }
         _loc8_ = _loc5_.members.splice(_loc3_,1)[0];
         _loc5_.members.unshift(_loc8_);
         if(_loc5_.members.length == 1)
         {
            _loc5_.lastHids = this._dataProxy.dataVO.hidsSingle;
         }
         else
         {
            if(this._dataProxy.dataVO.hidsMutil == null)
            {
               this._dataProxy.dataVO.hidsMutil = [];
            }
            _loc5_.lastHids = this._dataProxy.dataVO.hidsMutil;
         }
         sendNotification(NoticeConst.HAVE_TEAM_CLOSEWINDOW);
         openModule(ModuleName.CROSS_SERVER_DEPLOYCOMP_MODULE,true,_loc5_,true);
      }
      
      public function join(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSSTEAM_JOIN,new SocketCallback(NetConst.RE_CROSSTEAM_JOIN),param1);
      }
      
      private function _reJoin(param1:SocketDataEvent) : void
      {
      }
      
      public function quit() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_QUIT,new SocketCallback(NetConst.RE_TEAM_QUIT));
      }
      
      private function _reQuit(param1:SocketDataEvent) : void
      {
      }
      
      private function _teamUpdate(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.data[1]);
         if(_loc2_ != 1 && this._dataProxy.dataVO.teams == null)
         {
            return;
         }
         this._dataProxy.teamUpdate(param1.data as Array);
      }
   }
}

