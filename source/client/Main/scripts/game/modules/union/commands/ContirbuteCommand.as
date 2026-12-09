package game.modules.union.commands
{
   import game.data.MainData;
   import game.modules.union.proxys.GuildInfoProxy;
   import game.modules.union.proxys.GuildScience;
   import game.modules.union.proxys.MemberInfoProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ContirbuteCommand extends SimpleCommand
   {
      
      public function ContirbuteCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_GUILD_UPGRADEHBANQUET:
               this.upBanquet();
               break;
            case NoticeConst.CS_GUILDSCIENCE_DEVELOP:
               this.developScience(int(param1.getBody()));
               break;
            case NoticeConst.CS_GUILD_SET_DEFAULT_TECH:
               this.setDefaultTech(int(param1.getBody()));
         }
      }
      
      private function setDefaultTech(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_SETDEFAULTTECH,this.setDefaultTechHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_SETDEFAULTTECH,new SocketCallback(NetConst.RE_GUILD_SETDEFAULTTECH,[param1]),param1);
      }
      
      private function setDefaultTechHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_SETDEFAULTTECH,this.setDefaultTechHandler);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:GuildInfoProxy = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
         _loc3_.default_tech = _loc2_;
         sendNotification(NoticeConst.SC_GUILD_GETGUILDINFO);
      }
      
      private function developScience(param1:int) : void
      {
         var _loc3_:GuildScience = null;
         var _loc2_:GuildInfoProxy = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
         if(_loc2_.getDefaultScience() != GuildInfoProxy.SCIENCE_GUILDLEVEL)
         {
            _loc3_ = _loc2_.getScienceValueByID(_loc2_.getDefaultScience());
            if(_loc2_.getScienceValueByID(GuildInfoProxy.SCIENCE_GUILDLEVEL).level <= _loc3_.level)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("science.3"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_CONTRIBUTEBELLY,this.contributeBellyHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_CONTRIBUTEBELLY,new SocketCallback(NetConst.RE_GUILD_CONTRIBUTEBELLY,[param1]),param1);
      }
      
      private function contributeBellyHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:GuildInfoProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_CONTRIBUTEBELLY,this.contributeBellyHandler);
         if(param1.data.err == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME)).day_belly_num = MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME)).day_belly_num + _loc2_;
            MemberInfoProxy(facade.retrieveProxy(MemberInfoProxy.NAME)).last_belly_time = TimeManager.getInstance().getTime() / 1000;
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc2_;
            MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + param1.data.prestige;
            sendNotification(NoticeConst.SC_GUILD_CONTRIBUTEGOLD);
            _loc3_ = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
            _loc3_.addDefaultTech(_loc3_.getDefaultScience(),_loc2_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("guildScience.21"),_loc2_,param1.data.prestige),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.CS_GUILD_GET_CONTRIBUTEMEMBERLIST);
            sendNotification(NoticeConst.SC_GUILD_GETGUILDINFO);
         }
         else if(param1.data.err == "exceed")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("science.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function upBanquet() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_UPGRADEBANQUET,this.upBanquetHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_UPGRADEBANQUET,new SocketCallback(NetConst.RE_GUILD_UPGRADEBANQUET));
      }
      
      private function upBanquetHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:GuildInfoProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_UPGRADEBANQUET,this.upBanquetHandler);
         if(param1.data == "ok")
         {
            _loc2_ = GuildInfoProxy(facade.retrieveProxy(GuildInfoProxy.NAME));
            _loc2_.addDefaultTech(GuildInfoProxy.SCIENCE_BANQUET_LEVEL,0);
            sendNotification(NoticeConst.SC_GUILD_GETGUILDINFO,GuildInfoProxy.SCIENCE_BANQUET_LEVEL);
         }
         else if(param1.data == "lack_reward_point")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("science.5"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

