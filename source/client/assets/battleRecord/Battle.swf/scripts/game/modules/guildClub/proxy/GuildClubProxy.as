package game.modules.guildClub.proxy
{
   import game.data.MainData;
   import game.modules.guildClub.FeastUtil;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class GuildClubProxy extends Proxy
   {
      
      public static const NAME:String = "GuildClubProxy";
      
      public static var isAlready:Boolean = false;
      
      private var _guildDefendRankData:Object = {};
      
      private var _goldNum:int;
      
      public function GuildClubProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_HOLD_BANQUET_GUILD_DEFEND,this.returnHoldBanquet);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_REFRESHBANQUET,this.returnRefreshBanquet);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_ENDBANQUET,this.returnEndBanquet);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_CONTRIBUTEGOLD + "club",this.returnContributeGold);
         BabelTimeSocket.getInstance().regCallback("GuildClubProxy_checkBanquet",this.returnCheckBanquet);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_GUILD_STARTBANQUET,this.startBanquet);
         BabelTimeSocket.getInstance().regCallback("re.guild.expel",this.guildExpel);
         BabelTimeSocket.getInstance().regCallback("guild.banquetReady",this.banquetReadyEvent);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_CLEARCD,this.clearGuildDefendCdBack);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_RANK,this.getGuildDefendRankBack);
         BabelTimeSocket.getInstance().regCallback("sc.guildDefend.pushRank",this.getGuildDefendPushBack);
      }
      
      private function banquetReadyEvent(param1:SocketDataEvent) : void
      {
         FeastUtil.setFeastTime(Number(param1.data));
      }
      
      private function guildExpel(param1:SocketDataEvent) : void
      {
         MainData.getInstance().userData.guild_id = 0;
         MainData.getInstance().userData.guild_name = "";
         sendNotification(NoticeConst.SC_GUILD_EXPEL);
      }
      
      private function startBanquet(param1:SocketDataEvent) : void
      {
         var _loc2_:Number = TimeManager.setTimezoneOffset(param1.data[0] * 1000).time;
         sendNotification(NoticeConst.SC_GUILD_STARTBANQUET,[_loc2_,0]);
      }
      
      public function contributeGold(param1:int, param2:String) : void
      {
         this._goldNum = param1;
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_CONTRIBUTEGOLD,new SocketCallback(NetConst.RE_GUILD_CONTRIBUTEGOLD + "club",[param2]),param1);
      }
      
      public function returnContributeGold(param1:SocketDataEvent) : void
      {
         if(param1.data.err == "exceed")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Globalization.330")});
            return;
         }
         if(param1.data.err == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this._goldNum;
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.prestige;
            PopUpCenter.alertWin(param1.callbackParames[0]);
            AppFacade.instance.sendNotification(NoticeConst.CS_GUILD_GETMEMEBER);
         }
         sendNotification(NoticeConst.SC_GUILD_CONTRIBUTEGOLD);
      }
      
      public function holdBanquet(param1:Object) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_HOLD_BANQUET_GUILD_DEFEND,new SocketCallback(NetConst.RE_HOLD_BANQUET_GUILD_DEFEND),param1.time,param1.check);
      }
      
      public function returnHoldBanquet(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         switch(param1.data.opcode)
         {
            case "ok":
               _loc2_ = Globalization.getString("Globalization.331");
               break;
            case "hold":
               _loc2_ = Globalization.getString("Globalization.332");
               break;
            case "lack_reward_point":
               _loc2_ = "";
         }
         var _loc3_:Number = TimeManager.getInstance().getTime();
         var _loc4_:Date = TimeManager.setTimezoneOffset(param1.data.guildboss_starttime * 1000);
         var _loc5_:Number = _loc4_.time;
         MainData.getInstance().guildData.guildboss_starttime = _loc5_;
         var _loc6_:Number = TimeManager.getDiffTime(_loc3_,_loc5_);
         if(_loc6_ > 0)
         {
            sendNotification(NoticeConst.SET_GUILD_DEFEND_TIME);
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc2_});
      }
      
      public function refreshBanquet() : void
      {
         if(GuildClubProxy.isAlready)
         {
            return;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_REFRESHBANQUET,new SocketCallback(NetConst.RE_GUILD_REFRESHBANQUET));
      }
      
      public function returnRefreshBanquet(param1:SocketDataEvent) : void
      {
         sendNotification(NoticeConst.SC_GUILD_REFRESHBANQUET,param1.data);
      }
      
      public function endBanquet() : void
      {
         sendNotification(NoticeConst.SC_GUILD_ENDBANQUET);
         isAlready = true;
      }
      
      public function returnEndBanquet(param1:SocketDataEvent) : void
      {
         var _loc2_:String = StringUtil.substitute(Globalization.getString("Globalization.333"),param1.data.experience,param1.data.execution,param1.data.prestige);
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + param1.data.experience;
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.prestige;
         MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + param1.data.execution;
         sendNotification(NoticeConst.SC_GUILD_ENDBANQUET);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc2_});
         isAlready = true;
      }
      
      public function checkBanquet() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_GETGUILDANDMEMBERINFO,new SocketCallback("GuildClubProxy_checkBanquet"));
      }
      
      private function returnCheckBanquet(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc2_:Object = param1.data;
         if(TimeManager.getInstance().checkTimeRange(3,20,0,4,0,0))
         {
            _loc3_ = Globalization.getString("Globalization.335");
         }
         if(_loc3_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":_loc3_});
            return;
         }
         _loc2_.last_banquet_time = TimeManager.setTimezoneOffset(_loc2_.last_banquet_time * 1000).time / 1000;
         this.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_ConfigFeast,0,_loc2_,true));
      }
      
      public function clearGuildDefendCd() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_CLEARCD,new SocketCallback(NetConst.RE_GUILD_DEFEND_CLEARCD));
      }
      
      private function clearGuildDefendCdBack(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.costgold;
            MainData.getInstance().guildData.clearcd_count = MainData.getInstance().guildData.clearcd_count + 1;
            MainData.getInstance().guildData.fight_cd_time = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.SC_GUILD_DEFEND_MONSTER_ATTACK);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Globalization.419"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getGuildDefendRank() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_RANK,new SocketCallback(NetConst.RE_GUILD_DEFEND_RANK));
      }
      
      private function getGuildDefendRankBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            this._guildDefendRankData.mydamage = _loc2_.mydamage;
            if(_loc2_.hasOwnProperty("guildrank"))
            {
               this._guildDefendRankData.guildRank = _loc2_.guildrank;
            }
            if(_loc2_.hasOwnProperty("userrank"))
            {
               this._guildDefendRankData.userRank = _loc2_.userrank;
            }
            sendNotification(NoticeConst.SC_GUILD_DEFEND_RANK,this._guildDefendRankData);
         }
      }
      
      private function getGuildDefendPushBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(_loc2_.hasOwnProperty("guildrank"))
            {
               this._guildDefendRankData.guildRank = _loc2_.guildrank;
            }
            if(_loc2_.hasOwnProperty("userrank"))
            {
               this._guildDefendRankData.userRank = _loc2_.userrank;
            }
            sendNotification(NoticeConst.SC_GUILD_DEFEND_PUSH_RANK,this._guildDefendRankData);
         }
      }
      
      public function get guildDefendRankData() : Object
      {
         return this._guildDefendRankData;
      }
   }
}

