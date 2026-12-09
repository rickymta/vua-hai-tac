package game.modules.activity.proxy
{
   import game.data.MainData;
   import game.modules.activity.dataVo.GuildMemberDataVo;
   import game.modules.activity.utils.ActivityUtils;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ActivityGuildProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.activity.proxy.ActivityGuildInfoProxy";
      
      public static const GUILD_INFO_BACK:String = "game.modules.activity.proxy.guildInfoBack";
      
      private var _playersArr:Array = [];
      
      private var _membersArr:Array = [];
      
      public var guildInfoIsBack:Boolean = false;
      
      public var myGuildLevel:int;
      
      public var myGuildMembers:int;
      
      public var myGuildGroupRank:int;
      
      public var isPresent:Boolean;
      
      public var isDeputyPresent:Boolean;
      
      public function ActivityGuildProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get playersArr() : Array
      {
         return this._playersArr;
      }
      
      public function set playersArr(param1:Array) : void
      {
         this._playersArr = param1;
      }
      
      public function get membersArr() : Array
      {
         return this._membersArr;
      }
      
      public function set membersArr(param1:Array) : void
      {
         this._membersArr = param1;
      }
      
      public function getMyGuildInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(GUILD_INFO_BACK,this.getMyGuildInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_UNION_INFO_BYID,new SocketCallback(GUILD_INFO_BACK),MainData.getInstance().userData.guild_id);
      }
      
      private function getMyGuildInfoBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(GUILD_INFO_BACK,this.getMyGuildInfoBack);
         if(param1.data != "err")
         {
            this.guildInfoIsBack = true;
            this.myGuildLevel = int(param1.data.guild_level);
            this.myGuildMembers = int(param1.data.currMemberNum);
            this.myGuildGroupRank = int(param1.data.groupRank);
            _loc2_ = int(param1.data.president_uid);
            this.isPresent = MainData.getInstance().userData.uid == _loc2_ ? true : false;
            _loc3_ = param1.data.vicePresident;
            this.isDeputyPresent = false;
            for(_loc4_ in _loc3_)
            {
               if(MainData.getInstance().userData.uid == _loc4_)
               {
                  this.isDeputyPresent = true;
                  break;
               }
            }
         }
      }
      
      public function getMyGuildPlays() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_PLAYERS,this.getMyGuildPlayerBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_PLAYERS,new SocketCallback(NetConst.RE_GUILDCHALLENGE_PLAYERS));
      }
      
      private function getMyGuildPlayerBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:GuildMemberDataVo = null;
         var _loc4_:Date = null;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_PLAYERS,this.getMyGuildPlayerBack);
         if(param1.data != "err")
         {
            this._playersArr.length = 0;
            for each(_loc2_ in param1.data)
            {
               _loc3_ = new GuildMemberDataVo();
               _loc3_.uid = _loc2_.uid;
               _loc3_.uname = _loc2_.uname;
               _loc3_.fightNumber = _loc2_.fight_force;
               _loc3_.userLevel = _loc2_.level;
               _loc3_.contribute = _loc2_.contribute_data;
               _loc3_.curStatus = _loc2_.status;
               _loc4_ = TimeManager.setTimezoneOffset(_loc2_.last_login_time * 1000);
               _loc3_.lastLoginTime = _loc4_.time;
               this._playersArr.push(_loc3_);
            }
            this._playersArr.sortOn("fightNumber",Array.NUMERIC);
            sendNotification(NoticeConst.SC_GUILDCHALLENGE_PLAYERS);
         }
      }
      
      public function getMyGuildAllMembers(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_ALL,this.getMyGuildMemberBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_ALL,new SocketCallback(NetConst.RE_GUILDCHALLENGE_ALL),(param1 - 1) * ActivityUtils.LIST_NUM,ActivityUtils.LIST_NUM);
      }
      
      private function getMyGuildMemberBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:GuildMemberDataVo = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDCHALLENGE_ALL,this.getMyGuildMemberBack);
         if(param1.data != "err")
         {
            this._membersArr.length = 0;
            for each(_loc2_ in param1.data.data)
            {
               _loc3_ = new GuildMemberDataVo();
               _loc3_.uid = _loc2_.uid;
               _loc3_.uname = _loc2_.uname;
               _loc3_.userLevel = _loc2_.level;
               _loc3_.contribute = _loc2_.contribute_data;
               _loc3_.curStatus = _loc2_.status;
               _loc3_.isPlayer = false;
               _loc3_.lastLoginTime = _loc2_.last_login_time;
               this._membersArr.push(_loc3_);
            }
            this._membersArr.sortOn("userLevel",Array.DESCENDING | Array.NUMERIC);
            sendNotification(NoticeConst.SC_GUILDCHALLENGE_ALL);
         }
      }
      
      public function getFightForceByUid(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_FIGHTFORCE,this.getFightForceBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_FIGHTFORCE,new SocketCallback(NetConst.RE_GUILDCHALLENGE_FIGHTFORCE,[param1]),param1);
      }
      
      private function getFightForceBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:GuildMemberDataVo = null;
         var _loc4_:GuildMemberDataVo = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDCHALLENGE_FIGHTFORCE,this.getFightForceBack);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = new GuildMemberDataVo();
            _loc3_.uid = _loc2_;
            _loc3_.fightNumber = Number(param1.data);
            for each(_loc4_ in this._membersArr)
            {
               if(_loc2_ == _loc4_.uid)
               {
                  _loc3_.contribute = _loc4_.contribute;
                  _loc3_.userLevel = _loc4_.userLevel;
                  _loc3_.uname = _loc4_.uname;
                  _loc3_.curStatus = _loc4_.curStatus;
                  _loc3_.lastLoginTime = _loc4_.lastLoginTime;
                  break;
               }
            }
            sendNotification(NoticeConst.SC_GUILDCHALLENGE_FIGHTFORCE,_loc3_);
         }
      }
      
      public function savePlayers(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILDCHALLENGE_ADJUSTPLAYER,this.savePlayersBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDCHALLENGE_ADJUSTPLAYER,new SocketCallback(NetConst.RE_GUILDCHALLENGE_ADJUSTPLAYER),param1);
      }
      
      private function savePlayersBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILDCHALLENGE_ADJUSTPLAYER,this.savePlayersBack);
         if(param1.data == "ok")
         {
            this.getMyGuildPlays();
         }
         else if(param1.data == "no")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildChallenge.50"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.69"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function clearCD(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_CLEARUPDFMTCDBYGOLD,this.clearCDHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_CLEARUPDFMTCDBYGOLD,new SocketCallback(NetConst.CS_GUILDWAR_CLEARUPDFMTCDBYGOLD,[param1]));
      }
      
      private function clearCDHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_CLEARUPDFMTCDBYGOLD,this.clearCDHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().guildChallengeData.update_fmt_time = 0;
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_CLEARCD);
         }
         else if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.230"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(param1.data);
            MainData.getInstance().guildChallengeData.update_fmt_time = 0;
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_CLEARCD);
         }
      }
   }
}

