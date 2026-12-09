package choiceness.mvc.proxy
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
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
      
      public static const NAME:String = "choiceness.game.modules.serviceChallenge.ServiceChallengeProxy";
      
      public static const SENCE_GOOD:int = 1;
      
      public static const SENCE_BAD:int = 2;
      
      private var _fitDic:Dictionary;
      
      private var fightResult_good:Object;
      
      private var fightResult_bad:Object;
      
      private var _round:int;
      
      private var _server_id:int;
      
      private var _userInfo:Object;
      
      private var _cheerInfo:Object;
      
      private var _cheerNumDic:Dictionary;
      
      public function ServiceChallengeProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._fitDic = new Dictionary();
         this._cheerNumDic = new Dictionary();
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
      }
      
      private function sendWorldWarResultHandler(param1:SocketDataEvent) : void
      {
         var _loc6_:String = null;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc2_:int = int(param1.data.round);
         var _loc3_:int = int(MainData.getInstance().peakFightData.id);
         var _loc4_:int = this.parseRoundToRank(param1.data.now);
         this._round = MainData.getInstance().peakFightData.id;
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
                        if(this._fitDic[_loc7_.uid + "_" + _loc8_])
                        {
                           if(_loc2_ == 4 && param1.data[_loc6_].rank == _loc4_)
                           {
                              _loc5_.push(this._fitDic[_loc7_.uid + "_" + _loc8_]);
                           }
                           UserFightInfo(this._fitDic[_loc7_.uid + "_" + _loc8_]).updateData(_loc7_);
                           this.parserReplay([this._fitDic[_loc7_.uid + "_" + _loc8_]]);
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
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_SENDFIGHTRSULT,param1.data.team);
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
      
      public function getUserFightInfoByIndex(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Array = [32,16,8,4,2];
         var _loc7_:int = _loc6_.indexOf(param3) + (param1 >= 5 ? 3 : 1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getworldpeakreplay);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,[-1]),param1,_loc7_,param2 + 1);
      }
      
      public function getUserinfoByIndex(param1:int, param2:int, param3:int, param4:int) : Array
      {
         var endIndex:int = 0;
         var startIndex:int = param1;
         var rank:int = param2;
         var numPerGroup:int = param3;
         var round:int = param4;
         var ranks:Array = this.fightResult_good["info_" + rank];
         startIndex *= numPerGroup;
         endIndex = numPerGroup + startIndex;
         var obj:Array = ranks.filter(function filter(param1:*, param2:int, param3:Array):Boolean
         {
            return startIndex < param1.order && param1.order <= endIndex;
         });
         return obj;
      }
      
      private function getworldpeakreplay(param1:SocketDataEvent) : void
      {
         var _loc3_:Array = null;
         var _loc4_:Object = null;
         var _loc2_:int = int(param1.callbackParames[0]);
         if(_loc2_ != -1)
         {
            return;
         }
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getworldpeakreplay);
         if(param1.error == "ok")
         {
            _loc3_ = [];
            for each(_loc4_ in param1.data.replay)
            {
               _loc3_.push(_loc4_);
            }
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_SHOWREPLAY,{"data":_loc3_});
         }
      }
      
      public function getSelfUserFightInfo() : UserFightInfo
      {
         var _loc1_:int = int(MainData.getInstance().userData.uid);
         var _loc2_:int = int(Config.serverID.replace("game",""));
         return this._fitDic[_loc1_ + "_" + _loc2_] as UserFightInfo;
      }
      
      public function getClearCDNeedGold() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         return xml.@cd_cost;
      }
      
      public function getCheerWinTimes() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         return xml.@cheer_win_times;
      }
      
      public function getSendTime() : Array
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         return String(xml.@popular_send_time).split("|");
      }
      
      public function isPopularSend() : Boolean
      {
         var _loc1_:Number = Number(TimeManager.getInstance().getTime());
         var _loc2_:Array = this.getSendTime();
         var _loc3_:Date = new Date();
         var _loc4_:Number = int(String(_loc2_[0]).substr(0,2));
         var _loc5_:Number = int(String(_loc2_[0]).substr(2,2));
         var _loc6_:Number = int(String(_loc2_[0]).substr(4,2));
         _loc3_.setHours(_loc4_,_loc5_,_loc6_);
         var _loc7_:Date = new Date();
         _loc4_ = int(String(_loc2_[1]).substr(0,2));
         _loc5_ = int(String(_loc2_[1]).substr(2,2));
         _loc6_ = int(String(_loc2_[1]).substr(4,2));
         _loc7_.setHours(_loc4_,_loc5_,_loc6_);
         return _loc1_ >= _loc3_.getTime() && _loc1_ <= _loc7_.getTime();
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
         var _loc2_:int = int(MainData.getInstance().peakFightData.id);
         return PeakFightState.getCurrState(_loc2_) == param1;
      }
      
      public function checkTimeBeforeAtStopCheerTime() : Boolean
      {
         var time:String;
         var dt:Date;
         var xml:XML;
         var curID:int = 0;
         var rank:int = 0;
         curID = int(MainData.getInstance().peakFightData.id);
         rank = PeakFightState.getCurrState(curID);
         if(!this.getFight(rank))
         {
            return false;
         }
         time = this.getStartTimeByRank(int(rank));
         dt = ServiceChallengeState.parseStringToTime(time);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         dt.seconds -= int(xml.@cheer_FreezeTime);
         return TimeManager.getInstance().getTime() < dt.getTime();
      }
      
      public function checkTimeByCheer() : Boolean
      {
         var startTime:String;
         var endTime:String;
         var startDt:Date;
         var endDt:Date;
         var xml:XML;
         var curID:int = 0;
         var rank:int = 0;
         var curTime:Number = NaN;
         curID = int(MainData.getInstance().peakFightData.id);
         rank = PeakFightState.getCurrState(curID);
         if(!this.getFight(rank))
         {
            return false;
         }
         startTime = this.getStartTimeByRank(int(rank));
         endTime = this.getEndTimeByRank(int(rank - 1));
         startDt = ServiceChallengeState.parseStringToTime(startTime);
         endDt = ServiceChallengeState.parseStringToTime(endTime);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         startDt.seconds -= int(xml.@cheer_FreezeTime);
         curTime = Number(TimeManager.getInstance().getTime());
         return curTime >= endDt.getTime() && curTime <= startDt.getTime();
      }
      
      public function checkTimeBySee(param1:int) : Boolean
      {
         var curID:int = 0;
         var startTime:String = null;
         var endTime:String = null;
         var startDt:Date = null;
         var endDt:Date = null;
         var xml:XML = null;
         var curTime:Number = NaN;
         var rank:int = param1;
         curID = int(MainData.getInstance().peakFightData.id);
         startTime = this.getStartTimeByRank(int(rank));
         endTime = this.getEndTimeByRank(int(rank));
         startDt = ServiceChallengeState.parseStringToTime(startTime);
         endDt = ServiceChallengeState.parseStringToTime(endTime);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         curTime = Number(TimeManager.getInstance().getTime());
         return curTime >= startDt.getTime();
      }
      
      public function checkTimeInStartPK() : Boolean
      {
         var _loc1_:int = int(MainData.getInstance().peakFightData.id);
         var _loc2_:int = PeakFightState.getCurrState(_loc1_);
         if(!this.getFight(_loc2_))
         {
            return false;
         }
         var _loc3_:String = this.getStartTimeByRank(int(_loc2_));
         var _loc4_:Date = ServiceChallengeState.parseStringToTime(_loc3_);
         return TimeManager.getInstance().getTime() >= _loc4_.getTime();
      }
      
      private function getFight(param1:int) : Boolean
      {
         if(param1 > 7 || param1 < 1)
         {
            return false;
         }
         return true;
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
         var rank:int = param1;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         time = [];
         time = String(xml.@first_Time).split(",");
         return time[rank].split("|")[0];
      }
      
      public function getEndTimeByRank(param1:int) : String
      {
         var curID:int = 0;
         var xml:XML = null;
         var time:Array = null;
         var rank:int = param1;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         time = [];
         time = String(xml.@first_Time).split(",");
         return time[rank].split("|")[1];
      }
      
      public function getBattleGapTime() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         return int(xml.@battle_gap_time);
      }
      
      public function getCheerPrizeID() : int
      {
         var curID:int = 0;
         var xml:XML = null;
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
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
         curID = int(MainData.getInstance().peakFightData.id);
         xml = XmlManager.getXml("peak_fight").children().(@id == curID)[0];
         return int(xml.@cheer_CostBelly);
      }
      
      public function getCheerID(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:Number = Number(MainData.getInstance().serviceChallengeData.cheer_time);
         var _loc4_:Number = Number(TimeManager.getInstance().getTime());
         var _loc5_:int = int(MainData.getInstance().peakFightData.id);
         var _loc6_:int = PeakFightState.getCurrState(_loc5_);
         var _loc7_:Array = [32,16,8,4,2,1];
         if(param1 == _loc7_[_loc6_])
         {
            _loc2_ = int(MainData.getInstance().serviceChallengeData.cheer_uid);
         }
         return _loc2_;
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
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_LEAVE);
         }
      }
      
      public function cheer(param1:int, param2:int, param3:int, param4:int, param5:int, param6:int, param7:int) : void
      {
         var _loc8_:UserFightInfo = this._fitDic[param2 + "_" + param5];
         var _loc9_:int = int(MainData.getInstance().peakFightData.id);
         var _loc10_:Array = [32,16,8,4,2,1];
         var _loc11_:int = _loc10_.indexOf(param3) + (param1 == 5 ? 2 : 0);
         var _loc12_:String = ServiceChallengeState.getWhichChallengeState(_loc9_);
         param5 = _loc12_ == ServiceChallengeState.STATE_INNERSERVICE ? 0 : param5;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_CHEER,this.cheerHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_CHEER,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_CHEER,[param3,param2]),param1,_loc11_,param7,param6);
      }
      
      private function cheerHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_CHEER,this.cheerHandler);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            MainData.getInstance().serviceChallengeData.cheer_uid = _loc3_;
            MainData.getInstance().serviceChallengeData.cheer_time = TimeManager.getInstance().getTime();
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - this.getCheerNeedBelly();
            this.updateUserInfo();
            this.updateMyCheerInfo();
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_CHEER,_loc3_);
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
      
      public function getFightResult(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETINFO,this.getFightResultHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETINFO,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETINFO),param1);
      }
      
      private function getFightResultHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETINFO,this.getFightResultHandler);
         if(param1.error == "ok")
         {
            if(param1.data.length == 0)
            {
               sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_SENDFIGHTRSULT,this.fightResult_good);
               return;
            }
            if(param1.data["pro_info"].length == 0)
            {
               return;
            }
            this._round = MainData.getInstance().peakFightData.id;
            _loc2_ = int(param1.data.session);
            this.resetObj();
            param1.data["pro_info"] && this.parserFightData(param1.data["pro_info"],this.fightResult_good);
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_SENDFIGHTRSULT,this.fightResult_good);
         }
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
         return PeakFightState.getCurrState(param1);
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
                  this._fitDic[_loc8_.uid + "_" + this.parseServerID(_loc8_.server_id)].fightForce[_loc7_] = _loc8_.fightForce;
               }
               else
               {
                  UserFightInfo(param1[_loc3_]).fightForce[_loc7_] = _loc8_.fightForce;
                  this._fitDic[_loc9_.uid + "_" + this.parseServerID(_loc9_.server_id)].fightForce[_loc7_] = _loc9_.fightForce;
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
            this._fitDic[_loc5_.uid + "_" + _loc5_.server_id] = _loc5_;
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,this.getCheerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO));
      }
      
      private function getCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,this.getCheerInfoHandler);
         for(_loc2_ in param1.data)
         {
            _loc3_ = {};
            _loc4_ = this.parseServerID(param1.data[_loc2_].serverid);
            param1.data[_loc2_].server_id = _loc4_;
            _loc3_ = this.fightResult_good;
            _loc5_ = this.parseRoundToRank(int(_loc2_));
            param1.data[_loc2_].state = 1;
         }
         if(param1.data != "err")
         {
            openModule(ModuleName.KINGPEAK_MATCHSUPPORT_MODULE,false,param1.data);
         }
      }
      
      public function clearCD() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_CLEARPROMOTIONUPDATECD,this.clearCDHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_CLEARPROMOTIONUPDATECD,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_CLEARPROMOTIONUPDATECD));
      }
      
      public function updateInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO,this.updateInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO,new SocketCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO));
      }
      
      private function updateInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO,this.updateInfoHandler);
         if(param1.data != "err")
         {
            MainData.getInstance().serviceChallengeData.update_fmt_time = TimeManager.getInstance().getTime() / 1000;
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_UPDATEUSERFIGHTINFO);
            this.updateUserInfo();
         }
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_CLEARPROMOTIONUPDATECD,this.clearCDHandler);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this.getClearCDNeedGold();
            MainData.getInstance().serviceChallengeData.update_fmt_time = 0;
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_CLEARCD);
         }
      }
      
      override public function onRemove() : void
      {
         super.onRemove();
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_SENDWORLDWARRESULT,this.sendWorldWarResultHandler);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getMyCheerDataHandler);
      }
      
      private function resetObj() : void
      {
         var _loc1_:String = null;
         var _loc2_:String = null;
         var _loc3_:String = null;
         for(_loc1_ in this.fightResult_good)
         {
            delete this.fightResult_good[_loc1_];
         }
         for(_loc2_ in this.fightResult_bad)
         {
            delete this.fightResult_bad[_loc2_];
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
         for(_loc3_ in this._fitDic)
         {
            this._fitDic[_loc3_].clear();
            delete this._fitDic[_loc3_];
         }
      }
      
      public function dispose() : void
      {
         this.resetObj();
         this.fightResult_good = null;
         this.fightResult_bad = null;
         this._fitDic = null;
      }
      
      public function getMyFightInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERFIGHTRECORD,this.getMyFightInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETUSERFIGHTRECORD,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERFIGHTRECORD));
      }
      
      private function getMyFightInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERFIGHTRECORD,this.getMyFightInfoHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_MYFIGHTINFO,{"data":param1.data});
         }
      }
      
      public function getUserInfo() : void
      {
         this.updateUserInfo();
         this.updateMyCheerInfo();
      }
      
      public function updateUserInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO,this.getUserInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_GETUSER_PEAKINFO,new SocketCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO));
      }
      
      private function getUserInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO,this.getUserInfoHandler);
         if(param1.error == "ok")
         {
            this._userInfo = param1.data;
            MainData.getInstance().serviceChallengeData.update_fmt_time = param1.data.last_update_time;
         }
      }
      
      public function updateMyCheerInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,this.getUpdateCheerInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO));
      }
      
      private function getUpdateCheerInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERHISTORYINFO,this.getUpdateCheerInfoHandler);
         if(param1.error == "ok")
         {
            for(_loc2_ in param1.data)
            {
               _loc3_ = {};
               _loc4_ = this.parseServerID(param1.data[_loc2_].serverid);
               param1.data[_loc2_].server_id = _loc4_;
               _loc3_ = this.fightResult_good;
               _loc5_ = this.parseRoundToRank(int(_loc2_));
               param1.data[_loc2_].state = 1;
            }
            this._cheerInfo = param1.data;
         }
      }
      
      public function getUserInfoData() : Object
      {
         return this._userInfo;
      }
      
      public function getMyCheerInfoData() : Object
      {
         return this._cheerInfo;
      }
      
      public function getLastTime() : Number
      {
         return Number(MainData.getInstance().serviceChallengeData.update_fmt_time);
      }
      
      public function sendPopularGift(param1:Array, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Array = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_SENDPOPULARGIFT,this.sendPopularGiftHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_SENDPOPULARGIFT,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_SENDPOPULARGIFT,[param2,param5,param4]),param1,param3,param4);
      }
      
      private function sendPopularGiftHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_SENDPOPULARGIFT,this.sendPopularGiftHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = param1.data;
            for(_loc6_ in _loc5_)
            {
               if(_loc5_[_loc6_])
               {
                  _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("peakFightRank.25"),
                  "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
               });
            }
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_GETGIFT,[_loc2_,_loc3_,_loc4_]);
         }
      }
      
      public function getCheerNumData(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Array = [32,16,8,4,2];
         var _loc7_:int = _loc6_.indexOf(param3) + (param1 >= 5 ? 3 : 1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getCheerNumDataHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,[param2,param3 / 2]),param1,_loc7_,param2 + 1);
      }
      
      private function getCheerNumDataHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getCheerNumDataHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(_loc2_ == -1)
         {
            return;
         }
         if(param1.error == "ok")
         {
            _loc4_ = [];
            for each(_loc5_ in param1.data.cheer_num)
            {
               _loc4_.push(_loc5_);
            }
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_GETCHEERNUM,{
               "index":_loc2_,
               "rank":_loc3_,
               "arr":_loc4_
            });
         }
      }
      
      public function getMyCheerData() : void
      {
         var _loc1_:int = this.parseRoundToRank(MainData.getInstance().peakFightData.id);
         if(_loc1_ >= 7)
         {
            this.getMyCheerDataByIndex(5,0,2,32,0);
         }
         else
         {
            this.getMyCheerDataByIndex(5,0,4,16,0);
            this.getMyCheerDataByIndex(5,1,4,16,0);
         }
      }
      
      private function getMyCheerDataByIndex(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         var _loc6_:Array = [32,16,8,4,2];
         var _loc7_:int = _loc6_.indexOf(param3) + (param1 >= 5 ? 3 : 1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,this.getMyCheerDataHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETWORLDPEAKREPLAY,[param2]),param1,_loc7_,param2 + 1);
      }
      
      private function getMyCheerDataHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = [];
            for each(_loc3_ in param1.data.replay)
            {
               _loc2_.push(_loc3_);
            }
            _loc4_ = int(param1.callbackParames[0]);
            if(_loc4_ == -1)
            {
               return;
            }
            for each(_loc5_ in param1.data.cheer_num)
            {
               if(_loc5_[1])
               {
                  this._cheerNumDic[_loc5_[1]] = _loc5_;
               }
            }
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_CHEERNUM);
         }
      }
      
      public function getselectInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO,this.getselectInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_GETSELECT_INFO,new SocketCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO));
      }
      
      private function getselectInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO,this.getselectInfoHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_GETSELECTINFO,{"data":param1.data});
         }
      }
      
      public function seeGift(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERRECEIVEPOPULARINFO,this.seeGiftHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAK_CHOICENESS_GETUSERRECEIVEPOPULARINFO,new SocketCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERRECEIVEPOPULARINFO),param1,param2);
      }
      
      private function seeGiftHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAK_CHOICENESS_GETUSERRECEIVEPOPULARINFO,this.seeGiftHandler);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_KINGPEAK_CHOICENESS_SEEGIFT,{"data":param1.data});
         }
      }
      
      public function get cheerNumDic() : Dictionary
      {
         return this._cheerNumDic;
      }
      
      public function get fitDic() : Dictionary
      {
         return this._fitDic;
      }
   }
}

