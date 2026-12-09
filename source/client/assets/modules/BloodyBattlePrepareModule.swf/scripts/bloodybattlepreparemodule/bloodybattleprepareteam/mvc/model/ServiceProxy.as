package bloodybattlepreparemodule.bloodybattleprepareteam.mvc.model
{
   import bloodybattlepreparemodule.vo.MemberVO;
   import bloodybattlepreparemodule.vo.TeamVO;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.RetState;
   import util.openModule;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "teamchallengeentermodule.teamchallengeteamoperation.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_BUY_RECEIVE,this._reBuyReceive);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_GET_INFO,this._reInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_BLOOD_START,this._startSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLOOD_AUTORECEIVESCORE,this.getAllPrizeHandler);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_BUY_RECEIVE,this._reBuyReceive);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_GET_INFO,this._reInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_BLOOD_START,this._startSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLOOD_AUTORECEIVESCORE,this.getAllPrizeHandler);
      }
      
      public function buyReceive(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_BUY_RECEIVE,new SocketCallback(NetConst.RE_BLOOD_BUY_RECEIVE,[param1]),param1);
      }
      
      private function _reBuyReceive(param1:SocketDataEvent) : void
      {
         if(param1.error == RetState.OK)
         {
            this._dataProxy.buyReceive(param1.data.cost_gold,param1.callbackParames[0]);
         }
      }
      
      public function info() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_GET_INFO,new SocketCallback(NetConst.RE_BLOOD_GET_INFO));
      }
      
      private function _reInfo(param1:SocketDataEvent) : void
      {
         if(param1.error == RetState.OK)
         {
            this._dataProxy.info(param1.data);
            this.enter();
         }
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
      
      public function create(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_CREATE,new SocketCallback(NetConst.RE_BLOOD_CREATE,[param1]),this._dataProxy.dataVO.copyID,false,param1);
      }
      
      private function _reCreate(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.data == RetState.OK)
         {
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
               }]
            };
            this._dataProxy.addTeamVO(_loc2_);
         }
      }
      
      public function dismiss() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_DISMISS,new SocketCallback(NetConst.RE_TEAM_DISMISS));
      }
      
      private function _reDismiss(param1:SocketDataEvent) : void
      {
         this._dataProxy.deleteTeamVO(this._dataProxy.dataVO.myTeam.id);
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
         var _loc2_:int = 0;
         var _loc5_:MemberVO = null;
         var _loc6_:Object = null;
         var _loc7_:MemberVO = null;
         var _loc3_:int = int(MainData.getInstance().userData.uid);
         var _loc4_:TeamVO = new TeamVO();
         _loc4_.id = param1.data.teamid;
         _loc4_.members = new Vector.<MemberVO>();
         for each(_loc6_ in param1.data.users)
         {
            _loc5_ = new MemberVO();
            _loc5_.id = _loc6_.uid;
            _loc5_.name = _loc6_.uname;
            _loc5_.isSelf = Boolean(_loc5_.id == _loc3_);
            if(_loc5_.id == _loc4_.id)
            {
               _loc5_.type = 0;
               _loc2_ = int(_loc4_.members.length);
            }
            else
            {
               _loc5_.type = -1;
            }
            _loc4_.members[_loc4_.members.length] = _loc5_;
         }
         _loc7_ = _loc4_.members.splice(_loc2_,1)[0];
         _loc4_.members.unshift(_loc7_);
         if(_loc4_.members.length == 1)
         {
            _loc4_.lastHids = this._dataProxy.dataVO.hidsSingle;
         }
         else
         {
            _loc4_.lastHids = this._dataProxy.dataVO.hidsMutil;
         }
         openModule(ModuleName.BLOODY_BATTLE_PREPARE_DEPLOY_MODULE,true,_loc4_);
      }
      
      public function getAllPrize() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_AUTORECEIVESCORE,new SocketCallback(NetConst.RE_BLOOD_AUTORECEIVESCORE));
      }
      
      private function getAllPrizeHandler(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this._dataProxy.dataVO.receiveRemainderTimes = param1.data.receive_count;
            sendNotification(NoticeConst.BLOODY_BATTLE_HAD_STARS_UPDATE,int(param1.data.cur_star));
            sendNotification(NoticeConst.BLOODY_BATTLE_BUY_RECEIVE);
         }
      }
      
      public function join(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLOOD_JOIN,new SocketCallback(NetConst.RE_BLOOD_JOIN),param1);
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

