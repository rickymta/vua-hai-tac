package teamconquest.proxy
{
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class TeamConquestProxy extends Proxy
   {
      
      public static var NAME:String = "TeamConquestProxy";
      
      public var period:int;
      
      public var teamName:String;
      
      public var score:int;
      
      public var place:int;
      
      public var count:int;
      
      public var reMatchingCount:int;
      
      public var viewCount:int;
      
      public const pagePer:int = 10;
      
      public var currentPage:int = 1;
      
      public var maxTeam:int = 78;
      
      public var ranks:Array;
      
      public var remainCount:int;
      
      public var currentLevel:int;
      
      public var currentStar:int;
      
      public var maxLevel:int;
      
      public var maxStar:int;
      
      public var currentPlace:int;
      
      public var users:Array;
      
      public var userDic:Dictionary;
      
      public var opponents:Array;
      
      public var opponentDic:Dictionary;
      
      public var finish:Boolean = false;
      
      public var attackAddon:int = 0;
      
      public var defrencekAddon:int = 0;
      
      public var bloodAddon:int = 0;
      
      public var energyAddon:int = 0;
      
      public var teamId:int;
      
      public var remainStar:int;
      
      public var userCount:int = 0;
      
      public var champnion:Object;
      
      public var rankUsers:Array;
      
      public var takeCount:int = 0;
      
      public var couldBuyTakeCount:int = 0;
      
      public var allocaData:Object;
      
      public var currentAmies:Array;
      
      public var starDic:Dictionary = new Dictionary();
      
      public var takeing:Boolean = false;
      
      public var showContinueState:Boolean = false;
      
      public var windowMustOpen:Boolean = false;
      
      public var fighting:Boolean = false;
      
      public var conf:XML;
      
      private const _msgs:Array = [];
      
      public var couldBuyFailCount:uint;
      
      public var shouldShowAttr:Boolean;
      
      public var attrData:Object;
      
      public var shouldShowAttrOnly:Boolean;
      
      public var skipFight:Boolean;
      
      public var tempFightAlertText:String;
      
      public var maxPage:Number;
      
      public var isUser:Boolean;
      
      public var isLeader:Boolean;
      
      public var hadAddedViewCount:int = 0;
      
      public var hadAddedRemathchingCount:int = 0;
      
      private var teamPrize:Object;
      
      public var needNotAlertAddCost:Boolean = false;
      
      public var rankCd:Number = -1;
      
      public var leftLeader:int;
      
      public var rightLeader:int;
      
      public function TeamConquestProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this.userDic = new Dictionary();
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_INIT,this.reInit);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_GET_RANK,this.reRank);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_MATCHING,this.reMatching);
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_TEAM_CONQUEST_MATCHING,this.scReMatching);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CONQUEST_UPDATE_VIEW_COUNT,this.reAddViewCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CONQUEST_UPDATE_MATCH_COUNT,this.reAddMatchingCount);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_PK,this.rePk);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT,this.onAddViewCountEnd);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT,this.onAddMatchingCountEnd);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CONQUEST_NOTIFY_PK,this.onPk);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_TEAM_CONQUEST_UPDATA_MSG,this.onMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_UPDATA_MSG,this.onInitMsg);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TEAM_CONQUEST_UPDATA_FIGHT_INFO,this.onUpdateFightInfo);
      }
      
      public function get msgs() : Array
      {
         return this._msgs;
      }
      
      private function onMsg(param1:SocketDataEvent) : void
      {
         this.msgs.push(param1.data);
         sendNotification(NoticeConst.TEAM_CONQUEST_UPDATE_MSG);
      }
      
      public function init() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_INIT,new SocketCallback(NetConst.RE_TEAM_CONQUEST_INIT));
      }
      
      public function reInit(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc2_:Object = param1.data;
         var _loc3_:Object = {};
         this.period = _loc2_.active_id;
         this.teamName = _loc2_.team_name;
         this.score = _loc2_.score;
         this.count = _loc2_.mach_count;
         this.reMatchingCount = _loc2_.remach_count;
         this.viewCount = _loc2_.view_count;
         this.hadAddedViewCount = _loc2_.buy_view_count;
         this.hadAddedRemathchingCount = _loc2_.buy_rematch_count;
         this.users = [];
         this.userDic = new Dictionary();
         this.isUser = false;
         this.isLeader = false;
         for each(_loc4_ in _loc2_.team_members)
         {
            _loc5_ = {};
            _loc5_.uid = _loc4_.uid;
            _loc5_.htid = XmlManager.roleConfHash[_loc4_.utid].@htid;
            _loc5_.level = _loc4_.level;
            _loc5_.uname = _loc4_.uname;
            _loc5_.fightNum = _loc4_.fight_force;
            this.users.push(_loc5_);
            this.userDic[_loc5_.uid] = _loc5_;
            if(_loc5_.uid == MainData.getInstance().userData.uid)
            {
               this.isUser = true;
            }
         }
         this.isLeader = false;
         this.leftLeader = 0;
         if(this.isUser)
         {
            this.isLeader = MainData.getInstance().userData.uid == _loc2_.team_leader_id;
            this.leftLeader = _loc2_.team_leader_id;
         }
         sendNotification(NoticeConst.RE_TEAM_CONQUEST_INIT);
         this.opponents = null;
         this.opponentDic = null;
         if(Boolean(_loc2_.match_team_info) && Boolean(_loc2_.match_team_info.match_team_info))
         {
            this.opponents = [];
            this.opponentDic = new Dictionary();
            for each(_loc4_ in _loc2_.match_team_info.match_team_info)
            {
               _loc5_ = {};
               _loc5_.uid = _loc4_.uid;
               _loc5_.htid = XmlManager.roleConfHash[_loc4_.utid].@htid;
               _loc5_.level = _loc4_.level;
               _loc5_.uname = _loc4_.uname;
               this.opponents.push(_loc5_);
               this.opponentDic[_loc5_.uid] = _loc5_;
            }
            this.rightLeader = _loc2_.match_team_leader_id;
         }
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_UPDATA_MSG,new SocketCallback(NetConst.RE_TEAM_CONQUEST_UPDATA_MSG));
      }
      
      private function onInitMsg(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         this.msgs.length = 0;
         for each(_loc2_ in param1.data)
         {
            this.msgs.push(_loc2_);
         }
         sendNotification(NoticeConst.TEAM_CONQUEST_UPDATE_MSG);
         this.rank(1);
      }
      
      public function rank(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_GET_RANK,new SocketCallback(NetConst.RE_TEAM_CONQUEST_GET_RANK,[param1]),param1 - 1);
      }
      
      public function reRank(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc2_:Object = param1.data;
         this.ranks = _loc2_.info;
         var _loc3_:int = 0;
         this.currentPage = param1.callbackParames[0];
         for each(_loc4_ in this.ranks)
         {
            _loc4_.place = (this.currentPage - 1) * this.pagePer + ++_loc3_;
         }
         this.maxPage = _loc2_.allpagecount;
         this.place = _loc2_.selfrank;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_RANK);
      }
      
      public function matching(param1:Boolean) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_MATCHING,new SocketCallback(NetConst.RE_TEAM_CONQUEST_MATCHING,[param1]),param1 ? 2 : 1);
      }
      
      public function reMatching(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:uint = 0;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:uint = 0;
         if(param1.data.opok)
         {
            _loc2_ = param1.data;
            if(param1.callbackParames[0])
            {
               --this.reMatchingCount;
            }
            else
            {
               --this.count;
            }
            this.opponents = [];
            this.opponentDic = new Dictionary();
            for each(_loc3_ in _loc2_.match_team_info)
            {
               _loc4_ = {};
               _loc4_.uid = _loc3_.uid;
               _loc4_.htid = XmlManager.roleConfHash[_loc3_.utid].@htid;
               _loc4_.level = _loc3_.level;
               _loc4_.uname = _loc3_.uname;
               this.opponents.push(_loc4_);
               this.opponentDic[_loc4_.uid] = _loc4_;
            }
            this.rightLeader = _loc2_.match_team_leader_id;
            sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS);
            sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
            MainData.getInstance().teamChallengeData.isReMatched = true;
         }
         else
         {
            _loc5_ = "";
            _loc6_ = "";
            if(param1.callbackParames[0])
            {
               if(param1.data.err_code == "matching")
               {
                  _loc6_ = param1.data.mathing_user;
                  _loc5_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.10"),_loc6_);
               }
               else if(param1.data.err_code == "rematched")
               {
                  _loc7_ = param1.data.mathed_cd * 1000;
                  _loc8_ = Number(TimeManager.getInstance().getTime());
                  _loc9_ = uint((_loc7_ - _loc8_) / 1000);
                  _loc6_ = param1.data.mathed_user;
                  _loc5_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.7"),_loc6_,_loc9_);
               }
            }
            else if(param1.data.err_code == "matching")
            {
               _loc6_ = param1.data.mathing_user;
               _loc5_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.2"),_loc6_);
            }
            else if(param1.data.err_code == "matched")
            {
               _loc10_ = param1.data.mathed_cd * 1000;
               _loc11_ = Number(TimeManager.getInstance().getTime());
               _loc12_ = uint((_loc10_ - _loc11_) / 1000);
               _loc6_ = param1.data.mathed_user;
               _loc5_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.9"),_loc6_,_loc12_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc5_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.CROSSERVER_TEAM_REFRESH_FIGHTBTN);
         }
      }
      
      public function scReMatching(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(param1.data.opok)
         {
            _loc2_ = param1.data;
            this.opponents = [];
            this.opponentDic = new Dictionary();
            for each(_loc3_ in _loc2_.match_team_info)
            {
               _loc4_ = {};
               _loc4_.uid = _loc3_.uid;
               _loc4_.htid = XmlManager.roleConfHash[_loc3_.utid].@htid;
               _loc4_.level = _loc3_.level;
               _loc4_.uname = _loc3_.uname;
               this.opponents.push(_loc4_);
               this.opponentDic[_loc4_.uid] = _loc4_;
            }
            this.rightLeader = _loc2_.match_team_leader_id;
            sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS);
            sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
            MainData.getInstance().teamChallengeData.isReMatched = true;
         }
         else if(param1.data.err_code == "mathing")
         {
            _loc5_ = param1.data.mathing_user;
            _loc6_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.2"),_loc5_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc6_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            return;
         }
      }
      
      public function addViewCount(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_ADD_VIEW_COUNT,new SocketCallback(NetConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT,[param1,param2]),param1);
      }
      
      public function reAddViewCount(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         this.hadAddedViewCount += Math.max(0,param1.data.cur_view_count - this.viewCount);
         this.viewCount = _loc2_.cur_view_count;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
         sendNotification(NoticeConst.RE_TEAM_CONQUEST_ADD_VIEW_COUNT);
      }
      
      private function onAddViewCountEnd(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[1];
      }
      
      public function addMatchingCount(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_ADD_MATCH_COUNT,new SocketCallback(NetConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT,[param1,param2]),param1);
      }
      
      public function reAddMatchingCount(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = param1.data;
         this.hadAddedRemathchingCount += Math.max(0,param1.data.cur_rematch_count - this.reMatchingCount);
         this.reMatchingCount = param1.data.cur_rematch_count;
         this.count = param1.data.cur_match_count;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
         sendNotification(NoticeConst.RE_TEAM_CONQUEST_ADD_MATCH_COUNT);
      }
      
      private function onAddMatchingCountEnd(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[1];
      }
      
      public function pk() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_PK,new SocketCallback(NetConst.RE_TEAM_CONQUEST_PK));
      }
      
      public function rePk(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         if(!param1.data.opok)
         {
            if(param1.data.err_code == "pking")
            {
               _loc2_ = param1.data.pking_user;
               _loc3_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.3"),_loc2_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc3_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               return;
            }
         }
      }
      
      private function onPk(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data.reward.belly;
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param1.data.reward.experience;
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.reward.prestige;
         sendNotification(NoticeConst.CS_PLAY_CROSSTEAM_BATTLE_RECORD,param1.data.brid);
         this.opponents = null;
         this.opponentDic = null;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_HUMANS);
         this.score = param1.data.curscore;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_GENERAL);
         this.place = param1.data.selfrank;
         sendNotification(NoticeConst.TEAM_CONQUEST_REFRESH_ONLY_PLACE);
      }
      
      public function updateFightInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TEAM_CONQUEST_UPDATA_FIGHT_INFO,new SocketCallback(NetConst.RE_TEAM_CONQUEST_UPDATA_FIGHT_INFO));
      }
      
      private function onUpdateFightInfo(param1:SocketDataEvent) : void
      {
         if(param1.data == "no_rect")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("TeamChallengeModule.29"),
               "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
            });
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("TeamConquest.37"),
            "point":new Point((Core.stgW >> 1) - 60,(Core.stgH >> 1) - 80)
         });
         MainData.getInstance().teamChallengeData.resetTeamConquestCdTime();
      }
      
      public function getLookWindow() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CROSS_LOOK_WINDOW,this.reGetLookInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_CROSS_LOOK_WINDOW,new SocketCallback(NetConst.RE_CROSS_LOOK_WINDOW));
      }
      
      private function reGetLookInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:String = null;
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:uint = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CROSS_LOOK_WINDOW,this.reGetLookInfo);
         if(param1.data != "err")
         {
            if(param1.data.opok)
            {
               if(param1.data.length == 0)
               {
                  return;
               }
               _loc2_ = param1.data;
               openModule(ModuleName.CROSSTEAM_LOOK_INFOWINDOW,true,_loc2_,true,true);
            }
            else if(param1.data.err_code)
            {
               _loc3_ = "";
               _loc4_ = "";
               if(param1.data.err_code == "viewed")
               {
                  _loc5_ = param1.data.mathed_cd * 1000;
                  _loc6_ = Number(TimeManager.getInstance().getTime());
                  _loc7_ = uint((_loc5_ - _loc6_) / 1000);
                  _loc3_ = param1.data.mathed_user;
                  _loc4_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.1"),_loc3_,_loc7_);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc4_,
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
                  return;
               }
               if(param1.data.err_code == "view")
               {
                  _loc3_ = param1.data.view_user;
                  _loc4_ = StringUtil.substitute(Globalization.getString("crossserverTeamLook.8"),_loc3_);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc4_,
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
         }
      }
   }
}

