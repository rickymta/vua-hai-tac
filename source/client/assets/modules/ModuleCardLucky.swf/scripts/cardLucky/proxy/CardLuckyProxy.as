package cardLucky.proxy
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CardLuckyProxy extends Proxy
   {
      
      public static var curCardSuitId:int;
      
      public static var surFreeTimes:int;
      
      public static const NAME:String = "cardLucky.proxy.CardLuckyProxy";
      
      public function CardLuckyProxy(param1:Object = null)
      {
         super(NAME,param1);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CARDLUCKY_SEND_PRIZE_OVER,this.onSendPrizeOverBack);
      }
      
      public function get winCardArr() : Array
      {
         if(!data.lastrewardkey || data.lastrewardkey == "")
         {
            return null;
         }
         return String(data.lastrewardkey).split(",");
      }
      
      public function get alreadyAssemArr() : Array
      {
         return data.betinfo;
      }
      
      public function get winUsersArr() : Array
      {
         return data.winusers;
      }
      
      private function getAlreadyBetTimesByIndex(param1:int) : int
      {
         var _loc2_:Array = null;
         for each(_loc2_ in this.alreadyAssemArr)
         {
            if(int(_loc2_[0]) == param1)
            {
               return int(_loc2_[2]);
            }
         }
         return 0;
      }
      
      private function updateBetInfo(param1:int, param2:String, param3:int) : void
      {
         var _loc4_:Array = null;
         for each(_loc4_ in this.alreadyAssemArr)
         {
            if(int(_loc4_[0]) == param1)
            {
               _loc4_[2] = int(_loc4_[2]) + param3;
               return;
            }
         }
         data.betinfo.push([param1,param2,param3]);
      }
      
      public function getCardLuckyInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_CARDLUCKY_INFO,this.onGetCardLuckyInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_CARDLUCKY_INFO,new SocketCallback(NetConst.RE_GET_CARDLUCKY_INFO));
      }
      
      private function onGetCardLuckyInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_CARDLUCKY_INFO,this.onGetCardLuckyInfoBack);
         if(param1.data != "err")
         {
            curCardSuitId = param1.data.serieid;
            surFreeTimes = int(param1.data.freecount) > 0 ? int(param1.data.freecount) : 0;
            setData(param1.data);
            sendNotification(NoticeConst.SC_GET_CARDLUCKY_INFO);
         }
      }
      
      public function betAssemCard(param1:int, param2:Array, param3:int, param4:Boolean) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BET_CARDLUCKY,this.onBetCardLuckyBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BET_CARDLUCKY,new SocketCallback(NetConst.RE_BET_CARDLUCKY,[param1,param2,param3]),param1,param2,param3,param4);
      }
      
      private function onBetCardLuckyBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Array = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:XML = null;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BET_CARDLUCKY,this.onBetCardLuckyBack);
         if(param1.data)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.callbackParames[1];
            _loc4_ = int(param1.callbackParames[2]);
            _loc5_ = this.getAlreadyBetTimesByIndex(_loc2_);
            this.updateBetInfo(_loc2_,String(_loc3_),_loc4_);
            _loc6_ = XmlManager.getXml("cardguess_activity").children()[0];
            _loc7_ = int(_loc6_.@betGold);
            if(_loc4_ - surFreeTimes > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc7_ * (_loc4_ - surFreeTimes);
            }
            surFreeTimes = surFreeTimes - _loc4_ > 0 ? int(surFreeTimes - _loc4_) : 0;
            sendNotification(NoticeConst.SC_BET_CARDLUCKY,{
               "assemId":_loc2_,
               "assemCards":_loc3_,
               "betNum":_loc4_
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardLucky.32"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function getWinCards() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WIN_CARDS_CARDLUCKY,this.onGetWinCardsBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WIN_CARDS_CARDLUCKY,new SocketCallback(NetConst.RE_GET_WIN_CARDS_CARDLUCKY));
      }
      
      private function onGetWinCardsBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WIN_CARDS_CARDLUCKY,this.onGetWinCardsBack);
         if(param1.data != "err")
         {
            data.lastrewardkey = param1.data.cardkey;
            sendNotification(NoticeConst.SC_WIN_CARDS_CARDLUCKY,param1.data.rank);
         }
      }
      
      private function onSendPrizeOverBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WIN_USERS_CARDLUCKY,this.onGetWinUsersBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WIN_USERS_CARDLUCKY,new SocketCallback(NetConst.RE_GET_WIN_USERS_CARDLUCKY));
      }
      
      private function onGetWinUsersBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WIN_USERS_CARDLUCKY,this.onGetWinUsersBack);
         if(param1.data != "err")
         {
            data.winusers = param1.data;
            sendNotification(NoticeConst.SC_WIN_USERS_CARDLUCKY);
         }
      }
   }
}

