package game.modules.chat.proxy
{
   import game.Environment;
   import game.data.MainData;
   import game.modules.chat.events.MsgChangeEvent;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageCollection;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class MsgReceiveCollProxy extends Proxy
   {
      
      public static const NAME:String = "chat.mvc.proxy.MsgReceiveCollProxy";
      
      public static const RECEIVE_MESSAGE:String = "receiveMessage";
      
      private var _guildList:MessageCollection;
      
      private var _generalList:MessageCollection;
      
      private var _privateList:MessageCollection;
      
      private var _groupList:MessageCollection;
      
      private var _worldList:MessageCollection;
      
      private var _currentList:MessageCollection;
      
      private var _speakerList:MessageCollection;
      
      private var _hornList:MessageCollection;
      
      private var _cardHornList:MessageCollection;
      
      private var _peakKingPrivateChatList:MessageCollection;
      
      private var _peakKingGroupChatList:MessageCollection;
      
      public function MsgReceiveCollProxy()
      {
         super(NAME);
         this._generalList = new MessageCollection(ChannelLib.CHANNEL_GENERAL,Environment.CHANNEL_INTEGRATE_MSGLEN);
         this._guildList = new MessageCollection(ChannelLib.CHANNEL_GUILD);
         this._privateList = new MessageCollection(ChannelLib.CHANNEL_PRIVATE);
         this._groupList = new MessageCollection(ChannelLib.CHANNEL_GROUP);
         this._worldList = new MessageCollection(ChannelLib.CHANNEL_WORLD);
         this._currentList = new MessageCollection(ChannelLib.CHANNEL_CURRENT);
         this._speakerList = new MessageCollection(ChannelLib.SYSTEM_BROADCAST,int.MAX_VALUE);
         this._hornList = new MessageCollection(ChannelLib.HORN_BROADCAST,int.MAX_VALUE);
         this._cardHornList = new MessageCollection(ChannelLib.CHANNEL_CARDHORN,int.MAX_VALUE);
         this._peakKingPrivateChatList = new MessageCollection(ChannelLib.KINGPEAK_PIRVATE,100);
         this._peakKingGroupChatList = new MessageCollection(ChannelLib.KINGPEAK_GROUP,100);
         this._privateList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.sendChange);
         this._speakerList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.changeBoardCastHandler);
         this._hornList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.changeHornHandler);
         this._cardHornList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.changeCardHornHandler);
         this._peakKingGroupChatList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.sendChange);
         this._peakKingPrivateChatList.addEventListener(MsgChangeEvent.MSGLIST_CHANGE,this.sendChange);
         var _loc1_:Object = {};
         _loc1_.message_text = Globalization.getString("chat.18");
         _loc1_.channel = 2;
         var _loc2_:MessageReceive = new MessageReceive(_loc1_);
         this.setReceiveMessage(_loc2_);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHAT_GETMSG,this.getMsgHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.RE_CHAT_GETMSG,this.getMsgHandler);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).regCallback(NetConst.RE_CHAT_GETMSG,this.getMsgHandler);
      }
      
      private function getMsgHandler(param1:SocketDataEvent) : void
      {
         if(param1.data)
         {
            this.dealMessageReceive(param1.data);
         }
      }
      
      private function dealMessageReceive(param1:Object) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:MessageReceive = new MessageReceive(param1);
         if(_loc2_.channel != ChannelLib.CHANNEL_SYSTEM)
         {
            UserBaseInfoGroup.instance.addUserBaseInfo(_loc2_.senderID,_loc2_.senderName);
         }
         if(Boolean(_loc2_.senderID) && Boolean(_loc2_.channel != ChannelLib.HORN_BROADCAST) && _loc2_.channel != ChannelLib.CHANNEL_CARDHORN)
         {
            _loc3_ = MainData.getInstance().friendData.inBlackList(_loc2_.senderID);
            if(_loc3_)
            {
               return;
            }
         }
         this.setReceiveMessage(_loc2_);
      }
      
      private function changeBoardCastHandler(param1:MsgChangeEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHAT_SYSTEM_BOARDCAST,this._speakerList.getMessageList().pop());
      }
      
      private function changeHornHandler(param1:MsgChangeEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHAT_HORN_BOARDCAST,this._hornList.getMessageList().pop());
      }
      
      private function changeCardHornHandler(param1:MsgChangeEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHAT_HORN_BOARDCAST,this._cardHornList.getMessageList().pop());
      }
      
      public function setReceiveMessage(param1:MessageReceive) : void
      {
         switch(param1.channel)
         {
            case ChannelLib.CHANNEL_GUILD:
               this._generalList.addMessage(param1);
               this._guildList.addMessage(param1);
               break;
            case ChannelLib.CHANNEL_PRIVATE:
               this._generalList.addMessage(param1);
               this._privateList.addMessage(param1,true);
               break;
            case ChannelLib.CHANNEL_SYSTEM:
               this._groupList.addMessage(param1);
               this._currentList.addMessage(param1);
               this._worldList.addMessage(param1);
               this._generalList.addMessage(param1);
               break;
            case ChannelLib.CHANNEL_GROUP:
               this._generalList.addMessage(param1);
               this._groupList.addMessage(param1);
               break;
            case ChannelLib.CHANNEL_WORLD:
               this._generalList.addMessage(param1);
               this._worldList.addMessage(param1);
               break;
            case ChannelLib.CHANNEL_CURRENT:
               this._generalList.addMessage(param1);
               this._currentList.addMessage(param1);
               break;
            case ChannelLib.SYSTEM_BROADCAST:
               this._speakerList.addMessage(param1,true);
               break;
            case ChannelLib.HORN_BROADCAST:
               this._hornList.addMessage(param1,true);
               break;
            case ChannelLib.CHANNEL_CARDHORN:
               this._cardHornList.addMessage(param1,true);
               break;
            case ChannelLib.KINGPEAK_GROUP:
               this._peakKingGroupChatList.addMessage(param1,true);
               break;
            case ChannelLib.KINGPEAK_PIRVATE:
               this._peakKingPrivateChatList.addMessage(param1,true);
         }
      }
      
      public function getMsgListByChannel(param1:String) : MessageCollection
      {
         var _loc2_:MessageCollection = null;
         switch(param1)
         {
            case ChannelLib.CHANNEL_GUILD:
               _loc2_ = this._guildList;
               break;
            case ChannelLib.CHANNEL_PRIVATE:
               _loc2_ = this._privateList;
               break;
            case ChannelLib.CHANNEL_GROUP:
               _loc2_ = this._groupList;
               break;
            case ChannelLib.CHANNEL_WORLD:
               _loc2_ = this._worldList;
               break;
            case ChannelLib.CHANNEL_CURRENT:
               _loc2_ = this._currentList;
               break;
            case ChannelLib.CHANNEL_GENERAL:
               _loc2_ = this._generalList;
               break;
            case ChannelLib.KINGPEAK_GROUP:
               _loc2_ = this._peakKingGroupChatList;
               break;
            case ChannelLib.KINGPEAK_PIRVATE:
               _loc2_ = this._peakKingPrivateChatList;
         }
         return _loc2_;
      }
      
      public function getPeakKingMsgListByChannel(param1:String) : MessageCollection
      {
         var _loc2_:MessageCollection = null;
         switch(param1)
         {
            case ChannelLib.KINGPEAK_GROUP:
               _loc2_ = this._peakKingGroupChatList;
               break;
            case ChannelLib.KINGPEAK_PIRVATE:
               _loc2_ = this._peakKingPrivateChatList;
         }
         return _loc2_;
      }
      
      public function get associationList() : MessageCollection
      {
         return this._guildList;
      }
      
      public function get generalList() : MessageCollection
      {
         return this._generalList;
      }
      
      public function get privateList() : MessageCollection
      {
         return this._privateList;
      }
      
      public function get teamList() : MessageCollection
      {
         return this._groupList;
      }
      
      public function get worldList() : MessageCollection
      {
         return this._worldList;
      }
      
      public function get currentList() : MessageCollection
      {
         return this._currentList;
      }
      
      public function get speakerList() : MessageCollection
      {
         return this._speakerList;
      }
      
      public function get cardHornList() : MessageCollection
      {
         return this._cardHornList;
      }
      
      public function get peakKingGroupChatList() : MessageCollection
      {
         return this._peakKingGroupChatList;
      }
      
      public function get peakKingPrivateChatList() : MessageCollection
      {
         return this._peakKingPrivateChatList;
      }
      
      private function sendChange(param1:MsgChangeEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.CHAT_REFRESH_CHANNELNSG,param1.channel);
      }
   }
}

