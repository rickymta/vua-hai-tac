package kingChat.mvc.command
{
   import flash.utils.Dictionary;
   import game.data.MainData;
   import game.data.user.UserData;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.chat.msgInfo.getChannelIDByName;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import kingChat.mvc.proxy.KingPeakMsgSendCollProxy;
   import kingChat.mvc.proxy.MessageSend;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class KingPeakChatCommand extends SimpleCommand
   {
      
      private var timerMap:Dictionary;
      
      private var currentChannel:String;
      
      private var msgSend:MessageSend;
      
      public function KingPeakChatCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = "";
         this.msgSend = param1.getBody() as MessageSend;
         this.currentChannel = this.msgSend.sendChannel;
         if(this.msgSend.messageText == "")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("chat.1"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         switch(this.currentChannel)
         {
            case ChannelLib.KINGPEAK_PIRVATE:
               _loc2_ = NetConst.CS_PEAKKING_SERVER_PRIVATECHAT;
               break;
            case ChannelLib.KINGPEAK_GROUP:
               _loc2_ = NetConst.CS_PEAKKING_SERVER_GROUPCHAT;
         }
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).regCallback(NetConst.RE_CHAT_SENDMSG,this.sendPeakKingMsgHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).sendMessage(_loc2_,new SocketCallback(NetConst.RE_CHAT_SENDMSG),this.msgSend.messageText,this.msgSend.ignore);
      }
      
      private function sendPeakKingMsgHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:MessageReceive = null;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).removeCallback(NetConst.RE_CHAT_SENDMSG,this.sendPeakKingMsgHandler);
         if(param1.data == "noPermissions")
         {
            return;
         }
         if(param1.data)
         {
            _loc4_ = this.msgSend.messageText.match(/<a href.*?<\/a>/);
            if(!((_loc4_) && _loc4_.length))
            {
               KingPeakMsgSendCollProxy(facade.retrieveProxy(KingPeakMsgSendCollProxy.NAME)).addMessage(this.msgSend);
            }
         }
      }
      
      private function createMessage(param1:MessageSend) : Object
      {
         KingPeakMsgSendCollProxy(facade.retrieveProxy(KingPeakMsgSendCollProxy.NAME)).addMessage(param1);
         var _loc2_:Object = {};
         var _loc3_:UserData = MainData.getInstance().userData;
         _loc2_.message_text = param1.messageText;
         _loc2_.channel = getChannelIDByName(param1.sendChannel);
         _loc2_.sender_uid = _loc3_.uid;
         _loc2_.sender_uname = _loc3_.uname;
         _loc2_.sender_utid = _loc3_.utid;
         _loc2_.send_time = TimeManager.getInstance().getTime();
         _loc2_.target = param1.target;
         _loc2_.receive_utid = param1.utid;
         _loc2_.showFace = 1;
         return _loc2_;
      }
   }
}

