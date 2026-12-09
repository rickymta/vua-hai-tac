package preferenceshop.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PreferenceShopProxy extends Proxy
   {
      
      public static const NAME:String = "preferenceshop.proxy.PreferenceShopProxy";
      
      public function PreferenceShopProxy()
      {
         super(NAME);
      }
      
      public function getPreShopInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PREFERENCE_SHOP_INFO,this.getPayRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PREFERENCE_SHOP_INFO,new SocketCallback(NetConst.RE_PREFERENCE_SHOP_INFO));
      }
      
      private function getPayRewardHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PREFERENCE_SHOP_INFO,this.getPayRewardHandler);
         if(param1.data != null)
         {
            sendNotification(NoticeConst.SC_GET_PREFRENCE_ITEMINFO,param1.data);
         }
      }
      
      public function buyItem(param1:int, param2:int, param3:int, param4:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BUY_PREFERENCE_SHOP_ITEM,this.getBuyItemHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_PREFERENCE_SHOP_ITEM,new SocketCallback(NetConst.RE_BUY_PREFERENCE_SHOP_ITEM,[param4]),param1,param2,param3);
      }
      
      private function getBuyItemHandler(param1:SocketDataEvent) : void
      {
         var tips:String;
         var cost:int;
         var bagInfo:Object = null;
         var grid:* = undefined;
         var curNum:int = 0;
         var item:Item = null;
         var nowNum:int = 0;
         var nameStr:String = null;
         var num:int = 0;
         var e:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_PREFERENCE_SHOP_ITEM,this.getBuyItemHandler);
         tips = "";
         cost = int((e.callbackParames as Array)[0]);
         if(e.data != null)
         {
            if(MainData.getInstance().bagData.available)
            {
               bagInfo = e.data.bag;
               for(grid in bagInfo)
               {
                  curNum = int(MainData.getInstance().bagData.getNumItemByItemTemplate(bagInfo[grid].item_template_id));
                  item = ItemFactory.creatItem(bagInfo[grid]);
                  nowNum = item.item_num - curNum;
                  MainData.getInstance().bagData.setGridItem(grid,item);
                  nameStr = XmlManager.itemsConf.children().item.(@id == bagInfo[grid].item_template_id).attribute("name");
                  num = nowNum;
                  tips += "\n" + nameStr + "*" + num;
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - cost;
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("preferenceshop.2") + tips,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               this.getPreShopInfo();
            }
         }
      }
   }
}

