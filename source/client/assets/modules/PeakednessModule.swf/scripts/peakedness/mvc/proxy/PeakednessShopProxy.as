package peakedness.mvc.proxy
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
   import org.puremvc.as3.patterns.proxy.Proxy;
   import peakedness.mvc.view.win.PrizeExchangeWin;
   import util.Globalization;
   
   public class PeakednessShopProxy extends Proxy
   {
      
      public static const NAME:String = "peakedness.mvc.proxy.PeakednessShopProxy";
      
      public function PeakednessShopProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function buyItem(param1:Object) : void
      {
         var _loc2_:uint = uint(param1.id);
         var _loc3_:uint = uint(param1.num);
         var _loc4_:Object = PrizeExchangeWin.getExchangeInfoByExchangeId(_loc2_);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_SHOP_BUYITEM,this.onBuyItemCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_SHOP_BUYITEM,new SocketCallback(NetConst.RE_PEAKEDNESS_SHOP_BUYITEM,[_loc4_,_loc3_]),"mountainshop",_loc2_,_loc3_);
      }
      
      private function onBuyItemCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:String = null;
         var _loc7_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_SHOP_BUYITEM,this.onBuyItemCallBack);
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
            sendNotification(NoticeConst.SC_PEAKEDNESS_SHOP_BUYITEM,_loc2_);
         }
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PEAKEDNESS_SHOP_GETINFO,this.onGetInfoCallBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PEAKEDNESS_SHOP_GETINFO,new SocketCallback(NetConst.RE_PEAKEDNESS_SHOP_GETINFO),"mountainshop");
      }
      
      private function onGetInfoCallBack(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         if(param1.error == "ok")
         {
            _loc2_ = param1.data;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PEAKEDNESS_SHOP_GETINFO,this.onGetInfoCallBack);
            sendNotification(NoticeConst.SC_PEAKEDNESS_SHOP_GETINFO,_loc2_);
         }
      }
   }
}

