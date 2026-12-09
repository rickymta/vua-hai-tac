package interService.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class ServiceChallengeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.serviceChallenge.ServiceChallengeProxy";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      private var fitDic:Dictionary;
      
      private var fightResult_good:Object;
      
      private var fightResult_bad:Object;
      
      private var _round:int;
      
      private var _server_id:int;
      
      public function ServiceChallengeProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.fitDic = new Dictionary();
         this.fightResult_good = {
            "info_32":[],
            "info_16":[],
            "info_8":[],
            "info_4":[],
            "info_2":[],
            "info_1":[]
         };
         this.fightResult_bad = {
            "info_32":[],
            "info_16":[],
            "info_8":[],
            "info_4":[],
            "info_2":[],
            "info_1":[]
         };
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_SENDWORLDWARRESULT,this.sendWorldWarResultHandler);
      }
      
      private function sendWorldWarResultHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:String = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc2_:int = int(param1.data.round);
         var _loc3_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc4_:int = this.parseRoundToRank(param1.data.now);
         this._round = param1.data.now;
         var _loc5_:Array = [];
         for(_loc6_ in param1.data)
         {
            if(_loc6_ != "round")
            {
               if(_loc6_ != "team")
               {
                  if(_loc6_ != "now")
                  {
                     _loc7_ = param1.data[_loc6_];
                     if(_loc7_.uid)
                     {
                        _loc8_ = this.parseServerID(_loc7_.server_id);
                        if(this.fitDic[_loc7_.uid + "_" + _loc8_])
                        {
                           if(_loc2_ == 4 && param1.data[_loc6_].rank == _loc4_)
                           {
                              _loc5_.push(this.fitDic[_loc7_.uid + "_" + _loc8_]);
                           }
                           UserFightInfo(this.fitDic[_loc7_.uid + "_" + _loc8_]).updateData(_loc7_);
                           this.parserReplay([this.fitDic[_loc7_.uid + "_" + _loc8_]]);
                        }
                     }
                  }
               }
            }
         }
         if(_loc2_ == 4)
         {
            if(param1.data.team == SENCE_GOOD)
            {
               this.fightResult_good["info_" + _loc4_] = _loc5_;
            }
            else
            {
               this.fightResult_bad["info_" + _loc4_] = _loc5_;
            }
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_SENDFIGHTRSULT,param1.data.team);
         }
      }
      
      private function parseServerID(param1:String) : int
      {
         if(param1.indexOf("_") != -1)
         {
            return int(param1.split("_")[1]);
         }
         return int(param1);
      }
      
      public function getUserFightInfoByIndex(param1:int, param2:int, param3:int, param4:int) : Array
      {
         var obj:Array;
         var endIndex:int = 0;
         var startIndex:int = param1;
         var rank:int = param2;
         var numPerGroup:int = param3;
         var round:int = param4;
         var ranks:Array = this.fightResult_good["info_" + rank];
         if(round == SENCE_BAD)
         {
            ranks = this.fightResult_bad["info_" + rank];
         }
         startIndex *= numPerGroup;
         endIndex = numPerGroup + startIndex;
         obj = ranks.filter(function filter(param1:*, param2:int, param3:Array):Boolean
         {
            return startIndex <= param1.order && param1.order < endIndex;
         });
         return obj;
      }
      
      public function getSelfUserFightInfo() : UserFightInfo
      {
         var _loc1_:int = int(MainData.getInstance().userData.uid);
         var _loc2_:int = int(Config.serverID.replace("game",""));
         return this.fitDic[_loc1_ + "_" + _loc2_] as UserFightInfo;
      }
      
      public function getClearCDNeedGold() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         return xml.@cd_cost;
      }
      
      public function getGoodFightResult() : Object
      {
         return this.fightResult_good;
      }
      
      public function getBadFightResult() : Object
      {
         return this.fightResult_bad;
      }
      
      public function checkState(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc3_:String = ServiceChallengeState.getQualifierProcessState(_loc2_);
         return int(_loc3_) == param1;
      }
      
      public function checkTimeBeforeAtStopCheerTime() : Boolean
      {
         var curID:int = 0;
         var rank:String = null;
         var time:String = null;
         var dt:Date = null;
         var xml:XML = null;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         rank = ServiceChallengeState.getQualifierProcessState(curID);
         time = this.getStartTimeByRank(int(rank));
         dt = ServiceChallengeState.parseStringToTime(time);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         dt.seconds -= int(xml.@cheerFreezeTime);
         return TimeManager.getInstance().getTime() < dt.getTime();
      }
      
      public function checkTimeInStartPK() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc2_:String = ServiceChallengeState.getQualifierProcessState(_loc1_);
         var _loc3_:String = this.getStartTimeByRank(int(_loc2_));
         var _loc4_:Date = ServiceChallengeState.parseStringToTime(_loc3_);
         return TimeManager.getInstance().getTime() >= _loc4_.getTime();
      }
      
      public function checkTimeInCurRankStartPK(param1:int) : Boolean
      {
         var _loc2_:String = this.getStartTimeByRank(int(param1));
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(_loc2_);
         return TimeManager.getInstance().getTime() >= _loc3_.getTime();
      }
      
      public function getStartTimeByRank(param1:int) : String
      {
         var curID:int = 0;
         var state:String = null;
         var xml:XML = null;
         var time:Array = null;
         var index:int = 0;
         var rank:int = param1;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         state = ServiceChallengeState.getWhichChallengeState(curID);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         time = [];
         if(state == ServiceChallengeState.STATE_INNERSERVICE)
         {
            time = String(xml.@first_Time).split(",");
         }
         else
         {
            time = String(xml.@last_time).split(",");
         }
         index = 0;
         switch(rank)
         {
            case 1:
               index = 5;
               break;
            case 2:
               index = 4;
               break;
            case 4:
               index = 3;
               break;
            case 8:
               index = 2;
               break;
            case 16:
               index = 1;
         }
         return time[index].split("|")[0];
      }
      
      public function getBattleGapTime() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         return int(xml.@battle_gap_time);
      }
      
      public function getCheerPrizeID() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         if(this._round < 9)
         {
            return int(xml.@inner_cheerPrize);
         }
         return int(xml.@cross_cheerPrize);
      }
      
      public function getCheerNeedBelly() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         return int(xml.@cheerCostBelly);
      }
      
      public function getCheerID(param1:int) : int
      {
         var cheerID:int = 0;
         var cheer_time:Number = NaN;
         var curTime:Number = NaN;
         var curID:int = 0;
         var xml:XML = null;
         var lastStart:String = null;
         var lastStartTime:Number = NaN;
         var cheer_rank:String = null;
         var rank:int = param1;
         cheerID = 0;
         cheer_time = Number(MainData.getInstance().serviceChallengeData.cheer_time);
         curTime = Number(TimeManager.getInstance().getTime());
         curID = int(MainData.getInstance().serviceChallengeData.id);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         lastStart = String(xml.@last_time).split(",")[0];
         lastStartTime = Number(ServiceChallengeState.parseStringToTime(lastStart.split("|")[0]).time);
         cheer_rank = ServiceChallengeState.getRankByTime(cheer_time,curID);
         if(cheer_time < lastStartTime && curTime < lastStartTime || cheer_time > lastStartTime && curTime > lastStartTime)
         {
            if(rank == int(cheer_rank))
            {
               cheerID = int(MainData.getInstance().serviceChallengeData.cheer_uid);
            }
         }
         return cheerID;
      }
      
      public function enterChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_ENTERAREA,this.enterHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_ENTERAREA,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_ENTERAREA));
      }
      
      private function enterHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_ENTERAREA,this.enterHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_ENTER);
         }
      }
      
      public function leaveChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_LEVELARENA,this.leaveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_LEVELARENA,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_LEVELARENA));
      }
      
      private function leaveHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_LEVELARENA,this.leaveHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_LEAVE);
         }
      }
      
      public function cheer(param1:int, param2:int, param3:int, param4:int) : void
      {
         var _loc5_:UserFightInfo = this.fitDic[param1 + "_" + param4];
         var _loc6_:int = int(MainData.getInstance().serviceChallengeData.id);
         var _loc7_:String = ServiceChallengeState.getWhichChallengeState(_loc6_);
         param4 = _loc7_ == ServiceChallengeState.STATE_INNERSERVICE ? 0 : param4;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_CHEER,this.cheerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_CHEER,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_CHEER,[param2,param1]),param1,_loc5_.uname,param3,param4);
      }
      
      private function cheerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_CHEER,this.cheerHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().serviceChallengeData.cheer_uid = _loc3_;
            MainData.getInstance().serviceChallengeData.cheer_time = TimeManager.getInstance().getTime();
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - this.getCheerNeedBelly();
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_CHEER,_loc3_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("challenge.20"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.87"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getFightResult() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_GETFIGHTRESULT,this.getFightResultHnadler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_GETFIGHTRESULT,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_GETFIGHTRESULT));
      }
      
      private function getFightResultHnadler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_GETFIGHTRESULT,this.getFightResultHnadler);
         if(param1.data.length == 0)
         {
            return;
         }
         this._round = param1.data[1].round;
         this.resetObj();
         param1.data[1] && this.parserFightData(param1.data[1].va_world_war,this.fightResult_good);
         param1.data[2] && this.parserFightData(param1.data[2].va_world_war,this.fightResult_bad);
         this.parserReplay(this.fightResult_good["info_32"]);
         this.parserReplay(this.fightResult_bad["info_32"]);
         sendNotification(NoticeConst.SC_SERVICECHALLENGE_GETFIGHTRSULT,this.fightResult_good);
      }
      
      public function getCurRound() : int
      {
         return this._round;
      }
      
      public function getCurRank() : int
      {
         return this.parseRoundToRank(this._round);
      }
      
      public function parseRoundToRank(param1:int) : int
      {
         switch(param1)
         {
            case 2:
            case 9:
               return 32;
            case 3:
            case 10:
               return 16;
            case 4:
            case 11:
               return 8;
            case 5:
            case 12:
               return 4;
            case 6:
            case 13:
               return 2;
            case 7:
            case 14:
               return 1;
            default:
               return 0;
         }
      }
      
      private function parserReplay(param1:Array) : void
      {
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:int = 0;
         var _loc8_:Object = null;
         var _loc9_:Object = null;
         var _loc10_:String = null;
         var _loc11_:String = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = UserFightInfo(param1[_loc3_]).replay;
            _loc5_ = "";
            for(_loc6_ in _loc4_)
            {
               _loc10_ = _loc6_.replace("KFZ_","");
               _loc11_ = _loc5_.replace("KFZ_","");
               if(int(_loc10_) > int(_loc11_))
               {
                  _loc5_ = _loc6_;
               }
            }
            if(_loc5_ != "")
            {
               _loc7_ = UserFightInfo(param1[_loc3_]).final_rank;
               _loc8_ = _loc4_[_loc5_].loser;
               _loc9_ = _loc4_[_loc5_].winer;
               if(_loc9_.uid == UserFightInfo(param1[_loc3_]).uid && this.parseServerID(_loc9_.server_id) == UserFightInfo(param1[_loc3_]).server_id)
               {
                  UserFightInfo(param1[_loc3_]).fightForce[_loc7_] = _loc9_.fightForce;
                  this.fitDic[_loc8_.uid + "_" + this.parseServerID(_loc8_.server_id)].fightForce[_loc7_] = _loc8_.fightForce;
               }
               else
               {
                  UserFightInfo(param1[_loc3_]).fightForce[_loc7_] = _loc8_.fightForce;
                  this.fitDic[_loc9_.uid + "_" + this.parseServerID(_loc9_.server_id)].fightForce[_loc7_] = _loc9_.fightForce;
               }
            }
            _loc3_++;
         }
      }
      
      private function parserFightData(param1:Object, param2:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:UserFightInfo = null;
         var _loc3_:Array = [];
         for(_loc4_ in param1)
         {
            if(param1[_loc4_] is Number)
            {
               continue;
            }
            _loc5_ = new UserFightInfo(param1[_loc4_]);
            this.fitDic[_loc5_.uid + "_" + _loc5_.server_id] = _loc5_;
            _loc3_.push(_loc5_);
            switch(_loc5_.final_rank)
            {
               case 32:
                  break;
               case 16:
                  (param2.info_16 as Array).push(_loc5_);
                  break;
               case 8:
                  (param2.info_16 as Array).push(_loc5_);
                  (param2.info_8 as Array).push(_loc5_);
                  break;
               case 4:
                  (param2.info_16 as Array).push(_loc5_);
                  (param2.info_8 as Array).push(_loc5_);
                  (param2.info_4 as Array).push(_loc5_);
                  break;
               case 2:
                  (param2.info_16 as Array).push(_loc5_);
                  (param2.info_8 as Array).push(_loc5_);
                  (param2.info_4 as Array).push(_loc5_);
                  (param2.info_2 as Array).push(_loc5_);
                  break;
               case 1:
                  (param2.info_16 as Array).push(_loc5_);
                  (param2.info_8 as Array).push(_loc5_);
                  (param2.info_4 as Array).push(_loc5_);
                  (param2.info_2 as Array).push(_loc5_);
                  param2.info_1 = [_loc5_];
            }
         }
         param2.info_32 = _loc3_;
      }
      
      public function getMyCheersInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_GETHISTORYCHEERINFO,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_GETHISTORYCHEERINFO));
      }
      
      private function getCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         for(_loc2_ in param1.data)
         {
            _loc3_ = {};
            _loc4_ = this.parseServerID(param1.data[_loc2_].server_id);
            param1.data[_loc2_].server_id = _loc4_;
            if(this._round >= 9 && int(_loc2_) < 9)
            {
               delete param1.data[_loc2_];
            }
            else
            {
               _loc5_ = UserFightInfo(this.fitDic[param1.data[_loc2_].uid + "_" + _loc4_]).final_rank;
               if(param1.data[_loc2_].type == SENCE_BAD)
               {
                  _loc3_ = this.fightResult_bad;
               }
               else
               {
                  _loc3_ = this.fightResult_good;
               }
               _loc6_ = this.parseRoundToRank(int(_loc2_));
               if(_loc5_ == 1)
               {
                  param1.data[_loc2_].state = 1;
               }
               else if(_loc3_["info_" + _loc6_ / 2].length == 0)
               {
                  param1.data[_loc2_].state = 0;
               }
               else
               {
                  param1.data[_loc2_].state = UserFightInfo(this.fitDic[param1.data[_loc2_].uid + "_" + _loc4_]).final_rank < _loc6_ ? 1 : 2;
               }
            }
         }
         if(param1.data != "err")
         {
            openModule(ModuleName.MODULE_MATCHSUPPORT,true,param1.data);
         }
      }
      
      public function clearCD() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_CLEARUPDFMTCDBYGOLD,this.clearCDHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_CLEARUPDFMTCDBYGOLD,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_CLEARUPDFMTCDBYGOLD));
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_CLEARUPDFMTCDBYGOLD,this.clearCDHandler);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            MainData.getInstance().serviceChallengeData.update_fmt_time = 0;
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_CLEARCD);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_SENDWORLDWARRESULT,this.sendWorldWarResultHandler);
      }
      
      private function resetObj() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         for(_loc1_ in this.fightResult_good)
         {
            delete this.fightResult_good[_loc1_];
         }
         for(_loc1_ in this.fightResult_bad)
         {
            delete this.fightResult_bad[_loc1_];
         }
         this.fightResult_good = {
            "info_32":[],
            "info_16":[],
            "info_8":[],
            "info_4":[],
            "info_2":[],
            "info_1":[]
         };
         this.fightResult_bad = {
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
      
      public function dispose() : void
      {
         this.resetObj();
         this.fightResult_good = null;
         this.fightResult_bad = null;
         this.fitDic = null;
      }
   }
}

