package attackongeneralsfightmodule.mvc.model
{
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
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "attackongeneralsfightmodule.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      private var escState:int;
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_NEXT_ROUND,this._reNextRound);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_RECIVE_POINT,this._reRecivePoint);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_AGAIN,this._reFightAgain);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_GET_ENTER_INFO,this._reEntered);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_KILL,this._reKill);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACKGENERAL_JOIN_BATTLE,this._reJoin);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_FORMATION_CHANGE,this._formationChangeSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_LEAVE,this._leaveSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_START,this._startSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_KILL,this._killSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_REFRESH,this._refreshSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_FIGHT_RESULT,this._fightResultSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_SCORE,this._scoreSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_BATTLE_END,this._battleEndSC);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_ACKGENERAL_FIGHT_END,this._leaveSC);
      }
      
      private function _removeSocketCallback() : void
      {
         this.quit();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_NEXT_ROUND,this._reNextRound);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_RECIVE_POINT,this._reRecivePoint);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_AGAIN,this._reFightAgain);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_GET_ENTER_INFO,this._reEntered);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_KILL,this._reKill);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACKGENERAL_JOIN_BATTLE,this._reJoin);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_FORMATION_CHANGE,this._formationChangeSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_LEAVE,this._leaveSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_START,this._startSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_KILL,this._killSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_REFRESH,this._refreshSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_FIGHT_RESULT,this._fightResultSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_SCORE,this._scoreSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_BATTLE_END,this._battleEndSC);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_ACKGENERAL_FIGHT_END,this._leaveSC);
      }
      
      public function quit(param1:int = 2) : void
      {
         if(param1 == 2 && this.escState == 3)
         {
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_QUIT,new SocketCallback(NetConst.RE_ACKGENERAL_QUIT),param1);
      }
      
      public function nextRound() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_NEXT_ROUND,new SocketCallback(NetConst.RE_ACKGENERAL_NEXT_ROUND),this._dataProxy.fightVO.battleID);
      }
      
      private function _reNextRound(param1:SocketDataEvent) : void
      {
      }
      
      public function recivePoint() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_RECIVE_POINT,new SocketCallback(NetConst.RE_ACKGENERAL_RECIVE_POINT),this._dataProxy.fightVO.battleID);
      }
      
      private function _reRecivePoint(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":StringUtil.substitute(Globalization.getString("AttackOnGenerals.21"),this._dataProxy.fightVO.totalScore),
            "textFormat":TextFormatLib.format_0x00FF00_16px
         });
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_QUIT);
      }
      
      public function buyReceive(param1:int, param2:int = 1) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_BUY_RECEIVE,new SocketCallback(NetConst.RE_ACKGENERAL_BUY_RECEIVE,[param1,param2]),param2);
      }
      
      public function fightAgain(param1:int = 0) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_AGAIN,new SocketCallback(NetConst.RE_ACKGENERAL_AGAIN,[param1]),this._dataProxy.fightVO.battleID);
      }
      
      private function _reFightAgain(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         if(_loc2_)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
         }
      }
      
      public function entered() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_GET_ENTER_INFO,new SocketCallback(NetConst.RE_ACKGENERAL_GET_ENTER_INFO),this._dataProxy.fightVO.battleID);
      }
      
      private function _reEntered(param1:SocketDataEvent) : void
      {
         this._dataProxy.enterData(param1.data.res);
      }
      
      public function kill(param1:int, param2:int, param3:int = 0) : void
      {
         if(this._dataProxy.fightVO.fightState)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_KILL,new SocketCallback(NetConst.RE_ACKGENERAL_KILL,[param1,param2]),this._dataProxy.fightVO.battleID,param2,param3);
         }
      }
      
      private function _reKill(param1:SocketDataEvent) : void
      {
         this._dataProxy.secKill(param1.callbackParames[0],param1.callbackParames[1]);
      }
      
      public function join(param1:int) : void
      {
         if(this._dataProxy.fightVO.fightState)
         {
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACKGENERAL_JOIN_BATTLE,new SocketCallback(NetConst.RE_ACKGENERAL_JOIN_BATTLE,[this._dataProxy.fightVO.selectedSquad]),this._dataProxy.fightVO.battleID,param1,this._dataProxy.fightVO.selectedSquad + 1);
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_SQUAD_CD,[true,this._dataProxy.fightVO.selectedSquad]);
         }
      }
      
      private function _reJoin(param1:SocketDataEvent) : void
      {
         if(param1.data == null || !(param1.data is Number))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":"<font size=\'14\' color=\'#ff0000\'>" + Globalization.getString("AttackOnGenerals.32") + "</font>",
               "textFormat":TextFormatLib.format_0x00FF00_16px
            });
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_SQUAD_CD,[false,param1.callbackParames[0]]);
         }
      }
      
      private function _formationChangeSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.updateSquad(param1.data.uid,param1.data.formation);
      }
      
      private function _leaveSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_LEAVE,param1.data);
      }
      
      private function _startSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.initData(param1.data);
         this.entered();
      }
      
      private function _killSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE,[2,param1.data.arrId]);
      }
      
      private function _refreshSC(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data.field;
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_REFRESH,_loc2_);
         if(Boolean(_loc2_.touchdown) && Boolean(_loc2_.touchdown.length))
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE,[0,_loc2_.touchdown]);
         }
         if(Boolean(_loc2_.leave) && Boolean(_loc2_.leave.length))
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE,[1,_loc2_.leave]);
         }
         if(param1.data.attacker != null && Boolean(param1.data.attacker.hp))
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_HP,[param1.data.attacker.hp,true]);
         }
         if(param1.data.defender != null && Boolean(param1.data.defender.hp))
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_HP,[param1.data.defender.hp,false]);
         }
      }
      
      private function _fightResultSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.report(param1.data.brid,param1.data.winId,param1.data.loseId);
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_ROLE_DELETE,[2,[param1.data.loseId]]);
      }
      
      private function _scoreSC(param1:SocketDataEvent) : void
      {
         if(this._dataProxy.fightVO.fightState)
         {
            this._dataProxy.score(param1.data);
         }
      }
      
      private function _battleEndSC(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:String = null;
         var _loc4_:* = 0;
         this._dataProxy.fightVO.firstFight = false;
         this._dataProxy.fightVO.fightState = false;
         this.escState = param1.data.state;
         if(param1.data.point)
         {
            for(_loc3_ in param1.data.point)
            {
               _loc2_ = int(this._dataProxy.fightVO.membersIndex[String(_loc3_)]);
               this._dataProxy.fightVO.members[_loc2_].score = param1.data.point[_loc3_];
            }
            this._dataProxy.fightVO.totalScore = 0;
            _loc4_ = int(this._dataProxy.fightVO.members.length - 1);
            while(_loc4_ > -1)
            {
               this._dataProxy.fightVO.totalScore += this._dataProxy.fightVO.members[_loc4_].score;
               _loc4_--;
            }
         }
         if(param1.data.state == 1 || param1.data.state == 3)
         {
            ++this._dataProxy.fightVO.winNum;
            if(param1.data.state == 1)
            {
               this.nextRound();
            }
            if(param1.data.hp == 1)
            {
               sendNotification(NoticeConst.ATTACK_ON_GENERALS_HP,[0,false]);
            }
         }
         else if(param1.data.hp == 1)
         {
            sendNotification(NoticeConst.ATTACK_ON_GENERALS_HP,[0,true]);
         }
         sendNotification(NoticeConst.ATTACK_ON_GENERALS_END,param1.data.state);
      }
   }
}

