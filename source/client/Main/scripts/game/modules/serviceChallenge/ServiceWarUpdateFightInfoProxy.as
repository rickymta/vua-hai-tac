package game.modules.serviceChallenge
{
   import game.data.MainData;
   import game.data.serviceChallenge.GuildChallengeState;
   import game.data.serviceChallenge.ServiceChallengeState;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ServiceWarUpdateFightInfoProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.serviceChallenge.ServiceWarUpdateFightInfoProxy";
      
      public static const TYPE_SERVICE_WAR:String = "serviceWar";
      
      public static const TYPE_GUILD_WAR:String = "guildWar";
      
      private var cd_time:Number;
      
      private var guild_cd_time:Number;
      
      public function ServiceWarUpdateFightInfoProxy(param1:Object = null)
      {
         super(NAME,param1);
         this.cd_time = 0;
         this.guild_cd_time = 0;
      }
      
      public function leftTime() : int
      {
         var _loc2_:Number = NaN;
         var _loc3_:Number = NaN;
         var _loc1_:Number = TimeManager.getInstance().getTime();
         _loc2_ = MainData.getInstance().serviceChallengeData.update_fmt_time;
         if(this.distanceFromStartTime())
         {
            _loc3_ = this.distanceFromStartTime()[0] * 1000;
         }
         else
         {
            _loc3_ = this.cd_time;
         }
         return Math.ceil((_loc3_ - _loc1_ + _loc2_) / 1000);
      }
      
      public function distanceFromStartTime() : Array
      {
         var curID:int = 0;
         var progressState:String = null;
         var xml:XML = null;
         var times:Array = null;
         curID = MainData.getInstance().serviceChallengeData.id;
         progressState = ServiceChallengeState.getCurWholeProgressState(curID);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         times = String(xml.@cd_time_fresh).split(",");
         switch(progressState)
         {
            case ServiceChallengeState.STATE_SIGN:
            case ServiceChallengeState.STATE_SIGN_BETWEEN_SELECT:
            case ServiceChallengeState.STATE_INNEROVER_BETWEEN_STRIDE:
               return times[0].split("|");
            case ServiceChallengeState.STATE_SELECT_INNER:
               return times[1].split("|");
            case ServiceChallengeState.STATE_PROMOTION_INNER:
               return times[2].split("|");
            case ServiceChallengeState.STATE_STRIDE_SELECT:
               return times[3].split("|");
            case ServiceChallengeState.STATE_PROMOTION_STRIDE:
               return times[4].split("|");
            default:
               return null;
         }
      }
      
      public function curTimeCanUpdateFightInfo(param1:int) : Array
      {
         var curID:int = 0;
         var curTime:Number = NaN;
         var state:String = null;
         var xml:XML = null;
         var time:Array = null;
         var startTime:Number = NaN;
         var update:int = 0;
         var distanceTime:int = param1;
         var inSelectTimeCanUpdate:Function = function(param1:String, param2:int, param3:int, param4:String):int
         {
            var _loc9_:Number = NaN;
            var _loc5_:Number = ServiceChallengeState.parseStringToTime(param1).time;
            var _loc6_:Number = 0;
            var _loc7_:Number = 0;
            var _loc8_:Number = ServiceChallengeState.parseStringToTime(param4).time;
            while(_loc7_ < _loc8_)
            {
               _loc9_ = int(xml.@prebattle_time) * 1000 + _loc5_;
               _loc6_ = _loc5_ + param2 * 1000;
               _loc7_ = _loc9_ - param3 * 1000;
               if(curTime < _loc6_ && curTime >= _loc5_)
               {
                  return -1;
               }
               if(_loc6_ <= curTime && curTime < _loc7_)
               {
                  return 1;
               }
               if(curTime >= _loc7_ && curTime < _loc9_)
               {
                  return 0;
               }
               _loc5_ = _loc9_;
            }
            return 0;
         };
         curID = MainData.getInstance().serviceChallengeData.id;
         curTime = TimeManager.getInstance().getTime();
         state = ServiceChallengeState.getCurWholeProgressState(curID);
         xml = XmlManager.getXml("conquest").children().(@id == curID)[0];
         time = [];
         switch(state)
         {
            case ServiceChallengeState.STATE_SIGN:
            case ServiceChallengeState.STATE_SIGN_BETWEEN_SELECT:
               time = String(xml.@first_Time).split(",");
               startTime = ServiceChallengeState.parseStringToTime(time[0].split("|")[0]).time - distanceTime * 1000;
               return [curTime < startTime,0];
            case ServiceChallengeState.STATE_INNEROVER_BETWEEN_STRIDE:
               time = String(xml.@last_time).split(",");
               startTime = ServiceChallengeState.parseStringToTime(time[0].split("|")[0]).time - distanceTime * 1000;
               return [curTime < startTime,0];
            case ServiceChallengeState.STATE_SELECT_INNER:
               time = String(xml.@first_Time).split(",");
               update = inSelectTimeCanUpdate(time[0].split("|")[0],int(xml.@innerSelect_gapTime),distanceTime,time[0].split("|")[1]);
               return [update,int(xml.@innerSelect_gapTime)];
            case ServiceChallengeState.STATE_STRIDE_SELECT:
               time = String(xml.@last_time).split(",");
               update = inSelectTimeCanUpdate(time[0].split("|")[0],int(xml.@crossSelect_gapTime),distanceTime,time[0].split("|")[1]);
               return [update,int(xml.@crossSelect_gapTime)];
            case ServiceChallengeState.STATE_PROMOTION_INNER:
            case ServiceChallengeState.STATE_PROMOTION_STRIDE:
               return [1,0];
            default:
               return [0,0];
         }
      }
      
      public function updateUserInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_UPDATEUSERFIGHTINFO,this.updateUserInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_UPDATEUSERFIGHTINFO,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_UPDATEUSERFIGHTINFO));
      }
      
      private function updateUserInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_UPDATEUSERFIGHTINFO,this.updateUserInfoHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.69"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.cd_time = this.distanceFromStartTime()[0] * 1000;
            MainData.getInstance().serviceChallengeData.update_fmt_time = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.SC_SERVICECHALLENGE_UPDATEUSERFIGHTINFO);
         }
         else if(param1.data == "eliminated")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.68"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function guildWarDistanceFromStartTime() : Array
      {
         var curID:int = 0;
         var progressState:String = null;
         var xml:XML = null;
         var times:Array = null;
         curID = MainData.getInstance().guildChallengeData.id;
         progressState = GuildChallengeState.getCurWholeProgressState(curID);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         times = String(xml.@cd_time_fresh).split(",");
         switch(progressState)
         {
            case GuildChallengeState.STATE_SIGN:
            case GuildChallengeState.STATE_SIGN_BETWEEN_SELECT:
               return times[0].split("|");
            case GuildChallengeState.STATE_SELECT:
               return times[1].split("|");
            case GuildChallengeState.STATE_PROMOTION:
               return times[2].split("|");
            default:
               return null;
         }
      }
      
      public function guildWarCurTimeCanUpdateFightInfo(param1:int) : Array
      {
         var curID:int = 0;
         var curTime:Number = NaN;
         var state:String = null;
         var xml:XML = null;
         var time:Array = null;
         var update:int = 0;
         var startTime:Number = NaN;
         var rank:int = 0;
         var index:int = 0;
         var distanceTime:int = param1;
         var guildInBattleCanUpdate:Function = function(param1:String, param2:int, param3:int, param4:String, param5:int):int
         {
            var _loc10_:Number = NaN;
            var _loc6_:Number = ServiceChallengeState.parseStringToTime(param1).time;
            var _loc7_:Number = 0;
            var _loc8_:Number = 0;
            if(_loc6_ - param3 * 1000 > curTime)
            {
               return 1;
            }
            var _loc9_:Number = ServiceChallengeState.parseStringToTime(param4).time;
            while(_loc8_ < _loc9_)
            {
               _loc10_ = param5 * 1000 + _loc6_;
               _loc7_ = _loc6_ + param2 * 1000;
               _loc8_ = _loc10_ - param3 * 1000;
               if(curTime < _loc7_ && curTime >= _loc6_)
               {
                  return -1;
               }
               if(_loc7_ <= curTime && curTime < _loc8_)
               {
                  return 1;
               }
               if(curTime >= _loc8_ && curTime < _loc10_)
               {
                  return 0;
               }
               _loc6_ = _loc10_;
            }
            return 0;
         };
         curID = MainData.getInstance().guildChallengeData.id;
         curTime = TimeManager.getInstance().getTime();
         state = GuildChallengeState.getCurWholeProgressState(curID);
         xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
         time = String(xml.@promoted_time).split(",");
         switch(state)
         {
            case GuildChallengeState.STATE_SIGN:
            case GuildChallengeState.STATE_SIGN_BETWEEN_SELECT:
               startTime = ServiceChallengeState.parseStringToTime(time[0].split("|")[0]).time - distanceTime * 1000;
               return [curTime < startTime,0];
            case GuildChallengeState.STATE_SELECT:
               update = guildInBattleCanUpdate(time[0].split("|")[0],int(xml.@selectCount_gapTime),distanceTime,time[0].split("|")[1],int(xml.@select_gap_time));
               return [update,int(xml.@selectCount_gapTime)];
            case GuildChallengeState.STATE_PROMOTION:
               rank = int(GuildChallengeState.getPromoteProcessState(curID));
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
               update = guildInBattleCanUpdate(time[index].split("|")[0],int(xml.@selectCount_gapTime),distanceTime,time[index].split("|")[1],int(xml.@battle_gap_time));
               return [update,int(xml.@selectCount_gapTime)];
            default:
               return [0,0];
         }
      }
      
      public function guildWarUpdateUserInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_UPDATEUSERFIGHTINFO,this.guildWarUpdateUserInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_UPDATEUSERFIGHTINFO,new SocketCallback(NetConst.CS_GUILDWAR_UPDATEUSERFIGHTINFO));
      }
      
      private function guildWarUpdateUserInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_UPDATEUSERFIGHTINFO,this.guildWarUpdateUserInfoHandler);
         if(param1.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.69"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            this.guild_cd_time = this.guildWarDistanceFromStartTime()[0] * 1000;
            MainData.getInstance().guildChallengeData.update_fmt_time = TimeManager.getInstance().getTime() + this.guild_cd_time;
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_UPDATEUSERFIGHTINFO);
         }
         else if(param1.data == "eliminated")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.68"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else if(param1.data == "no")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildService.35"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("ServiceChallenge.70"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function buyMaxWinTimes() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GUILDWAR_BUYMAXWINTIMES,this.buyMaxWinTimesHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILDWAR_BUYMAXWINTIMES,new SocketCallback(NetConst.CS_GUILDWAR_BUYMAXWINTIMES));
      }
      
      private function buyMaxWinTimesHandler(param1:SocketDataEvent) : void
      {
         var curID:int = 0;
         var xml:XML = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GUILDWAR_BUYMAXWINTIMES,this.buyMaxWinTimesHandler);
         if(e.data == "ok")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildService.6"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            curID = MainData.getInstance().guildChallengeData.id;
            xml = XmlManager.getXml("guildConquest").children().(@id == curID)[0];
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(xml.@buyWinningCost);
            MainData.getInstance().guildChallengeData.max_win_time = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.SC_GUILDSERVICEWAR_BUYMAXWINTIMES);
         }
         else if(e.data == "no")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("guildService.36"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

