package cardActivity.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class CardActivityProxy extends Proxy
   {
      
      public static const NAME:String = "CardActivityProxy";
      
      public function CardActivityProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function addCardHand(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ADD_CARD_ACTIVITY,this.onAddHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADD_CARD_ACTIVITY,new SocketCallback(NetConst.RE_ADD_CARD_ACTIVITY,[param1,param2,param3]),param1);
      }
      
      private function onAddHandler(param1:SocketDataEvent) : void
      {
         var _loc5_:Object = null;
         var _loc6_:* = undefined;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ADD_CARD_ACTIVITY,this.onAddHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.19"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(param1.data != "err")
         {
            _loc5_ = param1.data;
            for(_loc6_ in _loc5_)
            {
               _loc7_ = ItemFactory.creatItem(_loc5_[_loc6_]);
               MainData.getInstance().bagData.setGridItem(_loc6_,_loc7_);
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.13"),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.CS_ADD_CARD_SUC,_loc3_);
            this.getAddNum();
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.14"),
               "textFormat":TextFormatLib.format_0xFFFFFF_12px
            });
         }
      }
      
      public function exchangeCardHandler(param1:int, param2:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_CARD_ITEM,this.onExchangeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_CARD_ITEM,new SocketCallback(NetConst.RE_EXCHANGE_CARD_ITEM,[param1,param2]),param1);
      }
      
      private function onExchangeHandler(param1:SocketDataEvent) : void
      {
         var _loc4_:Object = null;
         var _loc5_:* = undefined;
         var _loc6_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_CARD_ITEM,this.onExchangeHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:String = (param1.callbackParames as Array)[1];
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(param1.data != "err")
         {
            param1.data.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.belly));
            param1.data.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.experience));
            param1.data.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.gold));
            param1.data.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.execution));
            param1.data.prestige && (MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + int(param1.data.prestige));
            _loc4_ = param1.data.grid;
            for(_loc5_ in _loc4_)
            {
               _loc6_ = ItemFactory.creatItem(_loc4_[_loc5_]);
               MainData.getInstance().bagData.setGridItem(_loc5_,_loc6_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("cardActivityAct.15"),_loc3_),
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.CS_ADD_CARD_SUC,_loc2_);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      public function getAddNum() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ADD_CARD_NUM,this.onAddNumUpdata);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ADD_CARD_NUM,new SocketCallback(NetConst.RE_ADD_CARD_NUM));
      }
      
      private function onAddNumUpdata(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ADD_CARD_NUM,this.onAddNumUpdata);
         if(param1.data != "err")
         {
            if(param1.data != null)
            {
               _loc2_ = param1.data;
               sendNotification(NoticeConst.CS_ADD_NUM_UPDATA,_loc2_);
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.16"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
   }
}

