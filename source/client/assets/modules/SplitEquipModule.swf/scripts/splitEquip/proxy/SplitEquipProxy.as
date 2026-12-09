package splitEquip.proxy
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.DirectUse;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.items.framework.items.MountsItem;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Mounts;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class SplitEquipProxy extends Proxy
   {
      
      public static const NAME:String = "splitEquip.proxy.SplitEquipProxy";
      
      public var isAuto:Boolean = false;
      
      public function SplitEquipProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getExchangeItemInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_GETEXCHANGEINFO,this.getExchangeItemInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_GETEXCHANGEINFO,new SocketCallback(NetConst.RE_EXCHANGE_GETEXCHANGEINFO));
      }
      
      private function getExchangeItemInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_GETEXCHANGEINFO,this.getExchangeItemInfoHandler);
         if(param1.data.hasOwnProperty("va_items"))
         {
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM,param1.data.va_items);
         }
      }
      
      public function exchangeItem(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_EXCHANGE,this.exchangeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_EXCHANGE,new SocketCallback(NetConst.RE_EXCHANGE_EXCHANGE,[param1]),param1);
      }
      
      private function exchangeHandler(param1:SocketDataEvent) : void
      {
         var itemID:int = 0;
         var item:Item = null;
         var grid:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_EXCHANGE,this.exchangeHandler);
         if(e.data.exchange_success)
         {
            itemID = int(e.callbackParames[0]);
            item = ItemManager.getInstance().getItemInstanceByID(itemID);
            grid = int(MainData.getInstance().bagData.userBag.getItemGid(item));
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + item.item_num * item.sellNum;
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - item.item_num * int(XmlManager.duihuan.children().(@id == Object(item.template).splitID).@yueli);
            MainData.getInstance().bagData.setGridItem(grid,null);
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM,e.data.va_items,"showEffect");
         }
      }
      
      public function exchangeTreasureItem(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_TREASUREITEM,this.exchangeTreasureItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_TREASUREITEM,new SocketCallback(NetConst.RE_EXCHANGE_TREASUREITEM,[param1]),param1);
      }
      
      private function exchangeTreasureItemHandler(param1:SocketDataEvent) : void
      {
         var itemID:int = 0;
         var item:Item = null;
         var grid:int = 0;
         var tips:String = null;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_TREASUREITEM,this.exchangeTreasureItemHandler);
         if(e.data.exchange_success)
         {
            itemID = int(e.callbackParames[0]);
            item = ItemManager.getInstance().getItemInstanceByID(itemID);
            grid = int(MainData.getInstance().bagData.userBag.getItemGid(item));
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + item.item_num * item.sellNum;
            if(item is TreasureItem)
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - item.item_num * TreasureItem(item).yueli;
            }
            else
            {
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - item.item_num * int(XmlManager.duihuan.children().(@id == Object(item.template).splitID).@yueli);
            }
            MainData.getInstance().bagData.setGridItem(grid,null);
            tips = "\n";
            if(e.data.items.elementsStone)
            {
               tips += StringUtil.substitute(Globalization.getString("split.22"),e.data.items.elementsStone) + "\n";
            }
            if(e.data.items.energyStone)
            {
               tips += StringUtil.substitute(Globalization.getString("split.21"),e.data.items.energyStone) + "\n";
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("split.20"),tips),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM);
         }
      }
      
      public function exchangeDevilFruit(param1:Item) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_EXCHANGEDAIMONAPPLEITEM,this.exchangeDevilFruitHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_EXCHANGEDAIMONAPPLEITEM,new SocketCallback(NetConst.RE_EXCHANGE_EXCHANGEDAIMONAPPLEITEM,[param1]),param1.item_id);
      }
      
      public function exchangeDevilFruitHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Item = null;
         var _loc3_:Item = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_EXCHANGEDAIMONAPPLEITEM,this.exchangeDevilFruitHandler);
         if(param1.data.exchange_success)
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_.item_id);
            _loc4_ = int(MainData.getInstance().bagData.userBag.getItemGid(_loc3_));
            MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(Template_DevilFruit(_loc2_.template).decompose_need_prestige[1]);
            MainData.getInstance().bagData.setGridItem(_loc4_,null);
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM,{
               "items":param1.data.va_items,
               "item":_loc2_
            },"showEffect");
         }
      }
      
      public function exchangeMountsItem(param1:Item) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGEEXCHANGEHORSEDECORATIONITEM,this.exchangeMountsHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGEEXCHANGEHORSEDECORATIONITEM,new SocketCallback(NetConst.RE_EXCHANGEEXCHANGEHORSEDECORATIONITEM,[param1]),param1.item_id);
      }
      
      private function exchangeMountsHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Item = null;
         var _loc3_:Item = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGEEXCHANGEHORSEDECORATIONITEM,this.exchangeMountsHandler);
         if(param1.data.exchange_success)
         {
            _loc2_ = param1.callbackParames[0];
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_.item_id);
            _loc4_ = int(MainData.getInstance().bagData.userBag.getItemGid(_loc3_));
            if(_loc2_ is MountsItem)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(Template_Mounts(_loc2_.template).split_getDecorationCrystal[1] * MountsItem(_loc2_).item_num);
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(Template_Mounts(_loc2_.template).split_getDecorationCrystal[0] * MountsItem(_loc2_).item_num);
            }
            else
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(Template_DirectUse(_loc2_.template).split_CostexpGetbellyGetcrystal[1] * DirectUse(_loc2_).item_num);
               MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num - int(Template_DirectUse(_loc2_.template).split_CostexpGetbellyGetcrystal[0] * DirectUse(_loc2_).item_num);
            }
            MainData.getInstance().bagData.setGridItem(_loc4_,null);
            if(_loc2_ is MountsItem)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("split.28"),int(Template_Mounts(_loc2_.template).split_getDecorationCrystal[2] * MountsItem(_loc2_).item_num)),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("split.28"),int(Template_DirectUse(_loc2_.template).split_CostexpGetbellyGetcrystal[2] * DirectUse(_loc2_).item_num)),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM);
         }
      }
      
      public function exchangeFashion(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPLITE_FASHION,this.exchangeFashionHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPLITE_FASHION,new SocketCallback(NetConst.RE_SPLITE_FASHION,[param1]),param1);
      }
      
      private function exchangeFashionHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPLITE_FASHION,this.exchangeFashionHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_);
            _loc4_ = int(MainData.getInstance().bagData.userBag.getItemGid(_loc3_));
            MainData.getInstance().userData.belly_num = param1.data.curbelly;
            MainData.getInstance().userData.experience_num = param1.data.curexperience;
            MainData.getInstance().bagData.setGridItem(_loc4_,null);
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM,param1.data.va_items,"showEffect");
         }
      }
      
      public function exchangePartnerDress(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_EXCHANGEPARTNERDRESSITEM,this.exchangePartnerDressHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_EXCHANGEPARTNERDRESSITEM,new SocketCallback(NetConst.RE_EXCHANGE_EXCHANGEPARTNERDRESSITEM,[param1]),param1);
      }
      
      private function exchangePartnerDressHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Item = null;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_EXCHANGEPARTNERDRESSITEM,this.exchangePartnerDressHandler);
         if(param1.data.success)
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_);
            _loc4_ = int(MainData.getInstance().bagData.userBag.getItemGid(_loc3_));
            MainData.getInstance().userData.belly_num = param1.data.curbelly;
            MainData.getInstance().userData.experience_num = param1.data.curexperience;
            MainData.getInstance().bagData.setGridItem(_loc4_,null);
            sendNotification(NoticeConst.SC_CHANGE_FRIENDITEM,param1.data.va_items,"showEffect");
         }
      }
      
      public function receive() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_RECIEVE,this.receiveHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_RECIEVE,new SocketCallback(NetConst.RE_EXCHANGE_RECIEVE));
      }
      
      private function receiveHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_RECIEVE,this.receiveHandler);
         for(_loc2_ in param1.data)
         {
            _loc3_ = ItemFactory.creatItem(param1.data[_loc2_]);
            MainData.getInstance().bagData.setGridItem(int(_loc2_),_loc3_);
         }
         sendNotification(NoticeConst.SC_RECEIVECHANGE_FRIENDITEM);
      }
   }
}

