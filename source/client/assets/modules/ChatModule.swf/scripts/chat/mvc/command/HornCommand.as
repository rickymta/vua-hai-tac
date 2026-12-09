package chat.mvc.command
{
   import chat.mvc.proxy.ItemInfoProxy;
   import chat.mvc.proxy.MessageSend;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.card.manager.CardManager;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class HornCommand extends SimpleCommand
   {
      
      private var msgSend:MessageSend;
      
      private var channel:String;
      
      public function HornCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:ItemInfoProxy = null;
         var _loc6_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         switch(param1.getName())
         {
            case NoticeConst.CS_HORN_SENDMSG:
               _loc2_ = "";
               this.msgSend = param1.getBody() as MessageSend;
               this.channel = this.msgSend.sendChannel;
               if(this.msgSend.messageText == "")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("chat.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px,
                     "point":new Point(50,480)
                  });
                  return;
               }
               if(this.channel == ChannelLib.HORN_BROADCAST)
               {
                  _loc2_ = NetConst.CS_CHAT_SENDCURRENT;
               }
               if(!BabelTimeSocket.getInstance().hasEventListener(NetConst.RE_CHAT_SENDHORN))
               {
                  BabelTimeSocket.getInstance().regCallback(NetConst.RE_CHAT_SENDHORN,this.sendHornHandler);
               }
               BabelTimeSocket.getInstance().sendMessage(_loc2_,new SocketCallback(NetConst.RE_CHAT_SENDHORN),this.msgSend.messageText,this.msgSend.hornType);
               break;
            case NoticeConst.CS_CARD_HORN:
               _loc2_ = "";
               this.msgSend = param1.getBody().msg as MessageSend;
               this.channel = this.msgSend.sendChannel;
               _loc3_ = MainData.getInstance().userData.uname;
               _loc4_ = int(param1.getBody().needGold);
               if(this.msgSend.messageText == "")
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("chat.1"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px,
                     "point":new Point(50,480)
                  });
                  return;
               }
               if(this.channel == ChannelLib.CHANNEL_CARDHORN)
               {
                  _loc2_ = NetConst.CS_CARD_HORN;
               }
               if(!BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).hasEventListener(NetConst.RE_CARD_HORN))
               {
                  BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).regCallback(NetConst.RE_CARD_HORN,this.sendCardHornHandler);
               }
               BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).sendMessage(_loc2_,new SocketCallback(NetConst.RE_CARD_HORN,[_loc4_]),_loc3_,this.msgSend.messageText);
               break;
            case NoticeConst.CS_GRAP_REDPAPER:
               if(!AppFacade.instance.hasProxy(ItemInfoProxy.NAME))
               {
                  AppFacade.instance.registerProxy(new ItemInfoProxy());
               }
               _loc5_ = facade.retrieveProxy(ItemInfoProxy.NAME) as ItemInfoProxy;
               _loc6_ = param1.getBody();
               _loc7_ = int(_loc6_.redId);
               _loc8_ = int(_loc6_.redLocation);
               _loc9_ = int(_loc6_.redType);
               _loc5_.grapRedPaperInfo(_loc9_,_loc8_,_loc7_);
         }
      }
      
      private function sendHornHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         var _loc6_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_CHAT_SENDHORN,this.sendHornHandler);
         if(this.msgSend.hornType == 1)
         {
            _loc2_ = int(XmlManager.speaker.Speaker.@costGold);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
         }
         else if(param1.data)
         {
            _loc3_ = param1.data;
            for(_loc4_ in _loc3_)
            {
               _loc5_ = _loc3_[_loc4_];
               _loc6_ = ItemFactory.creatItem(_loc5_);
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(_loc4_,_loc6_);
               }
            }
         }
         sendNotification(NoticeConst.HORN_SEND_SUCCESS);
      }
      
      private function sendCardHornHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int(param1.callbackParames[0]);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD).removeCallback(NetConst.RE_CARD_HORN,this.sendCardHornHandler);
         CardManager.getInstance().myself.bankGold = CardManager.getInstance().myself.bankGold - _loc2_;
         if(param1.data == "noGold")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("horn.17"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         sendNotification(NoticeConst.HORN_SEND_SUCCESS);
      }
   }
}

