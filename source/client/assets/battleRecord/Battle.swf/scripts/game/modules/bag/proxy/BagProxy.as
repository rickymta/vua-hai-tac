package game.modules.bag.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.store.configDatas.CurrencyType;
   import game.modules.store.proxys.StoreProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class BagProxy extends Proxy
   {
      
      public static const NAME:String = "BagProxy";
      
      public function BagProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_BAGINFO,this.freshBagInfo);
      }
      
      private function freshBagInfo(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc2_:Object = param1.data[0];
         for(_loc3_ in _loc2_)
         {
            MainData.getInstance().bagData.setGridItem(_loc3_,ItemFactory.creatItem(_loc2_[_loc3_]));
         }
      }
      
      public function freshBagData() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_ARRANGEBAGINFO,this.bagInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_ARRANGEBAGINFO,new SocketCallback(NetConst.RE_BAG_ARRANGEBAGINFO));
      }
      
      private function bagInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_ARRANGEBAGINFO,this.bagInfoHandler);
         if(param1.error == "ok")
         {
            for(_loc2_ in param1.data)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemManager.getInstance().getItemInstanceByID(int(param1.data[_loc2_])));
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.44"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         sendNotification(NoticeConst.SC_FREASHBAG);
      }
      
      public function arrangeDepot() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_ARRANGEDEPOT,this.arrangeDepotHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_ARRANGEDEPOT,new SocketCallback(NetConst.RE_BAG_ARRANGEDEPOT));
      }
      
      private function arrangeDepotHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_ARRANGEDEPOT,this.arrangeDepotHandler);
         if(param1.error == "ok")
         {
            for(_loc2_ in param1.data)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc2_),ItemManager.getInstance().getItemInstanceByID(int(param1.data[_loc2_])));
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.44"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
         sendNotification(NoticeConst.SC_ARRANGEDEPOT);
      }
      
      public function destroyItem(param1:Object) : void
      {
         var data:Object = param1;
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_DESTROYTEM,function(param1:SocketDataEvent):void
         {
            var _loc3_:Object = null;
            BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_DESTROYTEM,arguments.callee);
            if(param1.data)
            {
               _loc3_ = (param1.callbackParames as Array)[0];
               MainData.getInstance().bagData.setGridItem(_loc3_.gid,null);
            }
         });
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_DESTROYITEM,new SocketCallback(NetConst.RE_BAG_DESTROYTEM,[data]),data.gid,data.itemID);
      }
      
      public function sellItem(param1:Object) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BAG_SELLITEM,this.sellHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BAG_SELLITEM,new SocketCallback(NetConst.RE_BAG_SELLITEM,[param1]),param1.gid,param1.itemID,param1.num);
      }
      
      private function sellHandler(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:game.items.framework.items.Item = null;
         var _loc6_:String = null;
         var _loc7_:* = undefined;
         var _loc8_:game.items.framework.items.Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BAG_SELLITEM,arguments.callee);
         if(param1.error == "ok")
         {
            _loc3_ = param1.data;
            if(this.checkSellOk(_loc3_))
            {
               _loc4_ = (param1.callbackParames as Array)[0];
               _loc5_ = MainData.getInstance().bagData.getGridItem(_loc4_.gid);
               this.sellCost(_loc5_.sellType,_loc5_.sellNum * _loc4_.num);
               _loc6_ = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc5_.quality));
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("bag.50"),_loc6_,_loc5_.name,_loc5_.sellNum * _loc4_.num),
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               if(_loc5_.item_num > _loc4_.num)
               {
                  _loc7_ = _loc5_.data;
                  _loc7_.item_num = _loc5_.item_num - _loc4_.num;
                  _loc8_ = ItemFactory.creatItem(_loc7_);
                  MainData.getInstance().bagData.setGridItem(_loc4_.gid,_loc8_);
               }
               else
               {
                  ItemManager.getInstance().unregItemInstance(_loc5_.item_id);
                  MainData.getInstance().bagData.setGridItem(_loc4_.gid,null);
               }
               StoreProxy(facade.retrieveProxy(StoreProxy.NAME)).addRepurchaseItem(ItemFactory.creatItem(_loc3_.item_info,true,false),_loc3_.sell_time);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.maichushibai,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
      }
      
      private function checkSellOk(param1:Object) : Boolean
      {
         return param1.hasOwnProperty("sell_time");
      }
      
      private function sellCost(param1:int, param2:int) : void
      {
         switch(param1)
         {
            case CurrencyType.BELLY:
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param2;
               break;
            case CurrencyType.FOOD:
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param2;
               break;
            case CurrencyType.GIFT_CASH:
               MainData.getInstance().userData.gift_cash = MainData.getInstance().userData.gift_cash + param2;
               break;
            case CurrencyType.REWARD_POINT:
               MainData.getInstance().userData.reward_point = MainData.getInstance().userData.reward_point + param2;
               break;
            case CurrencyType.SPECIAL:
         }
      }
   }
}

