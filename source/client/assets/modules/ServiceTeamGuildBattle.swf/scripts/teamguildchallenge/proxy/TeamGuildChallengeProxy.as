package teamguildchallenge.proxy
{
   import flash.utils.ByteArray;
   import flash.utils.Dictionary;
   import flash.utils.clearInterval;
   import flash.utils.setInterval;
   import flash.utils.setTimeout;
   import game.data.*;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.data.serviceChallenge.TeamChallengeState;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Base64Coder;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class TeamGuildChallengeProxy extends Proxy
   {
      
      public static const NAME:String = "teamguildchallenge.proxy.TeamGuildChallengeProxy";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      private var fitDic:Dictionary;
      
      public var fightResult:Object;
      
      private var _round:int = 16;
      
      private var _server_id:int;
      
      private var recordInfos:Dictionary;
      
      private var guildRecordInfos:Dictionary;
      
      public var hadCheered:Boolean = false;
      
      private var mySports:Object;
      
      public var users:Array;
      
      public var usersForOprate:Array;
      
      public var isUser:Boolean;
      
      public var isLeader:Boolean;
      
      public var cheerInfo:Object;
      
      public var myTeam:GuildFightInfo;
      
      public var cdTime:int = 0;
      
      private var cdTimerId:uint;
      
      private var needNotAlertAddCdCost:Boolean;
      
      public function TeamGuildChallengeProxy(param1:Object = null)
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_GUILDWAR_SENDGUILDWARRESULT,this.sendWorldWarResultHandler);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CONQUEST_NOTIFY_PLAYOFF_INFO,this.onNofity);
      }
      
      public function get round() : int
      {
         return this._round;
      }
      
      public function set round(param1:int) : void
      {
         this._round = param1;
      }
      
      private function onNofity(param1:SocketDataEvent) : void
      {
         this.getGuildFightResults();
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
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_SENDFIGHTRSULT,_loc2_);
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
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
         return this.fitDic[_loc1_ + "_" + _loc2_] as GuildFightInfo;
      }
      
      public function getClearCDNeedGold() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return xml.@cd_cost;
      }
      
      public function getFightResult() : Object
      {
         return this.fightResult;
      }
      
      public function checkState(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.id);
         var _loc3_:String = TeamChallengeState.getPromoteProcessState(_loc2_);
         return int(_loc3_) == param1;
      }
      
      public function checkTimeBeforeAtStopCheerTime() : Boolean
      {
         var curID:int = 0;
         var rank:String = null;
         var time:String = null;
         var dt:Date = null;
         var xml:XML = null;
         curID = int(MainData.getInstance().teamChallengeData.id);
         rank = TeamChallengeState.getPromoteProcessState(curID);
         time = this.getStartTimeByRank(int(rank));
         dt = ServiceChallengeState.parseStringToTime(time);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         dt.seconds -= int(xml.@cheerFreezeTime);
         return TimeManager.getInstance().getTime() < dt.getTime();
      }
      
      public function checkTimeInStartPK() : Boolean
      {
         return false;
      }
      
      public function checkTimeInCheer(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.id);
         var _loc3_:int = int(TeamChallengeState.ifCheerTime(_loc2_));
         return _loc3_ == param1;
      }
      
      public function checkTimeInCurRankStartPK(param1:int) : Boolean
      {
         var _loc2_:String = this.getStartTimeByRank(int(param1));
         var _loc3_:Date = ServiceChallengeState.parseStringToTime(_loc2_);
         return TimeManager.getInstance().getTime() >= _loc3_.getTime();
      }
      
      public function getEndTimeByRank(param1:int) : String
      {
         var curID:int = 0;
         var xml:XML = null;
         var time:Array = null;
         var index:int = 0;
         var rank:int = param1;
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("teamConquest").children().(@id == curID)[0];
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
         return time[index].split("|")[1];
      }
      
      public function getStartTimeByRank(param1:int) : String
      {
         var curID:int = 0;
         var xml:XML = null;
         var time:Array = null;
         var index:int = 0;
         var rank:int = param1;
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("teamConquest").children().(@id == curID)[0];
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
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("teamConquest").children().(@id == curID)[0];
         return int(xml.@gap_time);
      }
      
      public function getCheerPrizeID() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return int(xml.@cheerPrize);
      }
      
      public function getCheerNeedBelly() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().teamChallengeData.id);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         return int(xml.@cheerCostBelly);
      }
      
      public function canShowFightInfo(param1:int) : Boolean
      {
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc3_:GuildFightInfo = this.fitDic[MainData.getInstance().userData.guild_id + "_" + _loc2_];
         return Boolean(_loc3_) && _loc3_.final_rank <= param1 * 2;
      }
      
      public function enterChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT));
      }
      
      private function enterHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_CHEER,this.enterHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_ENTER);
         }
      }
      
      public function leaveChallenge() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_LEVELARENA,this.leaveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_LEVELARENA,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_LEVELARENA));
      }
      
      private function leaveHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_LEVELARENA,this.leaveHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_LEAVE);
         }
      }
      
      public function cheer(param1:int, param2:int, param3:int, param4:int) : void
      {
         if(this.round <= param3)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.14"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_CHEER,this.cheerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_CHEER,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_CHEER,[param1,param2,param3,param4]),param1,param2);
      }
      
      private function cheerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_CHEER,this.cheerHandler);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = param1.callbackParames[2] << 1;
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - this.getCheerNeedBelly();
            this.cheerInfo[_loc4_] = {
               "team_leader":_loc2_,
               "serverid":_loc3_
            };
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_CHEER,this.cheerInfo[_loc4_]);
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
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT),0);
      }
      
      private function getFightResultHnadler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_GETFIGHTRESULT,this.getFightResultHnadler);
         this.resetObj();
         this.parserFightData(param1.data,this.fightResult);
         sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETFIGHTRSULT,this.fightResult);
         sendNotification(NoticeConst.TEAM_GUILDWAR_REFRESH_USERS);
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
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         var _loc9_:Object = null;
         var _loc10_:* = undefined;
         var _loc11_:GuildFightInfo = null;
         this.mySports = param1.cheer_info ? param1.cheer_info : {};
         for each(_loc3_ in this.mySports)
         {
            _loc3_.type = "team";
         }
         _loc4_ = [];
         _loc5_ = [1,2,4,8,16];
         this.isLeader = false;
         this._round = 16;
         _loc6_ = int(MainData.getInstance().userData.uid);
         _loc7_ = int(MainData.getInstance().teamChallengeData.serverId);
         for each(_loc8_ in _loc5_)
         {
            if(param1[_loc8_])
            {
               if(!(param1[_loc8_] is Number))
               {
                  _loc9_ = param1[_loc8_];
                  for(_loc10_ in _loc9_)
                  {
                     if(_loc9_[_loc10_] == null || _loc9_[_loc10_] is Number)
                     {
                        continue;
                     }
                     _loc9_[_loc10_].final_rank = int(_loc8_);
                     _loc11_ = new GuildFightInfo(_loc9_[_loc10_]);
                     this._round = Math.min(int(_loc8_),this._round);
                     if(_loc11_.server_id == _loc7_ && _loc11_.leaderId == MainData.getInstance().userData.uid)
                     {
                        this.isLeader = true;
                     }
                     switch(_loc11_.final_rank)
                     {
                        case 16:
                           (param2.info_16 as Array).push(_loc11_);
                           break;
                        case 8:
                           (param2.info_8 as Array).push(_loc11_);
                           break;
                        case 4:
                           (param2.info_4 as Array).push(_loc11_);
                           break;
                        case 2:
                           (param2.info_2 as Array).push(_loc11_);
                           break;
                        case 1:
                           param2.info_1 = [_loc11_];
                     }
                  }
               }
            }
         }
         this.users = this.findMyTeamUsers();
         this.myTeam = this.findMyTeam();
         this.isUser = this.users.length > 0;
         this.cheerInfo = param1.cheer_info ? param1.cheer_info : {};
         this.cdTime = 0;
         this.beginCd();
      }
      
      private function beginCd() : void
      {
         this.clearCd();
         if(this.cdTime <= 0)
         {
            sendNotification(NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD,-1);
            return;
         }
         sendNotification(NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD,this.cdTime);
         this.cdTimerId = setInterval(this.doCdCount,1000);
      }
      
      private function doCdCount() : void
      {
         if(this.cdTime <= 0)
         {
            this.clearCd();
            sendNotification(NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD,-1);
            return;
         }
         --this.cdTime;
         sendNotification(NoticeConst.TEAM_GUILDSERVICEWAR_CLEARCD,this.cdTime);
      }
      
      private function clearCd() : void
      {
         if(this.cdTimerId != 0)
         {
            clearInterval(this.cdTimerId);
         }
         this.cdTimerId = 0;
      }
      
      public function getMyCheersInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_GETHISTORYCHEERINFO,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_GETHISTORYCHEERINFO));
      }
      
      private function getCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:GuildFightInfo = null;
         var _loc8_:GuildFightInfo = null;
         var _loc9_:GuildFightInfo = null;
         var _loc10_:GuildFightInfo = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_GETHISTORYCHEERINFO,this.getCheerInfoHandler);
         var _loc2_:Array = [16,8,4,2,1];
         var _loc3_:Object = {
            16:"3",
            8:"4",
            4:"5",
            2:"6"
         };
         var _loc4_:Object = {};
         for each(_loc5_ in _loc2_)
         {
            if(!(!param1.data[_loc5_] || !param1.data[_loc5_].cheer_info))
            {
               _loc6_ = param1.data[_loc5_].cheer_info;
               _loc7_ = null;
               for each(_loc8_ in this.fightResult["info_" + _loc5_])
               {
                  if(_loc8_.server_id == _loc6_.serverid && _loc8_.leaderId == _loc6_.team_leader)
                  {
                     _loc7_ = _loc8_;
                  }
               }
               _loc9_ = null;
               for each(_loc10_ in this.fightResult["info_" + int(_loc5_) / 2])
               {
                  if(_loc10_.order == (_loc8_.order - 1 >> 1) + 1)
                  {
                     _loc9_ = _loc8_;
                  }
               }
               if(_loc9_ == null)
               {
                  _loc6_.state = 0;
               }
               else if(param1.data[_loc5_].enter_next)
               {
                  _loc6_.state = 1;
               }
               else
               {
                  _loc6_.state = 2;
               }
               _loc4_[_loc3_[_loc5_]] = param1.data[_loc5_];
            }
         }
         openModule(ModuleName.MODULE_CHALLENGESUPPORT,true,_loc4_);
      }
      
      public function getReplay(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_GETREPLAYS,this.getReplayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_GETREPLAYS,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_GETREPLAYS,[param1]),param1.index + 1,param1.key * 2);
      }
      
      private function getReplayHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:GuildFightInfo = null;
         var _loc4_:GuildFightInfo = null;
         var _loc7_:GuildFightInfo = null;
         var _loc8_:* = undefined;
         var _loc9_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_TEAM_GUILDWAR_GETREPLAYS,this.getReplayHandler);
         var _loc2_:Object = param1.callbackParames[0];
         var _loc5_:int = _loc2_.index << 1;
         var _loc6_:int = _loc5_ + 1;
         for each(_loc7_ in this.fightResult["info_" + _loc2_.key * 2])
         {
            if(_loc7_.order - 1 == _loc5_)
            {
               _loc3_ = _loc7_;
            }
            else if(_loc7_.order - 1 == _loc6_)
            {
               _loc4_ = _loc7_;
            }
         }
         if(_loc3_ == null || _loc4_ == null)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.15"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            return;
         }
         for each(_loc8_ in param1.data)
         {
            for each(_loc9_ in _loc8_)
            {
               _loc9_.team1Name = _loc3_.teamName;
               _loc9_.team2Name = _loc4_.teamName;
            }
         }
         sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETREPLAYS,param1.data);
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
         var curID:int = int(MainData.getInstance().teamChallengeData.id);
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
         if(guilds.guild1 == data.last_players_01.guild_id && guilds.show_server1 == data.last_players_01.server_id)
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_GET_BATTLE_STRING_RECORD,this.getRecordHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GET_BATTLE_STRING_RECORD,new SocketCallback(NetConst.RE_TEAM_GET_BATTLE_STRING_RECORD,[param1,param2]),param1);
      }
      
      private function getRecordHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_GET_BATTLE_STRING_RECORD,this.getRecordHandler);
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
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD);
         }
         else if(param1.callbackParames[1] == 1)
         {
            sendNotification(NoticeConst.SC_TEAM_GUILDSERVICEWAR_GETRECORD,_loc2_);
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
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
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
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_GUILDWAR_SENDGUILDWARRESULT,this.sendWorldWarResultHandler);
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
      
      public function findUserFight() : Array
      {
         var _loc4_:GuildFightInfo = null;
         var _loc7_:* = undefined;
         var _loc8_:Array = null;
         var _loc9_:GuildFightInfo = null;
         var _loc10_:* = undefined;
         var _loc11_:int = 0;
         var _loc12_:int = 0;
         var _loc13_:GuildFightInfo = null;
         var _loc14_:int = 0;
         var _loc15_:int = 0;
         var _loc16_:Boolean = false;
         var _loc17_:Object = null;
         var _loc1_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc2_:Array = [];
         var _loc3_:Array = [16,8,4,2];
         var _loc5_:GuildFightInfo = null;
         var _loc6_:Boolean = false;
         for each(_loc7_ in _loc3_)
         {
            _loc8_ = this.fightResult["info_" + _loc7_];
            if(_loc8_)
            {
               for each(_loc9_ in _loc8_)
               {
                  _loc6_ = false;
                  for(_loc10_ in _loc9_.data.team_members)
                  {
                     if(_loc1_ == _loc9_.server_id && _loc10_ == MainData.getInstance().userData.uid)
                     {
                        _loc6_ = true;
                     }
                  }
                  if(_loc6_)
                  {
                     _loc11_ = _loc9_.order - 1;
                     _loc12_ = (_loc11_ & 1) == 0 ? int(_loc11_ + 1) : int(_loc11_ - 1);
                     _loc5_ = null;
                     for each(_loc13_ in _loc8_)
                     {
                        if(_loc13_.order == _loc12_ + 1)
                        {
                           _loc5_ = _loc13_;
                        }
                     }
                     if(_loc5_ == null)
                     {
                        _loc2_.push({"rank":_loc7_});
                     }
                     else
                     {
                        _loc14_ = _loc11_ >> 1;
                        _loc15_ = _loc7_ >> 1;
                        _loc4_ = null;
                        for each(_loc13_ in this.fightResult["info_" + _loc15_])
                        {
                           if(_loc13_.order == _loc14_ + 1)
                           {
                              _loc4_ = _loc13_;
                           }
                        }
                        if(_loc4_ != null)
                        {
                           _loc16_ = _loc4_.leaderId == _loc9_.leaderId && _loc4_.server_id == _loc9_.server_id;
                           _loc17_ = {};
                           _loc17_.rank = _loc7_;
                           _loc17_.team_name = _loc5_.teamName;
                           _loc17_.server_name = _loc5_.serverName;
                           _loc17_.win = _loc16_;
                           _loc17_.index = _loc14_;
                           _loc17_.key = _loc15_;
                           _loc2_.push(_loc17_);
                        }
                     }
                  }
               }
            }
         }
         return _loc2_;
      }
      
      public function findMyTeamUsers() : Array
      {
         var _loc4_:GuildFightInfo = null;
         var _loc5_:Boolean = false;
         var _loc6_:Dictionary = null;
         var _loc7_:String = null;
         var _loc8_:Array = null;
         var _loc9_:int = 0;
         var _loc1_:int = this.findMyRank();
         if(_loc1_ == -1)
         {
            return [];
         }
         var _loc2_:Array = this.fightResult["info_" + _loc1_];
         var _loc3_:int = int(MainData.getInstance().teamChallengeData.serverId);
         for each(_loc4_ in _loc2_)
         {
            _loc5_ = false;
            _loc6_ = new Dictionary();
            for(_loc7_ in _loc4_.data.team_members)
            {
               _loc6_[int(_loc7_)] = _loc4_.data.team_members[_loc7_];
               if(_loc3_ == _loc4_.server_id && int(_loc7_) == MainData.getInstance().userData.uid)
               {
                  _loc5_ = true;
               }
            }
            if(_loc5_)
            {
               _loc8_ = [];
               for each(_loc9_ in _loc4_.data.order)
               {
                  _loc8_.push(_loc6_[_loc9_]);
               }
               return _loc8_;
            }
         }
         return [];
      }
      
      public function findMyTeamPos() : Object
      {
         var _loc4_:GuildFightInfo = null;
         var _loc5_:Boolean = false;
         var _loc6_:Array = null;
         var _loc7_:* = undefined;
         var _loc1_:int = this.findMyRank();
         if(_loc1_ == -1)
         {
            return null;
         }
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc3_:Array = this.fightResult["info_" + _loc1_];
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = false;
            _loc6_ = [];
            for(_loc7_ in _loc4_.data.team_members)
            {
               if(_loc2_ == _loc4_.server_id && _loc7_ == MainData.getInstance().userData.uid)
               {
                  _loc5_ = true;
               }
            }
            if(_loc5_)
            {
               return {
                  "key":_loc1_,
                  "index":_loc4_.order - 1
               };
            }
         }
         return null;
      }
      
      public function findMyTeam() : GuildFightInfo
      {
         var _loc4_:GuildFightInfo = null;
         var _loc5_:* = undefined;
         var _loc1_:int = this.findMyRank();
         if(_loc1_ < 0)
         {
            return null;
         }
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc3_:Array = this.fightResult["info_" + _loc1_];
         for each(_loc4_ in _loc3_)
         {
            for(_loc5_ in _loc4_.data.team_members)
            {
               if(_loc2_ == _loc4_.server_id && _loc5_ == MainData.getInstance().userData.uid)
               {
                  return _loc4_;
               }
            }
         }
         return null;
      }
      
      public function findMyRank() : int
      {
         var _loc4_:* = undefined;
         var _loc5_:Array = null;
         var _loc6_:GuildFightInfo = null;
         var _loc7_:Boolean = false;
         var _loc8_:Array = null;
         var _loc9_:* = undefined;
         var _loc1_:Array = [16,8,4,2,1];
         var _loc2_:int = int(MainData.getInstance().teamChallengeData.serverId);
         var _loc3_:int = int.MAX_VALUE;
         for each(_loc4_ in _loc1_)
         {
            _loc5_ = this.fightResult["info_" + _loc4_];
            if(_loc5_)
            {
               for each(_loc6_ in _loc5_)
               {
                  _loc7_ = false;
                  _loc8_ = [];
                  for(_loc9_ in _loc6_.data.team_members)
                  {
                     if(_loc2_ == _loc6_.server_id && _loc9_ == MainData.getInstance().userData.uid)
                     {
                        _loc7_ = true;
                     }
                  }
                  if(_loc7_)
                  {
                     _loc3_ = Math.min(_loc3_,_loc4_);
                  }
               }
            }
         }
         if(_loc3_ == int.MAX_VALUE)
         {
            _loc3_ = -1;
         }
         return _loc3_;
      }
      
      public function changeOrder(param1:Array) : void
      {
         var _loc5_:* = undefined;
         var _loc2_:int = this.findMyRank();
         if(_loc2_ == -1)
         {
            return;
         }
         if(!this.isUser)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.16"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(!this.isLeader)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.17"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(this.getCurRank() < _loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.18"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         var _loc3_:Object = this.findMyTeamPos();
         if(_loc3_ == null || _loc3_.key == 1)
         {
            return;
         }
         var _loc4_:Array = [];
         for each(_loc5_ in param1)
         {
            _loc4_.push(_loc5_.uid);
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_GUILDWAR_CHANGE_ORDER,this.onChangeOrder);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_CHANGE_ORDER,new SocketCallback(NetConst.CS_TEAM_GUILDWAR_CHANGE_ORDER,[_loc3_.index,_loc3_.key,param1]),_loc3_.index + 1,_loc3_.key,_loc4_);
      }
      
      private function onChangeOrder(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.RE_TEAM_GUILDWAR_CHANGE_ORDER);
         sendNotification(NoticeConst.TEAM_GUILDWAR_REFRESH_USERS);
         this.users = param1.callbackParames[2];
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("TeamChallengeModule.19"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      public function update() : void
      {
         var _loc2_:String = null;
         if(this.cdTime > 0)
         {
            _loc2_ = StringUtil.substitute(Globalization.getString("crossServerTeam.18"),this.cdTime);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc1_:int = this.findMyRank();
         if(_loc1_ > this.round)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.20"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_GUILDWAR_UPDATE,this.onUpdate);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_UPDATE,new SocketCallback(NetConst.RE_TEAM_GUILDWAR_UPDATE));
      }
      
      public function onUpdate(param1:SocketDataEvent) : void
      {
         var xml:XML;
         var evt:SocketDataEvent = param1;
         if(evt.data == -1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.21"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         if(evt.data == -2)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.23"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         this.cdTime = int(xml.@cd_time_fresh.toString().split("|")[0]);
         this.beginCd();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_GUILDWAR_UPDATE,this.onUpdate);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("TeamChallengeModule.22"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
      }
      
      public function ifShowUpdateBtn() : Boolean
      {
         if(!this.isUser)
         {
            return false;
         }
         if(this.round == 1)
         {
            return false;
         }
         if(this.findMyRank() < this.round)
         {
            return false;
         }
         return true;
      }
      
      public function sendClearCd() : void
      {
         var xml:XML = null;
         var needGold:int = 0;
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var go:Function = function():void
         {
            BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_GUILDWAR_CLEAR_CD,onResponseClearCd);
            BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_GUILDWAR_CLEAR_CD,new SocketCallback(NetConst.RE_TEAM_GUILDWAR_CLEAR_CD));
         };
         var _check:Function = function():void
         {
            needNotAlertAddCdCost = (pop.cbAlertAgain as SwitchButton).isCheck;
         };
         xml = XmlManager.teamConquest.teamConquest.(@id == MainData.getInstance().teamChallengeData.id)[0];
         needGold = int(xml.@cd_cost);
         if(needGold > MainData.getInstance().userData.gold_num)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.25"),
               "textFormat":TextFormatLib.format_verdana_0xff0000_12px
            });
            return;
         }
         if(!this.needNotAlertAddCdCost)
         {
            pop = PopUpCenter.confirmSwitchShowWin(Core.popContainer,"TeamGuildChallengeClearCd",StringUtil.substitute(Globalization.getString("TeamChallengeModule.30"),needGold),function():void
            {
               go();
            },null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
            setTimeout(function():void
            {
               pop && Core.popContainer.addChild(pop);
            },100);
         }
         else
         {
            go();
         }
      }
      
      private function onResponseClearCd(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TEAM_GUILDWAR_CLEAR_CD,this.onResponseClearCd);
         if(!param1.data.isok)
         {
            return;
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("TeamChallengeModule.24"),
            "textFormat":TextFormatLib.format_0x00FF00_14px
         });
         this.cdTime = 0;
         this.beginCd();
      }
   }
}

