package attackongeneralsteammodule.mvc.model
{
   import attackongeneralsteammodule.mvc.view.utils.GL;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.RetState;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "attackongeneralsteammodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_SKIP_LEVEL,this._reSkipLevel);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_BUY_RECEIVE,this._reBuyReceive);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_GET_INFO,this._reInfo);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BOATBATTLE_WEEKRANK,this._getInfoRank);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_SKIP_LEVEL_DATA,this._reSkipData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_START,this._startSC);
      }
      
      private function _removeSocketCallback() : void
      {
         this.leave();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_BUY_RECEIVE,this._reSkipLevel);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_BUY_RECEIVE,this._reBuyReceive);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_GET_INFO,this._reInfo);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_CREATE,this._reCreate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_DISMISS,this._reDismiss);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_KICKOUT,this._reKickout);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_ADJUST,this._reSort);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_START,this._reStartCS);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_JOIN,this._reJoin);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_SKIP_LEVEL_DATA,this._reSkipData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_QUIT,this._reQuit);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_TEAM_UPDATE,this._teamUpdate);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_START,this._startSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BOATBATTLE_WEEKRANK,this._getInfoRank);
      }
      
      public function skipLevelData() : void
      {
         var _loc1_:Array = [];
         var _loc2_:* = int(this._dataProxy.dataVO.myTeam.members.length - 1);
         while(_loc2_ > -1)
         {
            _loc1_[_loc1_.length] = this._dataProxy.dataVO.myTeam.members[_loc2_].id;
            _loc2_--;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_SKIP_LEVEL_DATA,new SocketCallback(NetConst.RE_ACKGENERAL_SKIP_LEVEL_DATA),_loc1_);
      }
      
      private function _reSkipData(param1:SocketDataEvent) : void
      {
         if(param1.data.passed)
         {
            this._dataProxy.dataVO.skip = "<p align=\'center\'>" + StringUtil.substitute(GL.SKIP,param1.data.passed,param1.data.passedScore) + "</p>";
            sendNotification(NoticeConst.BLOODY_BATTLE_SKIP);
         }
         else
         {
            this.startCS();
         }
      }
      
      public function skipLevel(param1:int = 2) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_SKIP_LEVEL,new SocketCallback(NetConst.RE_ACKGENERAL_SKIP_LEVEL),param1);
      }
      
      private function _reSkipLevel(param1:SocketDataEvent) : void
      {
         this.startCS();
      }
      
      public function buyReceive(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_BUY_RECEIVE,new SocketCallback(NetConst.RE_ACKGENERAL_BUY_RECEIVE,[param1,param2]),param2);
      }
      
      private function _reBuyReceive(param1:SocketDataEvent) : void
      {
         this._dataProxy.buyReceive(param1.callbackParames[0],param1.callbackParames[1]);
      }
      
      public function info() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_GET_INFO,new SocketCallback(NetConst.RE_ACKGENERAL_GET_INFO));
      }
      
      private function _reInfo(param1:SocketDataEvent) : void
      {
         this._dataProxy.info(param1.data);
         this.enter();
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_ENTER,new SocketCallback(NetConst.RE_TEAM_ENTER),this._dataProxy.dataVO.copyID);
      }
      
      private function _reEnter(param1:SocketDataEvent) : void
      {
         this._dataProxy.enterData(param1.data as Array);
      }
      
      public function getRinkInfo(param1:int = 0, param2:int = 10) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BOATBATTLE_WEEKRANK,new SocketCallback(NetConst.RE_BOATBATTLE_WEEKRANK,[param1,param2]),param1,param2);
      }
      
      private function _getInfoRank(param1:SocketDataEvent) : void
      {
         this._dataProxy.enterRinkData(param1.data);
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
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_CREATE,new SocketCallback(NetConst.RE_ACKGENERAL_CREATE,[param1]),this._dataProxy.dataVO.copyID,false,param1);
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
         var _loc2_:Object = null;
         if(Boolean(param1.data) && !(param1.data is String))
         {
            _loc2_ = param1.data;
            GameScene.enterScene(GameScene.ATTACK_ON_GENERALS_FIGHT_MODULE,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackOnGenerals.49"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function join(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_JOIN,new SocketCallback(NetConst.RE_ACKGENERAL_JOIN),param1);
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

