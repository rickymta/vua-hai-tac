package challenge.mvc.proxy
{
   import challenge.xmlParser.ChallengeXMLManager;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ChallengeProxy extends Proxy
   {
      
      public static const NAME:String = "challenge.mvc.ChallengeProxy";
      
      private var fightResult:Object;
      
      private var _canCheer:Boolean;
      
      private var fitDic:Dictionary;
      
      private var _curState:int;
      
      public function ChallengeProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._curState = -100;
         this.fitDic = new Dictionary();
         this.fightResult = {};
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GETFIGHTINFO,this.getFightInfoHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_FIGHTRESULTINFO,this.getFightResultsInfoHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_CHEERINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_FRESH_PRIZE_POOL,this.freshPrizePool);
      }
      
      public function get canCheer() : Boolean
      {
         return this._canCheer;
      }
      
      private function freshPrizePool(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CHALLENGE_FRESH_PRIZE_POOL,param1.data);
      }
      
      public function getJackPot() : void
      {
         if(!BabelTimeSocket.getInstance().hasCallback(NetConst.RE_OLYMPIC_GET_JACK_POT))
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GET_JACK_POT,this._readyJackPot);
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GET_JACK_POT,new SocketCallback(NetConst.RE_OLYMPIC_GET_JACK_POT));
      }
      
      private function _readyJackPot(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CHALLENGE_FRESH_PRIZE_POOL,param1.data);
      }
      
      public function getSelfOrder() : void
      {
         if(!BabelTimeSocket.getInstance().hasCallback(NetConst.RE_OLYMPIC_GET_SELF_ORDER))
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GET_SELF_ORDER,this._readySelfOrder);
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GET_SELF_ORDER,new SocketCallback(NetConst.RE_OLYMPIC_GET_SELF_ORDER));
      }
      
      private function _readySelfOrder(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CHALLENGE_GET_SELF_ORDER,param1.data);
      }
      
      public function getTop(param1:int, param2:int) : void
      {
         if(!BabelTimeSocket.getInstance().hasCallback(NetConst.RE_OLYMPIC_GET_TOP))
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GET_TOP,this._readyTop);
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GET_TOP,new SocketCallback(NetConst.RE_OLYMPIC_GET_TOP),param1,param2);
      }
      
      private function _readyTop(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.CHALLENGE_GET_TOP,param1.data);
      }
      
      private function getCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1.data)
         {
            this.fitDic[_loc3_] && (UserFightInfo(this.fitDic[_loc3_]).cheerNum = param1.data[_loc3_]);
         }
         sendNotification(NoticeConst.SC_CHALLENGE_CHEERINFO,this.fightResult.info_8);
      }
      
      private function getFightResultsInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc2_:int = this.checkChallengeState();
         if(_loc2_ != this._curState)
         {
            this._curState = _loc2_;
            sendNotification(NoticeConst.CHALLENGE_FRESH_STATE,_loc2_);
         }
         if(_loc2_ == 0)
         {
            if(param1.data.hasOwnProperty("replay"))
            {
               sendNotification(NoticeConst.CHALLENGE_BATTLEREPLAY,param1.data);
            }
         }
         else
         {
            sendNotification(NoticeConst.CHALLENGE_BATTLEREPLAY,param1.data);
         }
         if(_loc2_ == 0 || !param1.data.hasOwnProperty("final_rank") || int(param1.data.final_rank) == 32)
         {
            sendNotification(NoticeConst.SC_CHALLENGE_SIGNUP,param1.data);
            return;
         }
         if(param1.data.hasOwnProperty("winer"))
         {
            _loc3_ = param1.data.winer;
            _loc4_ = param1.data.loser;
            _loc5_ = int(param1.data.final_rank);
            if(!this.fitDic[_loc3_.uid])
            {
               return;
            }
            _loc6_ = this.getLastRankByWinRank(_loc5_);
            if(_loc6_)
            {
               this.fitDic[_loc3_.uid].fightForce[_loc6_] = _loc3_.fightForce;
               _loc4_ && (this.fitDic[_loc4_.uid].fightForce[_loc6_] = _loc4_.fightForce);
            }
            this.fitDic[_loc3_.uid].final_rank = _loc5_;
            this.fitDic[_loc3_.uid].htid = _loc3_.htid;
            this.fightResult["info_" + _loc5_].push(this.fitDic[_loc3_.uid]);
            sendNotification(NoticeConst.SC_CHALLENGE_STATEFIGHTINFO,[this.fitDic[_loc3_.uid],_loc4_ ? this.fitDic[_loc4_.uid] : null]);
         }
      }
      
      private function getFightInfoHandler(param1:SocketDataEvent) : void
      {
         if(param1.data.hasOwnProperty("now"))
         {
            switch(param1.data.now)
            {
               case 99:
                  this._curState = 1;
                  break;
               case 1:
                  this._curState = -1;
                  break;
               case 2:
                  this._curState = 0;
                  break;
               case 3:
                  this._curState = 2;
                  break;
               case 4:
                  this._curState = 3;
                  break;
               case 5:
                  this._curState = 4;
                  break;
               case 6:
                  this._curState = 5;
                  break;
               default:
                  this._curState = -1;
            }
         }
         else
         {
            this._curState = 1;
         }
         if(this._curState == 0)
         {
            this.parserSignData(param1.data.info,int(param1.data.cd) * 1000);
         }
         else if(param1.data.hasOwnProperty("info"))
         {
            this.parserFightData(param1.data.info);
            this.parserReplay(param1.data.replay);
            this.getAllCheerObj();
         }
         else
         {
            this.parserFightData(param1.data);
            sendNotification(NoticeConst.SC_CHALLENGE_GETFIGHTINFO,this.fightResult);
         }
         sendNotification(NoticeConst.CHALLENGE_FRESH_STATE,this._curState);
         if(param1.data.hasOwnProperty("replay"))
         {
            sendNotification(NoticeConst.CHALLENGE_FRESH_ALLREPLAY,param1.data.replay);
         }
      }
      
      private function parserSignData(param1:Object, param2:Number) : void
      {
         var _loc6_:String = null;
         var _loc7_:UserFightInfo = null;
         var _loc3_:int = int(MainData.getInstance().userData.group_id);
         var _loc4_:Array = [];
         var _loc5_:Array = [];
         for(_loc6_ in param1)
         {
            _loc7_ = new UserFightInfo(param1[_loc6_]);
            if(param1[_loc6_].group_id == _loc3_)
            {
               _loc4_.push(_loc7_);
            }
            else if(param1[_loc6_].group_id == 4)
            {
               _loc5_.push(_loc7_);
            }
         }
         sendNotification(NoticeConst.SC_CHALLENGE_GETSIGNINFO,[[_loc5_,_loc4_],param2]);
      }
      
      private function parserReplay(param1:Object) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         for(_loc2_ in param1)
         {
            _loc3_ = param1[_loc2_].winer;
            _loc4_ = param1[_loc2_].loser;
            _loc5_ = this.getLastRankByWinRank(int(param1[_loc2_].final_rank));
            if(_loc5_ == 0)
            {
               return;
            }
            this.fitDic[_loc3_.uid].fightForce[_loc5_] = _loc3_.fightForce;
            _loc4_ && _loc4_.uid && (this.fitDic[_loc4_.uid].fightForce[_loc5_] = _loc4_.fightForce);
         }
      }
      
      private function getLastRankByWinRank(param1:int) : int
      {
         var _loc2_:int = 0;
         if(param1 == 16)
         {
            _loc2_ = 32;
         }
         else if(param1 == 8)
         {
            _loc2_ = 8;
         }
         return _loc2_;
      }
      
      private function parserFightData(param1:Object) : void
      {
         var _loc3_:String = null;
         var _loc4_:UserFightInfo = null;
         this.clearObj();
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc4_ = new UserFightInfo(param1[_loc3_]);
            this.fitDic[_loc4_.uid] = _loc4_;
            _loc2_.push(_loc4_);
            switch(_loc4_.final_rank)
            {
               case 32:
                  break;
               case 16:
                  (this.fightResult.info_16 as Array).push(_loc4_);
                  break;
               case 8:
                  (this.fightResult.info_16 as Array).push(_loc4_);
                  (this.fightResult.info_8 as Array).push(_loc4_);
                  break;
               case 4:
                  (this.fightResult.info_16 as Array).push(_loc4_);
                  (this.fightResult.info_8 as Array).push(_loc4_);
                  (this.fightResult.info_4 as Array).push(_loc4_);
                  break;
               case 2:
                  (this.fightResult.info_16 as Array).push(_loc4_);
                  (this.fightResult.info_8 as Array).push(_loc4_);
                  (this.fightResult.info_4 as Array).push(_loc4_);
                  (this.fightResult.info_2 as Array).push(_loc4_);
                  break;
               case 1:
                  (this.fightResult.info_16 as Array).push(_loc4_);
                  (this.fightResult.info_8 as Array).push(_loc4_);
                  (this.fightResult.info_4 as Array).push(_loc4_);
                  (this.fightResult.info_2 as Array).push(_loc4_);
                  this.fightResult.info_1 = [_loc4_];
            }
         }
         this.fightResult.info_32 = _loc2_;
      }
      
      public function clearObj() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         for(_loc1_ in this.fightResult)
         {
            delete this.fightResult[_loc1_];
         }
         this.fightResult = {
            "info_32":[],
            "info_16":[],
            "info_8":[],
            "info_4":[],
            "info_2":[],
            "info_1":[]
         };
         for(_loc2_ in this.fitDic)
         {
            this.fitDic[_loc2_].clear();
            delete this.fitDic[_loc2_];
         }
      }
      
      public function checkChallengeState() : int
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Number = ChallengeXMLManager.instance.getGameStartTime();
         if(_loc1_ < _loc2_)
         {
            return -1;
         }
         var _loc3_:Number = 0;
         var _loc4_:uint = 0;
         while(_loc4_ < 6)
         {
            _loc3_ += ChallengeXMLManager.instance.getLastTimeByState(_loc4_);
            if(_loc1_ - _loc2_ < _loc3_)
            {
               return _loc4_;
            }
            _loc4_++;
         }
         return -1;
      }
      
      public function getFightInfo() : void
      {
         var _loc1_:int = int(MainData.getInstance().userData.group_id);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GETFIGHTINFO,new SocketCallback(NetConst.RE_OLYMPIC_GETFIGHTINFO),_loc1_);
      }
      
      public function enterChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_ENTERAREA,this.enterHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_ENTERAREA,new SocketCallback(NetConst.RE_OLYMPIC_ENTERAREA));
      }
      
      private function enterHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_ENTERAREA,this.enterHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_CHALLENGE_ENTER);
         }
      }
      
      public function leaveChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_LEVELARENA,this.leaveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_LEVELARENA,new SocketCallback(NetConst.RE_OLYMPIC_LEVELARENA));
      }
      
      private function leaveHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_LEVELARENA,this.leaveHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_CHALLENGE_LEAVE);
         }
      }
      
      public function clearCD() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_CLEARCDBYGOLD,this.clearCDHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_CLEARCDBYGOLD,new SocketCallback(NetConst.RE_OLYMPIC_CLEARCDBYGOLD));
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_CLEARCDBYGOLD,this.clearCDHandler);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            sendNotification(NoticeConst.SC_CHALLENGE_CLEARCD);
         }
      }
      
      public function signUp(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_SIGNUP,this.signUpHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_SIGNUP,new SocketCallback(NetConst.RE_OLYMPIC_SIGNUP,[param1,param2]),param2,param1);
      }
      
      private function signUpHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_SIGNUP,this.signUpHandler);
         if(param1.data == "lock")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data == "full")
         {
            _loc2_ = {
               "type":param1.data,
               "index":param1.callbackParames[0],
               "groupID":param1.callbackParames[1]
            };
            sendNotification(NoticeConst.SC_CHALLENGE_SIGNUP,_loc2_);
            return;
         }
         if(param1.data != "err")
         {
         }
      }
      
      public function challenge(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_CHALLENGE,this.challengeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_CHALLENGE,new SocketCallback(NetConst.RE_OLYMPIC_CHALLENGE,[param1]),param2,param1);
      }
      
      private function challengeHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_CHALLENGE,this.challengeHandler);
         if(param1.data == "lock")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data != "err")
         {
            if(Boolean(param1.data.hasOwnProperty("loser")) && int(param1.data.loser.uid) == MainData.getInstance().userData.uid)
            {
               sendNotification(NoticeConst.CHALLENGE_BATTLEREPLAY,param1.data);
               sendNotification(NoticeConst.SC_CHALLENGE_SIGNUP,param1.data);
            }
         }
      }
      
      public function getUserOlympicInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GETUSEROLYMPICINFO,this.getUserOlympicInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GETUSEROLYMPICINFO,new SocketCallback(NetConst.RE_OLYMPIC_GETUSEROLYMPICINFO));
      }
      
      private function getUserOlympicInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_GETUSEROLYMPICINFO,this.getUserOlympicInfoHandler);
         this.data = param1.data;
         this._canCheer = this.data.cheer_times == 0;
         sendNotification(NoticeConst.SC_CHALLENGE_GETUSEROLYMPICINFO,data);
         sendNotification(NoticeConst.CS_CHALLENGE_GETFIGHTINFO);
      }
      
      public function cheer(param1:int) : void
      {
         if(this._curState != 3)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.19"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_CHEER,this.cheerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_CHEER,new SocketCallback(NetConst.RE_OLYMPIC_CHEER,[param1]),param1);
      }
      
      private function cheerHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_CHEER,this.cheerHandler);
         if(param1.data == "ok")
         {
            this._canCheer = false;
            UserFightInfo(this.fitDic[param1.callbackParames[0]]).cheerNum = UserFightInfo(this.fitDic[param1.callbackParames[0]]).cheerNum + 1;
            sendNotification(NoticeConst.SC_CHALLENGE_CHEERINFO,this.fightResult.info_8);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - ChallengeXMLManager.instance.getCheerCostBelly(MainData.getInstance().groupData.roleModle.level);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.20"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function getAllCheerObj() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OLYMPIC_GETALLCHEEROBJ,this.getAllCheerObjHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OLYMPIC_GETALLCHEEROBJ,new SocketCallback(NetConst.RE_OLYMPIC_GETALLCHEEROBJ));
      }
      
      private function getAllCheerObjHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_GETALLCHEEROBJ,this.getAllCheerObjHandler);
         if(param1.data != "err")
         {
            _loc2_ = [];
            for(_loc3_ in param1.data)
            {
               UserFightInfo(this.fitDic[_loc3_]).cheerNum = param1.data[_loc3_];
            }
         }
         sendNotification(NoticeConst.SC_CHALLENGE_GETFIGHTINFO,this.fightResult);
      }
      
      public function checkUserInFinals() : Boolean
      {
         if(this.fitDic[MainData.getInstance().userData.uid])
         {
            return true;
         }
         return false;
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_GETFIGHTINFO,this.getFightInfoHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_FIGHTRESULTINFO,this.getFightResultsInfoHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_CHEERINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OLYMPIC_FRESH_PRIZE_POOL,this.freshPrizePool);
      }
   }
}

