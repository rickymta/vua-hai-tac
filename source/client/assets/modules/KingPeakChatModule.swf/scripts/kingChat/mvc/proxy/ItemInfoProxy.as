package kingChat.mvc.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.ChannelLib;
   import game.modules.chat.msgInfo.MessageCollection;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.chat.proxy.MsgReceiveCollProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.ChineseString;
   import util.Globalization;
   
   public class ItemInfoProxy extends Proxy
   {
      
      public static const NAME:String = "chat.mvc.proxy.ItemInfoProxy";
      
      public function ItemInfoProxy()
      {
         super(NAME);
      }
      
      public function getItemInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ITEMINFO_ITEMINFO,this.getItemInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ITEMINFO_ITEMINFO,new SocketCallback(NetConst.RE_ITEMINFO_ITEMINFO),param1);
      }
      
      private function getItemInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ITEMINFO_ITEMINFO,this.getItemInfoHandler);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_ITEMINFO,ItemFactory.creatItem(param1.data,false,false));
         }
      }
      
      public function localSocketChatItem(param1:int, param2:int, param3:int, param4:MessageSend) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAK_FIGHT_LOCALCHAT,this.reLocalSocketChatItem);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAK_FIGHT_LOCALCHAT,new SocketCallback(NetConst.RE_PEAK_FIGHT_LOCALCHAT,[param2,param3,param4]),param1,param2,param3);
      }
      
      private function reLocalSocketChatItem(param1:SocketDataEvent) : void
      {
         var sendType:int;
         var costNum:int;
         var curMsg:MessageSend;
         var sendTipStr:String;
         var baginfo:Object = null;
         var grid:* = undefined;
         var curId:String = null;
         var chatCostStr:String = null;
         var chatCostArr:Array = null;
         var chatItemArr:Array = null;
         var chatNeedItemId:int = 0;
         var chatNeedItemNum:int = 0;
         var itemTem:IBasicInterface = null;
         var curItem:Item = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAK_FIGHT_LOCALCHAT,this.reLocalSocketChatItem);
         sendType = int((e.callbackParames as Array)[0]);
         costNum = int((e.callbackParames as Array)[1]);
         curMsg = (e.callbackParames as Array)[2];
         sendTipStr = "";
         if(e.data)
         {
            if(sendType == 1)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - costNum;
               if(costNum != 0)
               {
                  sendTipStr = StringUtil.substitute(Globalization.getString("peakKingFight.25"),ChineseString.desNumInSingle(costNum) + Globalization.getString("Gl.44"));
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":sendTipStr,
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
            else if(sendType == 2)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - costNum;
               if(costNum != 0)
               {
                  sendTipStr = StringUtil.substitute(Globalization.getString("peakKingFight.25"),costNum + Globalization.getString("Gl.43"));
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":sendTipStr,
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
            else if(sendType == 3)
            {
               if(costNum != 0)
               {
                  curId = String(MainData.getInstance().peakFightData.id);
                  chatCostStr = XmlManager.peakFight.children().(@id == curId).attribute("chat_cost");
                  chatCostArr = chatCostStr.split(",");
                  chatItemArr = String(chatCostArr[1]).split("|");
                  chatNeedItemId = int(chatItemArr[0]);
                  chatNeedItemNum = int(chatItemArr[1]);
                  itemTem = ItemManager.getInstance().getItemTemplate(String(chatNeedItemId));
                  sendTipStr = StringUtil.substitute(Globalization.getString("peakKingFight.26"),chatNeedItemNum,itemTem.name);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":sendTipStr,
                     "textFormat":TextFormatLib.format_0x00FF00_12px
                  });
               }
            }
            baginfo = e.data.baginfo;
            for(grid in baginfo)
            {
               if(baginfo[grid])
               {
                  curItem = ItemFactory.creatItem(baginfo[grid]);
                  MainData.getInstance().bagData.setGridItem(grid,curItem);
               }
            }
            sendNotification(NoticeConst.SC_PEAK_FIGHTCHAT_LOCALITEM,curMsg);
         }
      }
      
      public function getPeakChatLogs() : void
      {
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).regCallback(NetConst.RE_PEAK_FIGHT_GETCHATLOGS,this.reGetPeakChatLogs);
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).sendMessage(NetConst.CS_PEAK_FIGHT_GETCHATLOGS,new SocketCallback(NetConst.RE_PEAK_FIGHT_GETCHATLOGS));
      }
      
      private function reGetPeakChatLogs(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:MsgReceiveCollProxy = null;
         var _loc4_:MessageCollection = null;
         var _loc5_:int = 0;
         var _loc6_:MessageReceive = null;
         BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_PEAK_KINGFIGHT).removeCallback(NetConst.RE_PEAK_FIGHT_GETCHATLOGS,this.reGetPeakChatLogs);
         if(param1.data)
         {
            _loc2_ = param1.data.msgs;
            _loc3_ = MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME));
            _loc4_ = _loc3_.getPeakKingMsgListByChannel(ChannelLib.KINGPEAK_PIRVATE);
            _loc4_.removeCurChannelAllMessage();
            _loc5_ = 0;
            while(_loc5_ < _loc2_.length)
            {
               _loc6_ = new MessageReceive(_loc2_[_loc5_].msg);
               MsgReceiveCollProxy(facade.retrieveProxy(MsgReceiveCollProxy.NAME)).setReceiveMessage(_loc6_);
               _loc5_++;
            }
            sendNotification(NoticeConst.SC_PEAK_FIGHT_TOGETCHATLOGS);
         }
      }
   }
}

