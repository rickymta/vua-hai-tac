package chat.mvc.command
{
   import chat.mvc.proxy.MessageSend;
   import chat.mvc.proxy.MsgSendCollProxy;
   import flash.geom.Point;
   import flash.utils.Dictionary;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.user.UserData;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.chat.msgInfo.getChannelIDByName;
   import game.modules.chat.proxy.MsgReceiveCollProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ChatCommand extends SimpleCommand
   {
      
      private var timerMap:Dictionary;
      
      private var currentChannel:String;
      
      private var msgSend:MessageSend;
      
      public function ChatCommand()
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
               "textFormat":TextFormatLib.format_0xFF0000_12px,
               "point":new Point(50,480)
            });
            return;
         }
         switch(this.currentChannel)
         {
            case ChannelLib.CHANNEL_CURRENT:
               switch(GameScene.getCurrentScene())
               {
                  case GameScene.COPY:
                     _loc2_ = NetConst.CS_CHAT_SENDCOPY;
                     break;
                  case GameScene.TOWN:
                  case GameScene.CLUB:
                  case GameScene.BATTLEFILED:
                  case GameScene.WORLDBOSS:
                  case GameScene.TREASURE:
                  case GameScene.GAMEARENA:
                  case GameScene.MAKEEQUIPMENT:
                     _loc2_ = NetConst.CS_CHAT_SENDTOWN;
                     break;
                  case GameScene.PORT:
                     _loc2_ = NetConst.CS_CHAT_SENDHARBOR;
                     break;
                  case GameScene.RESAREA:
                     _loc2_ = NetConst.CS_CHAT_SENDRESOURCE;
               }
               break;
            case ChannelLib.CHANNEL_GROUP:
               _loc2_ = NetConst.CS_CHAT_SENDGROUP;
               break;
            case ChannelLib.CHANNEL_GUILD:
               _loc2_ = NetConst.CS_CHAT_SENDGUILD;
               break;
            case ChannelLib.CHANNEL_PRIVATE:
               _loc2_ = NetConst.CS_CHAT_SENDPERSONAL;
               break;
            case ChannelLib.CHANNEL_WORLD:
               _loc2_ = NetConst.CS_CHAT_SENDWORLD;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHAT_SENDMSG,this.sendMsgHandler);
         if(this.currentChannel == ChannelLib.CHANNEL_PRIVATE)
         {
            BabelTimeSocket.getInstance().sendMessage(_loc2_,new SocketCallback(NetConst.RE_CHAT_SENDMSG),this.msgSend.target,this.msgSend.messageText,this.msgSend.ignore);
         }
         else
         {
            BabelTimeSocket.getInstance().sendMessage(_loc2_,new SocketCallback(NetConst.RE_CHAT_SENDMSG),this.msgSend.messageText,this.msgSend.ignore);
         }
      }
      
      private function sendMsgHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         var _loc5_:Array = null;
         var _loc6_:MessageReceive = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHAT_SENDMSG,this.sendMsgHandler);
         if(param1.data == "noPermissions")
         {
            return;
         }
         if(this.currentChannel != ChannelLib.CHANNEL_PRIVATE)
         {
            if(param1.data)
            {
               _loc4_ = this.msgSend.messageText.match(/<a href.*?<\/a>/);
               if(!((_loc4_) && _loc4_.length))
               {
                  MsgSendCollProxy(facade.retrieveProxy(MsgSendCollProxy.NAME)).addMessage(this.msgSend);
               }
            }
            return;
         }
         var _loc2_:int = int(param1.data.error_code);
         switch(_loc2_)
         {
            case 10000:
               this.msgSend.messageText = param1.data.message;
               this.msgSend.utid = param1.data.utid;
               _loc5_ = this.msgSend.messageText.match(/<a href.*?<\/a>/);
               if(!((_loc5_) && _loc5_.length))
               {
                  MsgSendCollProxy(facade.retrieveProxy(MsgSendCollProxy.NAME)).addMessage(this.msgSend);
               }
               _loc6_ = new MessageReceive(this.createMessage(this.msgSend));
               MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME)).setReceiveMessage(_loc6_);
               break;
            case 10001:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.2"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               break;
            case 10002:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               break;
            case 10003:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.17"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               break;
            case 10100:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("chat.12"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
         }
      }
      
      private function createMessage(param1:MessageSend) : Object
      {
         MsgSendCollProxy(facade.retrieveProxy(MsgSendCollProxy.NAME)).addMessage(param1);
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

