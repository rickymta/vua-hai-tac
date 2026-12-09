package game.modules.groupwar.warinfo.model
{
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.modules.groupwar.utils.GL;
   import game.modules.groupwar.warinfo.model.vo.ClearingVO;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.RetState;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "game.modules.groupwar.warinfo.model.ServiceProxy";
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.top,this._top);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.fightWin,this._fightWin);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.fightLose,this._fightLose);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.touchDown,this._touchDown);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.battleEnd,this._battleEnd);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.reInspire,this._reInspire);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.reRemoveJoinCD,this._reRemoveJoinCD);
         BabelTimeSocket.getInstance().regCallback(this._dataProxy.noteVO.reckon,this._reckon);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().sendMessage(this._dataProxy.noteVO.leave,new SocketCallback(this._dataProxy.noteVO.reLeave),this._dataProxy.infoVO.battleID);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.top,this._top);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.fightWin,this._fightWin);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.fightLose,this._fightLose);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.touchDown,this._touchDown);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.battleEnd,this._battleEnd);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.reInspire,this._reInspire);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.reRemoveJoinCD,this._reRemoveJoinCD);
         BabelTimeSocket.getInstance().removeCallback(this._dataProxy.noteVO.reckon,this._reckon);
      }
      
      private function _top(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.GROUP_WAR_TOP,param1.data);
      }
      
      private function _fightWin(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.GROUP_WAR_TOP,param1.data.topN);
         sendNotification(NoticeConst.GROUP_WAR_ATTR,[param1.data.reward,true]);
         if(param1.data.reward.plunderScore)
         {
            this._plunderScore(true,param1.data.extra.loserName,param1.data.reward.plunderScore);
         }
      }
      
      private function _fightLose(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.GROUP_WAR_TOP,param1.data.topN);
         sendNotification(NoticeConst.GROUP_WAR_ATTR,[param1.data.reward,true]);
         if(param1.data.reward.plunderScore)
         {
            this._plunderScore(false,param1.data.extra.winnerName,param1.data.reward.plunderScore);
         }
      }
      
      private function _touchDown(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.GROUP_WAR_TOP,param1.data.topN);
         sendNotification(NoticeConst.GROUP_WAR_ATTR,[param1.data.reward,true]);
      }
      
      private function _battleEnd(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.GROUP_WAR_PORTAL_STATE,null);
         sendNotification(NoticeConst.GROUP_WAR_END);
      }
      
      private function _reckon(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:ClearingVO = new ClearingVO();
         for(_loc3_ in param1.data)
         {
            _loc2_[_loc3_] = param1.data[_loc3_];
         }
         _loc2_.isAttack = this._dataProxy.userVO.isAttack;
         _loc2_.isGroupA = this._dataProxy.userVO.isGroupA;
         this._dataProxy.infoVO.roundEnd = Boolean(_loc2_.roundEnd);
         if(_loc2_.roundEnd)
         {
            if(_loc2_.score)
            {
               this._rankReward(_loc2_);
            }
            if(_loc2_.winGroup == this._dataProxy.userVO.groupId)
            {
               _loc2_.state = 1;
               if(_loc2_.score)
               {
                  this._winReward(_loc2_);
               }
            }
            else if(_loc2_.winGroup)
            {
               _loc2_.state = 2;
            }
            else
            {
               _loc2_.state = 0;
            }
            this._dataProxy.userVO.honour += _loc2_.honour;
         }
         sendNotification(NoticeConst.GROUP_WAR_CLEARING,_loc2_);
      }
      
      private function _rankReward(param1:ClearingVO) : void
      {
         var _loc2_:Vector.<String> = null;
         var _loc4_:* = 0;
         var _loc5_:* = 0;
         var _loc3_:int = this._dataProxy.infoVO.rankRewardConfig.length - 1;
         var _loc6_:Array = [];
         var _loc7_:Array = [];
         if(param1.rank)
         {
            _loc4_ = _loc3_;
            while(_loc4_ > -1)
            {
               if(int(this._dataProxy.infoVO.rankRewardConfig[_loc4_][0]) == param1.rank)
               {
                  _loc2_ = this._dataProxy.infoVO.rankRewardConfig[_loc4_];
                  break;
               }
               _loc2_ = this._dataProxy.infoVO.rankRewardConfig[_loc3_];
               _loc4_--;
            }
            param1.belly = int(_loc2_[1]) * MainData.getInstance().groupData.roleModle.level;
            param1.experience = int(_loc2_[2]);
            param1.gold = Number(_loc2_[3]);
            param1.prestige = int(_loc2_[4]);
            param1.execution = int(_loc2_[5]);
            if(_loc2_[6] != "")
            {
               _loc7_ = _loc2_[6].split(TextStyle.CHAR_COMMA);
               _loc5_ = int(_loc7_.length - 1);
               while(_loc5_ > -1)
               {
                  _loc6_ = String(_loc7_[_loc5_]).split(TextStyle.CHAR_VERTICAL_BARS);
                  _loc7_[_loc5_] = _loc6_;
                  _loc5_--;
               }
               param1.items = _loc7_;
            }
            param1.honour = int(_loc2_[7]);
         }
      }
      
      private function _winReward(param1:ClearingVO) : void
      {
         var _loc2_:int = 0;
         if(param1.isGroupA)
         {
            _loc2_ = param1.resource1;
         }
         else
         {
            _loc2_ = param1.resource2;
         }
         param1.belly += this._dataProxy.infoVO.winBelly * MainData.getInstance().groupData.roleModle.level;
         param1.honour += this._dataProxy.infoVO.winHonor;
      }
      
      private function _finalReward(param1:int, param2:int) : int
      {
         var _loc3_:int = this._dataProxy.infoVO.maxResource / 2;
         return Math.floor(param1 * (1 + Math.min(this._dataProxy.infoVO.resourceRewardMax,Math.max((param2 / _loc3_ - 1) * this._dataProxy.infoVO.resourceRewardMax,this._dataProxy.infoVO.resourceRewardMin)) / 10000));
      }
      
      public function inspire(param1:Boolean) : void
      {
         BabelTimeSocket.getInstance().sendMessage(this._dataProxy.noteVO.inspire,new SocketCallback(this._dataProxy.noteVO.reInspire,[param1]),param1);
      }
      
      private function _reInspire(param1:SocketDataEvent) : void
      {
         var _loc2_:Boolean = Boolean(param1.callbackParames[0]);
         var _loc3_:String = "";
         switch(param1.data.ret)
         {
            case RetState.OK:
               if(_loc2_)
               {
                  sendNotification(NoticeConst.GROUP_WAR_ATTR,[{"gold":-param1.data.res.cost},false]);
                  _loc3_ = StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_OK_GOLD),param1.data.res.cost);
               }
               else
               {
                  sendNotification(NoticeConst.GROUP_WAR_ATTR,[{"experience":-param1.data.res.cost},false]);
                  _loc3_ = StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_OK_EXP),param1.data.res.cost);
                  sendNotification(NoticeConst.GROUP_WAR_ENCOURAGE_CD,0);
               }
               if(this._dataProxy.userVO.attackLevel != int(param1.data.res.attackLevel))
               {
                  _loc3_ += StringUtil.substitute(Globalization.getString(GL.ATTACK_LV_ADD),"1");
                  this._dataProxy.userVO.attackLevel = int(param1.data.res.attackLevel);
               }
               if(this._dataProxy.userVO.defendLevel != int(param1.data.res.defendLevel))
               {
                  _loc3_ += StringUtil.substitute(Globalization.getString(GL.DEFENCE_LV_ADD),"1");
                  this._dataProxy.userVO.defendLevel = int(param1.data.res.defendLevel);
               }
               sendNotification(NoticeConst.GROUP_WAR_ATTACK_DEFENCE);
               break;
            case RetState.FULL:
               _loc3_ = Globalization.getString(GL.ENCOURAGE_FAIL_LIMIT);
               break;
            case RetState.NO_INSPIRE:
               sendNotification(NoticeConst.GROUP_WAR_ATTR,[{"experience":-param1.data.res.cost},false]);
               _loc3_ = "<font color=\'#F13F53\'>" + StringUtil.substitute(Globalization.getString(GL.ENCOURAGE_FAIL_EXP),param1.data.res.cost) + "</font>";
               sendNotification(NoticeConst.GROUP_WAR_ENCOURAGE_CD,0);
               break;
            case RetState.CD_TIME:
               sendNotification(NoticeConst.GROUP_WAR_ENCOURAGE_CD,TimeManager.getInstance().getTime() + param1.data.res * 1000);
         }
         if(_loc3_ != "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":0.5,
               "delay":3,
               "queue":true,
               "offsetY":-5
            });
         }
      }
      
      public function removeJoinCD() : void
      {
         BabelTimeSocket.getInstance().sendMessage(this._dataProxy.noteVO.removeJoinCD,new SocketCallback(this._dataProxy.noteVO.reRemoveJoinCD));
      }
      
      private function _reRemoveJoinCD(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == RetState.OK)
         {
            if(param1.data.res)
            {
               sendNotification(NoticeConst.GROUP_WAR_ATTR,[{"gold":-param1.data.res},false]);
               ++this._dataProxy.infoVO.removeJoinCd;
               sendNotification(NoticeConst.GROUP_WAR_REMOVE_JOIN_CD_OK);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString(GL.CD_END_TIP),
                  "textFormat":TextFormatLib.format_0x00FF00_14px,
                  "runTime":0.5,
                  "delay":3,
                  "queue":true,
                  "offsetY":-5
               });
            }
         }
      }
      
      private function _plunderScore(param1:Boolean, param2:String, param3:String) : void
      {
         var _loc4_:String = null;
         var _loc5_:TextFormat = TextFormatLib.format_0x00FF00_14px;
         if(param1)
         {
            _loc4_ = StringUtil.substitute(Globalization.getString(GL.MY_GET_POINTS),param2,param3);
         }
         else
         {
            _loc4_ = "<font color=\'#F13F53\'>" + StringUtil.substitute(Globalization.getString(GL.MY_LOST_POINTS),param2,param3) + "</font>";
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
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

