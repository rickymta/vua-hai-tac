package guildChallenge.proxy
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.serviceChallenge.GuildChallengeState;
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
   import util.Base64Coder;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class GuildChallengeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.serviceChallenge.ServiceChallengeProxy";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      private var fitDic:Dictionary;
      
      private var fightResult:Object;
      
      private var _round:int = 16;
      
      private var _server_id:int;
      
      private var recordInfos:Dictionary;
      
      private var guildRecordInfos:Dictionary;
      
      public function GuildChallengeProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.fitDic = new Dictionary();
         this.recordInfos = new Dictionary();
         this.guildRecordInfos = new Dictionary();
         this.fightResult = {
            "info_16":[],
            "info_8":[],
            "info_4":[],
            "info_2":[],
            "info_1":[]
         };
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDWAR_SENDGUILDWARRESULT,this.sendWorldWarResultHandler);
      }
      
      public function getGuildsFightInfo() : Dictionary
      {
         return this.fitDic;
      }
      
      private function sendWorldWarResultHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:GuildFightInfo = this.fitDic[param1.data.win_guild_id + "_" + this.parseServerID(param1.data.win_guild_server_id)];
         if(Boolean(_loc2_) && _loc2_.final_rank != param1.data.final_rank)
         {
            _loc2_.updateFinalRank(param1.data.final_rank);
            this.fightResult["info_" + param1.data.final_rank].push(_loc2_);
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_SENDFIGHTRSULT,_loc2_);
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
      
      public function getGuildFightInfoByIndex(param1:int, param2:int, param3:int) : Array
      {
         var endIndex:int = 0;
         var startIndex:int = param1;
         var rank:int = param2;
         var numPerGroup:int = param3;
         var ranks:Array = this.fightResult["info_" + rank];
         startIndex *= numPerGroup;
         endIndex = numPerGroup + startIndex;
         var obj:Array = ranks.filter(function filter(param1:*, param2:int, param3:Array):Boolean
         {
            return startIndex < param1.order && param1.order <= endIndex;
         });
         return obj;
      }
      
      public function getSelfGuildFightInfo() : GuildFightInfo
      {
         var _loc1_:int = int(MainData.getInstance().userData.guild_id);
         var _loc2_:int = int(Config.serverID.replace("game",""));
         return this.fitDic[_loc1_ + "_" + _loc2_] as GuildFightInfo;
      }
      
      public function getClearCDNeedGold() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return xml.@cd_cost;
      }
      
      public function getFightResult() : Object
      {
         return this.fightResult;
      }
      
      public function checkState(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().guildChallengeData.id);
         var _loc3_:String = GuildChallengeState.getPromoteProcessState(_loc2_);
         return int(_loc3_) == param1;
      }
      
      public function checkTimeBeforeAtStopCheerTime() : Boolean
      {
         var curID:int = 0;
         var rank:String = null;
         var time:String = null;
         var dt:Date = null;
         var xml:XML = null;
         curID = int(MainData.getInstance().guildChallengeData.id);
         rank = GuildChallengeState.getPromoteProcessState(curID);
         time = this.getStartTimeByRank(int(rank));
         dt = ServiceChallengeState.parseStringToTime(time);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         dt.seconds -= int(xml.@cheerFreezeTime);
         return TimeManager.getInstance().getTime() < dt.getTime();
      }
      
      public function checkTimeInStartPK() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().guildChallengeData.id);
         var _loc2_:String = GuildChallengeState.getPromoteProcessState(_loc1_);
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
         var xml:XML = null;
         var time:Array = null;
         var index:int = 0;
         var rank:int = param1;
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         time = [];
         time = String(xml.@promoted_time).split(",");
         index = 0;
         switch(rank)
         {
            case 1:
               index = 4;
               break;
            case 2:
               index = 3;
               break;
            case 4:
               index = 2;
               break;
            case 8:
               index = 1;
         }
         return time[index].split("|")[0];
      }
      
      public function getBattleGapTime() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return int(xml.@battle_gap_time);
      }
      
      public function getCheerPrizeID() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return int(xml.@cheerPrize);
      }
      
      public function getCheerNeedBelly() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return int(xml.@cheerCostBelly);
      }
      
      public function canShowFightInfo(param1:int) : Boolean
      {
         var _loc2_:int = int(Config.serverID.replace("game",""));
         var _loc3_:GuildFightInfo = this.fitDic[MainData.getInstance().userData.guild_id + "_" + _loc2_];
         return Boolean(_loc3_) && _loc3_.final_rank <= param1 * 2;
      }
      
      public function getCheerID(param1:int) : Array
      {
         var cheerID:int = 0;
         var serverID:int = 0;
         var cheer_time:Number = NaN;
         var curTime:Number = NaN;
         var curID:int = 0;
         var xml:XML = null;
         var promotedStart:String = null;
         var promotedStartTime:Number = NaN;
         var cheer_rank:String = null;
         var rank:int = param1;
         cheerID = 0;
         serverID = 0;
         cheer_time = Number(MainData.getInstance().guildChallengeData.cheer_time);
         curTime = Number(TimeManager.getInstance().getTime());
         curID = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         promotedStart = String(xml.@promoted_time).split(",")[0];
         promotedStartTime = Number(ServiceChallengeState.parseStringToTime(promotedStart.split("|")[0]).time);
         cheer_rank = GuildChallengeState.getRankByTime(cheer_time,curID);
         if(cheer_time < promotedStartTime && curTime < promotedStartTime || cheer_time > promotedStartTime && curTime > promotedStartTime)
         {
            if(rank == int(cheer_rank))
            {
               cheerID = int(MainData.getInstance().guildChallengeData.cheer_guild);
               serverID = int(MainData.getInstance().guildChallengeData.cheer_guild_server_id);
            }
         }
         return [cheerID,serverID];
      }
      
      public function enterChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_ENTERAREA,this.enterHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_ENTERAREA,new SocketCallback(NetConst.CS_GUILDWAR_ENTERAREA));
      }
      
      private function enterHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_ENTERAREA,this.enterHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_ENTER);
         }
      }
      
      public function leaveChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_LEVELARENA,this.leaveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_LEVELARENA,new SocketCallback(NetConst.CS_GUILDWAR_LEVELARENA));
      }
      
      private function leaveHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_LEVELARENA,this.leaveHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_LEAVE);
         }
      }
      
      public function cheer(param1:int, param2:int) : void
      {
         var _loc3_:GuildFightInfo = this.fitDic[param1 + "_" + param2];
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_CHEER,this.cheerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_CHEER,new SocketCallback(NetConst.CS_GUILDWAR_CHEER,[param1,param2]),param1,_loc3_.guildName,param2);
      }
      
      private function cheerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_CHEER,this.cheerHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().guildChallengeData.cheer_guild = _loc2_;
            MainData.getInstance().guildChallengeData.cheer_guild_server_id = _loc3_;
            MainData.getInstance().guildChallengeData.cheer_time = TimeManager.getInstance().getTime();
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - this.getCheerNeedBelly();
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_CHEER,{
               "guild_id":_loc2_,
               "guild_server_id":_loc3_
            });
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
      
      private function getFightResultInfo() : Object
      {
         var _loc1_:Array = [];
         var _loc2_:int = 0;
         while(_loc2_ < 16)
         {
            _loc1_.push({
               "order":_loc2_,
               "guild_id":_loc2_ + 1,
               "guild_name":"公会" + _loc2_,
               "guild_server_id":"server_" + _loc2_,
               "guild_server_name":"服务器",
               "final_rank":16,
               "fight_force":1678,
               "current_emblem_id":"12",
               "guild_lv":30
            });
            _loc2_++;
         }
         return _loc1_;
      }
      
      public function getGuildFightResults() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_GETFIGHTRESULT,new SocketCallback(NetConst.CS_GUILDWAR_GETFIGHTRESULT),0);
      }
      
      private function getFightResultHnadler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         this.resetObj();
         this.parserFightData(param1.data,this.fightResult);
         sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETFIGHTRSULT,this.fightResult);
      }
      
      public function getCurRank() : int
      {
         return this._round;
      }
      
      public function parseRoundToRank(param1:int) : int
      {
         switch(param1)
         {
            case 3:
               return 16;
            case 4:
               return 8;
            case 5:
               return 4;
            case 6:
               return 2;
            default:
               return 0;
         }
      }
      
      private function parserFightData(param1:Object, param2:Object) : void
      {
         var _loc4_:String = null;
         var _loc5_:GuildFightInfo = null;
         var _loc3_:Array = [];
         for(_loc4_ in param1)
         {
            if(param1[_loc4_] is Number)
            {
               continue;
            }
            _loc5_ = new GuildFightInfo(param1[_loc4_]);
            this.fitDic[_loc5_.guild_id + "_" + _loc5_.server_id] = _loc5_;
            if(_loc5_.final_rank != 0 && _loc5_.final_rank < this._round)
            {
               this._round = _loc5_.final_rank;
            }
            switch(_loc5_.final_rank)
            {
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
      }
      
      public function getMyCheersInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_GETHISTORYCHEERINFO,new SocketCallback(NetConst.CS_GUILDWAR_GETHISTORYCHEERINFO));
      }
      
      private function getCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         for(_loc2_ in param1.data)
         {
            _loc3_ = this.parseServerID(param1.data[_loc2_].serverID);
            param1.data[_loc2_].serverID = _loc3_;
            _loc4_ = GuildFightInfo(this.fitDic[param1.data[_loc2_].guildID + "_" + _loc3_]).final_rank;
            _loc5_ = this.parseRoundToRank(int(_loc2_));
            if(_loc4_ == 1)
            {
               param1.data[_loc2_].state = 1;
            }
            else if(this.fightResult["info_" + _loc5_ / 2].length == 0)
            {
               param1.data[_loc2_].state = 0;
            }
            else
            {
               param1.data[_loc2_].state = GuildFightInfo(this.fitDic[param1.data[_loc2_].guildID + "_" + _loc3_]).final_rank < _loc5_ ? 1 : 2;
            }
         }
         if(param1.data != "err")
         {
            openModule(ModuleName.MODULE_CHALLENGESUPPORT,true,param1.data);
         }
      }
      
      public function getReplay(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_GETREPLAYS,this.getReplayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_GETREPLAYS,new SocketCallback(NetConst.CS_GUILDWAR_GETREPLAYS,[param1]),param1.guild1,param1.server1,param1.guild2,param1.server2);
      }
      
      private function getReplayHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_GETREPLAYS,this.getReplayHandler);
         var _loc2_:Object = param1.callbackParames[0];
         sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETREPLAYS,[this.parseReplayInfo(param1.data,_loc2_),{
            "guild1":this.fitDic[_loc2_.guild1 + "_" + _loc2_.show_server1],
            "guild2":this.fitDic[_loc2_.guild2 + "_" + _loc2_.show_server2]
         }]);
      }
      
      private function parseReplayInfo(param1:Object, param2:Object) : Object
      {
         var xml:XML = null;
         var eachNum:int = 0;
         var last_players_01:Array = null;
         var last_players_02:Array = null;
         var len:int = 0;
         var i:int = 0;
         var data:Object = param1;
         var guilds:Object = param2;
         var curID:int = int(MainData.getInstance().guildChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         eachNum = int(xml.@eachHeroNum);
         last_players_01 = [data.last_players_01.fodder];
         last_players_02 = [data.last_players_02.fodder];
         data.last_players_01.others = data.last_players_01.others.sortOn("fight_force",Array.NUMERIC);
         data.last_players_02.others = data.last_players_02.others.sortOn("fight_force",Array.NUMERIC);
         data.leftnum_01 = data.last_players_01.others.length + data.last_players_01.fodder.length;
         data.leftnum_02 = data.last_players_02.others.length + data.last_players_02.fodder.length;
         data.curState = data.last_players_01.final_rank == data.last_players_02.final_rank;
         data.winner = data.last_players_01.final_rank > data.last_players_02.final_rank ? 2 : 1;
         data.guild1 = data.last_players_01.guild_id * 100000 + data.last_players_01.server_id;
         data.guild2 = data.last_players_02.guild_id * 100000 + data.last_players_02.server_id;
         len = data.leftnum_01 > data.leftnum_02 ? int(data.leftnum_01) : int(data.leftnum_02);
         i = 0;
         while(i < len)
         {
            last_players_01[int(i / eachNum)] || (last_players_01[int(i / eachNum)] = []);
            last_players_02[int(i / eachNum)] || (last_players_02[int(i / eachNum)] = []);
            data.last_players_01.others[i] && last_players_01[int(i / eachNum)].push(data.last_players_01.others[i]);
            data.last_players_02.others[i] && last_players_02[int(i / eachNum)].push(data.last_players_02.others[i]);
            i++;
         }
         if(guilds.guild1 == data.last_players_01.guild_id && guilds.server1 == data.last_players_01.server_id)
         {
            data.last_players_01 = last_players_01;
            data.last_players_02 = last_players_02;
         }
         else
         {
            data.last_players_01 = last_players_02;
            data.last_players_02 = last_players_01;
         }
         return data;
      }
      
      public function getRecordByID(param1:String, param2:* = 0) : Object
      {
         if(param2 == 0 && Boolean(this.recordInfos[param1]))
         {
            return this.recordInfos[param1];
         }
         if(param2 == 1 && Boolean(this.guildRecordInfos[param1]))
         {
            return this.guildRecordInfos[param1];
         }
         return null;
      }
      
      public function getRecord(param1:String, param2:* = 0) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_BATTLE_STRING_RECORD,this.getRecordHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.RE_GET_BATTLE_STRING_RECORD,[param1,param2]),param1);
      }
      
      private function getRecordHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_BATTLE_STRING_RECORD,this.getRecordHandler);
         var _loc2_:Object = this.parseBase64(param1.data.toString());
         var _loc3_:Array = [];
         this.guildRecordInfos[param1.callbackParames[0]] = _loc2_;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_.arena.length)
         {
            _loc3_ = _loc3_.concat(_loc2_.arena[_loc4_]);
            _loc4_++;
         }
         this.recordInfos[param1.callbackParames[0]] = [int(_loc2_.guild_id_01 * 100000 + _loc2_.server_id_01),_loc3_];
         if(param1.callbackParames[1] == 0)
         {
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETRECORD);
         }
         else if(param1.callbackParames[1] == 1)
         {
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_GETRECORD,_loc2_);
         }
         _loc2_ = null;
      }
      
      private function parseBase64(param1:String) : Object
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_ = Base64Coder.decodeToByteArray(param1);
         _loc2_.position = 0;
         _loc2_.uncompress();
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      public function canBuyWinTimes() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().userData.guild_id);
         var _loc2_:int = int(Config.serverID.replace("game",""));
         var _loc3_:GuildFightInfo = this.fitDic[_loc1_ + "_" + _loc2_];
         var _loc4_:int = 16 / (_loc3_.final_rank / 2);
         var _loc5_:int = (_loc3_.order - 1) / _loc4_;
         var _loc6_:Array = this.getGuildFightInfoByIndex(_loc5_,_loc3_.final_rank,_loc4_);
         if(_loc6_[0] == _loc3_)
         {
            return _loc6_[1];
         }
         return true;
      }
      
      override public function onRemove() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDWAR_SENDGUILDWARRESULT,this.sendWorldWarResultHandler);
         super.onRemove();
      }
      
      private function resetObj() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         for(_loc1_ in this.fightResult)
         {
            delete this.fightResult[_loc1_];
         }
         this.fightResult = {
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
         this.fightResult = null;
         this.fitDic = null;
      }
   }
}

