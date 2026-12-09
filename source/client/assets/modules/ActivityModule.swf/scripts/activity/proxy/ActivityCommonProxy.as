package activity.proxy
{
   import activity.manager.ActivityConfigs;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPData;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ActivityCommonProxy extends Proxy
   {
      
      public static const NAME:String = "activity.proxy.ActivityCommonProxy";
      
      public var isCanGetCardPrize:Boolean;
      
      public function ActivityCommonProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getPrizePerDayInfo(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_IS_GET_CARD_PRIZE,this.getPrizePerDayInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_IS_GET_CARD_PRIZE,new SocketCallback(NetConst.RE_IS_GET_CARD_PRIZE,[param1]),param1);
      }
      
      private function getPrizePerDayInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_IS_GET_CARD_PRIZE,this.getPrizePerDayInfoBack);
         var _loc2_:String = param1.callbackParames[0];
         if(param1.data == "ok")
         {
            if(_loc2_ == ActivityConfigs.CARD_SHOP)
            {
               this.isCanGetCardPrize = true;
            }
         }
         else if(_loc2_ == ActivityConfigs.CARD_SHOP)
         {
            this.isCanGetCardPrize = false;
         }
         sendNotification(NoticeConst.SC_CANRECIEVE_SHIP);
      }
      
      public function getPrizePerDay(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_CARD_PRIZE,this.getPrizePerDayBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_CARD_PRIZE,new SocketCallback(NetConst.RE_GET_CARD_PRIZE,[param1]),param1);
      }
      
      private function getPrizePerDayBack(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc4_:VIPData = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_CARD_PRIZE,this.getPrizePerDayBack);
         var _loc2_:String = param1.callbackParames[0];
         if(param1.data == "ok")
         {
            if(_loc2_ == ActivityConfigs.CARD_SHOP)
            {
               this.isCanGetCardPrize = false;
               _loc3_ = int(MainData.getInstance().userData.vip);
               _loc4_ = VIPManager.instance.getVIPDataByVIP(_loc3_);
               _loc5_ = int(_loc4_.getChipNum());
               _loc6_ = int(_loc4_.getBindingChipNum());
               _loc7_ = Globalization.getString("recieveCardPrize.3") + "\n";
               _loc7_ = _loc7_ + (_loc5_ ? StringUtil.substitute(Globalization.getString("recieveCardPrize.1"),_loc5_) + "\n" : "");
               _loc7_ = _loc7_ + (_loc6_ ? StringUtil.substitute(Globalization.getString("recieveCardPrize.2"),_loc6_) : "");
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc7_,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               sendNotification(NoticeConst.SC_CANRECIEVE_SHIP);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getBlackShopInfo() : void
      {
      }
      
      public function getSignUpAdanceData() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_SIGNUP_ADVANCE,this.getSignUpData_advance);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_SIGNUP_ADVANCE,new SocketCallback(NetConst.RE_WORLDFIGHT_SIGNUP_ADVANCE));
      }
      
      private function getSignUpData_advance(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_SIGNUP_ADVANCE,this.getSignUpData_advance);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_ADANCE,param1.data);
      }
      
      public function getSignUpNormalData() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_SIGNUP_NORMAL,this.getSignUpData_normal);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_SIGNUP_NORMAL,new SocketCallback(NetConst.RE_WORLDFIGHT_SIGNUP_NORMAL));
      }
      
      private function getSignUpData_normal(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_SIGNUP_NORMAL,this.getSignUpData_normal);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_GET_WORLDFIGHT_SIGNUP_NORMAL,param1.data);
      }
      
      public function setGuildDefendAutoJoin(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_AUTOaTTEND,this.setFuildDefendAutoJoinBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_AUTOaTTEND,new SocketCallback(NetConst.RE_GUILD_DEFEND_AUTOaTTEND),param1.setAuto);
      }
      
      private function setFuildDefendAutoJoinBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_DEFEND_AUTOaTTEND,this.setFuildDefendAutoJoinBack);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_SET_GUILD_DEFEND_AUTO,param1.data);
      }
      
      public function getGuildDefendInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GUILD_DEFEND_INIT,this.getGuildDefendInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GUILD_DEFEND_INIT,new SocketCallback(NetConst.RE_GUILD_DEFEND_INIT,[param1.openWin,param1.setAuto]));
      }
      
      private function getGuildDefendInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GUILD_DEFEND_INIT,this.getGuildDefendInfoBack);
         if(!param1.data)
         {
            return;
         }
         var _loc2_:Boolean = Boolean((param1.callbackParames as Array)[0]);
         var _loc3_:Boolean = Boolean((param1.callbackParames as Array)[1]);
         this.sendNotification(NoticeConst.SC_GUILD_DEFEND_INIT,{
            "data":param1.data,
            "win":_loc2_,
            "auto":_loc3_
         });
      }
      
      public function getPeakFightUserInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO,this.getPeakFightUserInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_GETUSER_PEAKINFO,new SocketCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO));
      }
      
      private function getPeakFightUserInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_GETUSER_PEAKINFO,this.getPeakFightUserInfoBack);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_WORLDFIGHT_GETUSER_PEAKINFO,param1.data);
      }
      
      public function updatePeakFightBattleIbfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO,this.updatePeakFIghtBattleInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_UPDATE_SIGNUPINFO,new SocketCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO));
      }
      
      private function updatePeakFIghtBattleInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_UPDATE_SIGNUPINFO,this.getPeakFightUserInfoBack);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_WORLDFIGHT_UPDATE_SIGNUPINFO,param1.data);
      }
      
      public function getPeakFightUserAuditionsData() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO,this.getPeakFightInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLDFIGHT_GETSELECT_INFO,new SocketCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO));
      }
      
      private function getPeakFightInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLDFIGHT_GETSELECT_INFO,this.getPeakFightInfoBack);
         if(!param1.data)
         {
            return;
         }
         this.sendNotification(NoticeConst.SC_WORLDFIGHT_GETSELECT_INFO,param1.data);
      }
      
      private function reBlackShopInfo(param1:SocketDataEvent) : void
      {
      }
      
      public function openBlackVip(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLACK_MARKET_BUYBLACKMARKET,this.reOpenBlackVip);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLACK_MARKET_BUYBLACKMARKET,new SocketCallback(NetConst.RE_BLACK_MARKET_BUYBLACKMARKET,[param1,param2]),param2);
      }
      
      private function reOpenBlackVip(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLACK_MARKET_BUYBLACKMARKET,this.reOpenBlackVip);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         if(param1.error == "ok")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            MainData.getInstance().userData.openBlackShopId = param1.data.BM_buy_type;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("blackShop.21"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function setBlackShopMC(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BLACK_MARKET_SETTING,this.reSetBlackShopMC);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BLACK_MARKET_SETTING,new SocketCallback(NetConst.RE_BLACK_MARKET_SETTING,[param1]),param1);
      }
      
      private function reSetBlackShopMC(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BLACK_MARKET_SETTING,this.reSetBlackShopMC);
         var _loc2_:int = int(param1.callbackParames[0]);
         if(param1.error == "ok")
         {
            if(_loc2_ == 1)
            {
               MainData.getInstance().userData.isCloseBlackShopMC = 1;
               if(MainData.getInstance().userData.openBlackShopId != 0 || MainData.getInstance().blackShopData.highExist == 1 || MainData.getInstance().blackShopData.lowExist == 1)
               {
                  sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,true);
               }
               else
               {
                  sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
               }
            }
            else
            {
               MainData.getInstance().userData.isCloseBlackShopMC = 0;
               sendNotification(NoticeConst.BLACKSHOP_SHOW_EFFECT,false);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("Gl.87"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
   }
}

