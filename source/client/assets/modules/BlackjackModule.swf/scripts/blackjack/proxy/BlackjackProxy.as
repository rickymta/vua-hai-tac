package blackjack.proxy
{
   import game.data.MainData;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class BlackjackProxy extends Proxy
   {
      
      public static const NAME:String = "BlackjackProxy";
      
      public function BlackjackProxy()
      {
         super(NAME);
      }
      
      public function getInfo(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_GETUSERINFO,this.getInfoReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_GETUSERINFO,new SocketCallback(NetConst.RE_TWENTYONESCORES_GETUSERINFO,[param1]),param1);
      }
      
      private function getInfoReturn(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_GETUSERINFO,this.getInfoReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TWENTYONESCORES_GETUSERINFO,param1.data);
         }
      }
      
      public function sendCards(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_SENDCARDS,this.sendCardsReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_SENDCARDS,new SocketCallback(NetConst.RE_TWENTYONESCORES_SENDCARDS,[param1]),param1);
      }
      
      public function sendCardsReturn(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_SENDCARDS,this.sendCardsReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TWENTYONESCORES_SENDCARDS,param1.data);
         }
      }
      
      public function continueSendCards(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_CONTINUESENDCARDS,this.continueSendCardsReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_CONTINUESENDCARDS,new SocketCallback(NetConst.RE_TWENTYONESCORES_CONTINUESENDCARDS,[param1]),param1);
      }
      
      private function continueSendCardsReturn(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_CONTINUESENDCARDS,this.continueSendCardsReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TWENTYONESCORES_CONTINUESENDCARD,param1.data);
         }
      }
      
      public function sendCardsAgain(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_SENDCARDSAGAINGAME,this.sendCardsAgainReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_SENDCARDSAGAINGAME,new SocketCallback(NetConst.RE_TWENTYONESCORES_SENDCARDSAGAINGAME,[param1]),param1);
      }
      
      private function sendCardsAgainReturn(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_SENDCARDSAGAINGAME,this.sendCardsAgainReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TWENTYONESCORES_SENDCARDSAGAIN,param1.data);
         }
      }
      
      public function fetchReward(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_FETCHREWARDS,this.fetchRewardReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_FETCHREWARDS,new SocketCallback(NetConst.RE_TWENTYONESCORES_FETCHREWARDS,[param1]),param1);
      }
      
      private function fetchRewardReturn(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:Item = null;
         var _loc6_:uint = 0;
         var _loc7_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_FETCHREWARDS,this.fetchRewardReturn);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TWENTYONESCORES_FETCHREWARD);
            _loc2_ = Globalization.getString("peakednessModule.32");
            for(_loc3_ in param1.data)
            {
               _loc4_ = int(MainData.getInstance().bagData.userBag.numItem(param1.data[_loc3_].item_id));
               _loc5_ = ItemFactory.creatItem(param1.data[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc5_);
               _loc6_ = uint(ItemQualityInfo.getQualityColor(_loc5_.quality));
               _loc7_ = MessageReceive.parseColor(_loc6_);
               _loc2_ += "\n" + StringUtil.substitute("<font color = \'{0}\'>{1}*{2}</font>",_loc7_,_loc5_.name,String(param1.data[_loc3_].item_num - _loc4_));
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
         }
      }
      
      public function refreshReward(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TWENTYONESCORES_REFRESHREWARDS,this.refreshRewardReturn);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TWENTYONESCORES_REFRESHREWARDS,new SocketCallback(NetConst.RE_TWENTYONESCORES_REFRESHREWARDS,[param1]),param1[0],param1[1]);
      }
      
      private function refreshRewardReturn(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TWENTYONESCORES_REFRESHREWARDS,this.refreshRewardReturn);
         if(param1.error == "ok")
         {
            _loc2_ = param1.callbackParames[0];
            sendNotification(NoticeConst.SC_TWENTYONESCORES_REFRESHREWARD,[_loc2_,param1.data]);
         }
      }
   }
}

