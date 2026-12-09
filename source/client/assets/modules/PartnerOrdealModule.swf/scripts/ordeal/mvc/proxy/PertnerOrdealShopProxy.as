package ordeal.mvc.proxy
{
   import game.data.MainData;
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
   import ordeal.mvc.view.ui.PrizeExchangeWin;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PertnerOrdealShopProxy extends Proxy
   {
      
      public static const NAME:String = "ordeal.mvc.proxy.PertnerOrdealShopProxy";
      
      public function PertnerOrdealShopProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function initShop() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOPINFO,this.onInitShopCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOPINFO,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOPINFO),"partnertrialshop");
      }
      
      private function onInitShopCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOPINFO,this.onInitShopCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            sendNotification(NoticeConst.SC_PERTNERORDEAL_SHOP_INIT,_loc2_);
         }
      }
      
      public function exchangeItem(param1:Object) : void
      {
         var _loc2_:uint = uint(param1.id);
         var _loc3_:uint = uint(param1.num);
         var _loc4_:Object = PrizeExchangeWin.getExchangeInfoByExchangeId(_loc2_);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOP_EXITEM,this.onBuyItemCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOP_EXITEM,new SocketCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOP_EXITEM,[_loc4_,_loc3_]),"partnertrialshop",_loc2_,_loc3_);
      }
      
      private function onBuyItemCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PERTNERORDEAL_PARTNERTRIAL_EXCHANGSHOP_EXITEM,this.onBuyItemCallBack);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            if(param1.data == "noPoint")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.9"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(param1.data == "noPrestige")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.10"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(param1.data == "noLevel")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.11"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(param1.data == "noExTimes")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("AttackTeamGroupUpMoudle.12"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            for(_loc3_ in _loc2_)
            {
               if(_loc2_[_loc3_].item_template_id)
               {
                  _loc7_ = ItemFactory.creatItem(_loc2_[_loc3_]);
                  MainData.getInstance().bagData.setGridItem(_loc3_,_loc7_);
               }
            }
            _loc4_ = param1.callbackParames[0];
            _loc5_ = param1.callbackParames[1];
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AttackTeamGroupUpMoudle.13"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            _loc6_ = MessageReceive.getItemColorName(_loc4_.tempId);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.67"),_loc6_,_loc5_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_PERTNERORDEAL_EXCHANGE_ITEM,_loc2_);
         }
      }
   }
}

