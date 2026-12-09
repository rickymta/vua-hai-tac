package crossservershipfightmodule.mvc.model
{
   import crossservershipfightmodule.mvc.view.utils.GL;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.data.ModuleData;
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
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "crossservershipfightmodule.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      private var _socket:BabelTimeSocket;
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._socket = BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_BOAT_CHALLENGE);
         this._regSocketCallback();
         super.onRegister();
      }
      
      override public function onRemove() : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_LEAVE,new SocketCallback(NetConst.RE_WORLD_BOAT_LEAVE));
         this._removeSocketCallback();
         this._socket.close();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_GET_ENTER_INFO,this._enteredRE);
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_JOIN,this._joinRE);
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_INSPIRE,this._inspireRE);
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_REMOVE_JOIN_CD,this._removeJoinCDRE);
         this._socket.regCallback(NetConst.RE_WORLD_BOAT_GET_BRID_INFO,this._getBridInfoRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_PEACOCK,this._peacockRE);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_REFRESH,this._refreshSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_FIGHT_RESULT,this._fightResultSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_TOP,this._topSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_FIGHT_WIN,this._fightWinSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_FIGHT_LOSE,this._fightLoseSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_TOUCH_DOWN,this._touchDownSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_END,this._battleEndSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_RECKON,this._reckonSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_SENDMSG,this._sendmsgSC);
         this._socket.regCallback(NetConst.SC_WORLD_BOAT_FIGHT_RET_DATA,this._fightResultDataSC);
         this._socket.regCallback(NetConst.RE_CROSSBOAT_PET_FIGHT,this._petFightRE);
      }
      
      private function _removeSocketCallback() : void
      {
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_GET_ENTER_INFO,this._enteredRE);
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_JOIN,this._joinRE);
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_INSPIRE,this._inspireRE);
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_REMOVE_JOIN_CD,this._removeJoinCDRE);
         this._socket.removeCallback(NetConst.RE_WORLD_BOAT_GET_BRID_INFO,this._getBridInfoRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_PEACOCK,this._peacockRE);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_REFRESH,this._refreshSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_FIGHT_RESULT,this._fightResultSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_TOP,this._topSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_FIGHT_WIN,this._fightWinSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_FIGHT_LOSE,this._fightLoseSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_TOUCH_DOWN,this._touchDownSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_END,this._battleEndSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_RECKON,this._reckonSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_SENDMSG,this._sendmsgSC);
         this._socket.removeCallback(NetConst.SC_WORLD_BOAT_FIGHT_RET_DATA,this._fightResultDataSC);
         this._socket.removeCallback(NetConst.RE_CROSSBOAT_PET_FIGHT,this._petFightRE);
      }
      
      public function enteredCS() : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_GET_ENTER_INFO,new SocketCallback(NetConst.RE_WORLD_BOAT_GET_ENTER_INFO));
      }
      
      private function _enteredRE(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            this._dataProxy.enterData(param1.data.res);
         }
      }
      
      public function joinCS(param1:int, param2:Number, param3:Number) : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_JOIN,new SocketCallback(NetConst.RE_WORLD_BOAT_JOIN,[param2,param3]),param1);
      }
      
      private function _joinRE(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Array = null;
         this._dataProxy.fightVO.serverRespondTime = 0;
         switch(param1.data.ret)
         {
            case RetState.OK:
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_MY_STATE,[1,GL.PORTALS_ENTERED]);
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data.topN);
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[param1.data.reward,true]);
               _loc2_ = GL.PORTALS_ENTER_OK;
               _loc3_ = param1.callbackParames as Array;
               _loc3_[2] = TimeManager.setTimezoneOffset(param1.data.outTime * 1000).time;
               if(!this._dataProxy.fightVO.roleGoOnState)
               {
                  sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_GO_ON_CD,_loc3_);
               }
               break;
            case RetState.FULL:
               _loc2_ = GL.PORTALS_FULL;
               break;
            case RetState.BATTLING:
               _loc2_ = GL.PORTALS_ENTERED;
               this._dataProxy.setNowPortalsState(_loc2_);
               break;
            case RetState.CD_TIME:
               _loc2_ = GL.JOIN_CD_TIP;
               this._dataProxy.fightVO.joinCD = TimeManager.getInstance().getTime() + param1.data.cdtime * 1000;
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_MY_STATE,[2,_loc2_]);
               break;
            case RetState.WAIT_TIME:
               _loc2_ = GL.READY_JOIN_CD_TIP;
               this._dataProxy.fightVO.readyJoinCD = TimeManager.getInstance().getTime() + param1.data.waitTime * 1000;
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_MY_STATE,[3,_loc2_]);
               break;
            case RetState.LACK_HP:
               _loc2_ = GL.PORTALS_LACK_HP;
               break;
            case RetState.ERR:
               _loc2_ = Globalization.getString("worldBoatErr.1");
               this._dataProxy.setNowPortalsState("");
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":0.5,
            "delay":3,
            "queue":true,
            "offsetY":-5
         });
      }
      
      public function inspireCS() : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_INSPIRE,new SocketCallback(NetConst.RE_WORLD_BOAT_INSPIRE));
      }
      
      private function _inspireRE(param1:SocketDataEvent) : void
      {
         var _loc4_:int = 0;
         var _loc2_:String = "";
         var _loc3_:Object = {};
         switch(param1.data.ret)
         {
            case RetState.OK:
               if(this._dataProxy.fightVO.encourageFreeTimes > 0)
               {
                  --this._dataProxy.fightVO.encourageFreeTimes;
               }
               else
               {
                  _loc3_.moduleGold = -param1.data.res.cost;
                  _loc2_ = StringUtil.substitute(GL.ENCOURAGE_OK_GOLD,param1.data.res.cost);
               }
               _loc4_ = int(param1.data.res.attackLevel) - this._dataProxy.fightVO.attackLevel;
               if(_loc4_ > 0)
               {
                  _loc2_ += GL.ATTACK_LEVEL + ": +" + _loc4_ * this._dataProxy.fightVO.encourageAdd[0];
                  _loc3_.attackLevel = _loc4_;
               }
               _loc4_ = int(param1.data.res.defendLevel) - this._dataProxy.fightVO.defendLevel;
               if(_loc4_ > 0)
               {
                  _loc2_ += GL.DEFEND_LEVEL + ": +" + _loc4_ * this._dataProxy.fightVO.encourageAdd[1];
                  _loc3_.defendLevel = _loc4_;
               }
               _loc4_ = int(param1.data.res.addHp) - this._dataProxy.fightVO.hpValue;
               if(_loc4_ > 0)
               {
                  _loc2_ += GL.HP_LEVEL + ": +" + _loc4_;
                  _loc3_.hp = _loc4_;
               }
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[_loc3_,false]);
               break;
            case RetState.FULL:
               _loc2_ = GL.ENCOURAGE_FAIL_LIMIT;
               break;
            case RetState.NO_INSPIRE:
               _loc3_.moduleGold = -param1.data.res.cost;
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[_loc3_,false]);
               _loc2_ = "<font color=\'#F13F53\'>" + StringUtil.substitute(GL.ENCOURAGE_FAIL,param1.data.res.cost) + "</font>";
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ENCOURAGE_CD,0);
               break;
            case RetState.CD_TIME:
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ENCOURAGE_CD,TimeManager.getInstance().getTime() + param1.data.res * 1000);
         }
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTACK_DEFENCE_HP);
         if(_loc2_ != "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":0.5,
               "delay":3,
               "queue":true,
               "offsetY":-5
            });
         }
      }
      
      public function removeJoinCDCS() : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_REMOVE_JOIN_CD,new SocketCallback(NetConst.RE_WORLD_BOAT_REMOVE_JOIN_CD));
      }
      
      private function _removeJoinCDRE(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == RetState.OK)
         {
            if(param1.data.res)
            {
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[{"moduleGold":-param1.data.res},false]);
               ++this._dataProxy.fightVO.removeJoinCDTimes;
               sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_REMOVE_JOIN_CD_OK);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":GL.CD_END_TIP,
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "runTime":0.5,
                  "delay":3,
                  "queue":true,
                  "offsetY":-5
               });
            }
         }
      }
      
      public function getBridInfoCS(param1:int) : void
      {
         this._socket.sendMessage(NetConst.CS_WORLD_BOAT_GET_BRID_INFO,new SocketCallback(NetConst.RE_WORLD_BOAT_GET_BRID_INFO),param1);
      }
      
      private function _getBridInfoRE(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         _loc2_.myID = this._dataProxy.fightVO.myID;
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_DETAIL_REPORT,_loc2_);
      }
      
      public function peacockCS() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_PEACOCK,new SocketCallback(NetConst.RE_WORLD_BOAT_PEACOCK));
      }
      
      private function _peacockRE(param1:SocketDataEvent) : void
      {
      }
      
      private function _refreshSC(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data.field;
         if(Boolean(_loc2_.touchdown) && Boolean(_loc2_.touchdown.length))
         {
            sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_DELETE,[0,_loc2_.touchdown]);
         }
         if(Boolean(_loc2_.leave) && Boolean(_loc2_.leave.length))
         {
            sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_DELETE,[1,_loc2_.leave]);
         }
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_REFRESH,_loc2_);
      }
      
      private function _fightResultSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_REPORT,param1.data);
         if(param1.data.nep_uuid == 0)
         {
            sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_DELETE,[2,[param1.data.loserId],[param1.data.winnerId,param1.data.winStreak]]);
         }
         else if(param1.data.winnerId == param1.data.nep_uuid)
         {
            sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ROLE_DELETE,[2,[param1.data.loserId],[param1.data.winnerId,param1.data.winStreak]]);
         }
      }
      
      private function _fightResultDataSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.WORLD_BOAT_DATA_UPDATA,param1.data);
      }
      
      private function _topSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data);
      }
      
      private function _fightWinSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data.topN);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[param1.data.reward,true]);
         if(param1.data.reward.plunderScore)
         {
            this._plunderScore(true,param1.data.extra.loserName,param1.data.reward.plunderScore);
         }
      }
      
      private function _fightLoseSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data.topN);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[param1.data.reward,true]);
         if(param1.data.reward.plunderScore)
         {
            this._plunderScore(false,param1.data.extra.winnerName,param1.data.reward.plunderScore);
         }
         var _loc2_:Object = {};
         if(param1.data.reward.reward_score)
         {
            _loc2_.score = param1.data.reward.reward_score;
         }
         if(param1.data.reward.reward_honour)
         {
            _loc2_.honour = param1.data.reward.reward_honour;
         }
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[_loc2_,true]);
      }
      
      private function _touchDownSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data.topN);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_ATTR,[param1.data.reward,true]);
      }
      
      private function _battleEndSC(param1:SocketDataEvent) : void
      {
         this._dataProxy.setNowPortalsState(null);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_END);
      }
      
      private function _reckonSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_TOP,param1.data.topN);
         sendNotification(NoticeConst.CROSS_SERVER_SHIP_FIGHT_CLEARING,param1.data);
      }
      
      private function _sendmsgSC(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_WORLD_BOAT_SENDMSG_MAIN);
      }
      
      private function _plunderScore(param1:Boolean, param2:String, param3:String) : void
      {
         var _loc4_:String = null;
         var _loc5_:TextFormat = TextFormatLib.format_0x00FF00_14px;
         if(param1)
         {
            _loc4_ = StringUtil.substitute(GL.MY_GET_POINTS,param2,param3);
         }
         else
         {
            _loc4_ = "<font color=\'#F13F53\'>" + StringUtil.substitute(GL.MY_LOST_POINTS,param2,param3) + "</font>";
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc4_,
            "textFormat":_loc5_,
            "runTime":0.5,
            "delay":3,
            "queue":true,
            "offsetY":-5
         });
      }
      
      public function inGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_BANKIN,this.getInGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_BANKIN,new SocketCallback(NetConst.RE_WORLD_BOAT_BANKIN,[param1]),param1);
      }
      
      private function getInGoldHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_BANKIN,this.getInGoldHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data != null)
         {
            if(param1.data.success)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.17"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px,
                  "runTime":2
               });
               ModuleData.crossServerShipFightGold += _loc2_;
               sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
            }
         }
      }
      
      public function petJoinFight(param1:int, param2:int, param3:int, param4:int) : void
      {
         this._socket.sendMessage(NetConst.CS_CROSSBOAT_PET_FIGHT,new SocketCallback(NetConst.RE_CROSSBOAT_PET_FIGHT,[param4]),param1,param2,param3);
      }
      
      private function _petFightRE(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data != null)
         {
            if(param1.data.ret == RetState.OK)
            {
               ModuleData.crossServerShipFightGold = param1.data.cur_gold;
               sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
               this._dataProxy.fightVO.petFreeCount = param1.data.nepFree_count;
               this._dataProxy.fightVO.petFightCD = param1.data.nep_fight_cd * 1000;
            }
            else if(param1.data.err == "target_not_exist")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatPetFight.4"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
            else if(param1.data.err == "battling")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatPetFight.5"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
            }
         }
      }
   }
}

