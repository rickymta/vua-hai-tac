package teamchallengeentermodule.teamchallengeteamoperation.mvc.model
{
   import flash.geom.Point;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.manager.GlobalDataManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.RetState;
   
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_BUY_CHALLENGE_NUM,this._reBuyChallengeNum);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_START,this._reStartSelf);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ABYSSCOPY_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ABYSSCOPY_START,this._start);
      }
      
      private function _removeSocketCallback() : void
      {
         this.leave();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_BUY_CHALLENGE_NUM,this._reBuyChallengeNum);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_START,this._reStartSelf);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ABYSSCOPY_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ABYSSCOPY_START,this._start);
      }
      
      public function buyChallengeNum(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_BUY_CHALLENGE_NUM,new SocketCallback(NetConst.RE_ABYSSCOPY_BUY_CHALLENGE_NUM,[param1]),param1);
      }
      
      private function _reBuyChallengeNum(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         if(param1.data.ret == RetState.OK)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data.needGold);
            _loc2_ = int(param1.callbackParames[0]);
            this._dataProxy.dataVO.purchasedChallengeTimes += _loc2_;
            this._dataProxy.dataVO.challengeRemainderTimes = param1.data.curClgNum;
            this._dataProxy.dataVO.canBuyChallengeTimes -= _loc2_;
            sendNotification(NoticeConst.TEAM_CHALLENGE_CHALLENGE_TIMES_UPDATA);
         }
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ENTER,new SocketCallback(NetConst.RE_TEAM_ENTER),this._dataProxy.dataVO.copyVO.id);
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
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_CREATE,new SocketCallback(NetConst.RE_ABYSSCOPY_CREATE,[param1]),this._dataProxy.dataVO.copyVO.id,false,param1);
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
      
      public function startSelf() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_START,new SocketCallback(NetConst.RE_TEAM_START));
      }
      
      private function _reStartSelf(param1:SocketDataEvent) : void
      {
      }
      
      private function _start(param1:SocketDataEvent) : void
      {
         GameScene.closeScene(GameScene.TOWN);
         GlobalDataManager.instance.heroInfo.townTeamLastPoint = new Point(GlobalDataManager.instance.heroInfo.tx,GlobalDataManager.instance.heroInfo.ty);
         GlobalDataManager.instance.heroInfo.tempMapId = GlobalDataManager.instance.heroInfo.mapid;
         GlobalDataManager.instance.heroInfo.mapid = this._dataProxy.dataVO.copyVO.townID;
         sendNotification(NoticeConst.ENTER_TOWN,GlobalDataManager.instance.heroInfo.mapid);
      }
      
      public function join(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ABYSSCOPY_JOIN,new SocketCallback(NetConst.RE_ABYSSCOPY_JOIN),this._dataProxy.dataVO.copyVO.id,param1);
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
         this._dataProxy.teamUpdate(param1.data as Array);
      }
   }
}

