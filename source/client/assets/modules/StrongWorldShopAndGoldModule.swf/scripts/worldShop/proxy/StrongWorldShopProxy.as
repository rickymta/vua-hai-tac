package worldShop.proxy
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
   
   public class StrongWorldShopProxy extends Proxy
   {
      
      public static const NAME:String = "StrongWorldShopProxy";
      
      public function StrongWorldShopProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getStrongShopInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_STRONG_WORLD_GETINFO,this.reStrongShopInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_STRONG_WORLD_GETINFO,new SocketCallback(NetConst.RE_STRONG_WORLD_GETINFO));
      }
      
      private function reStrongShopInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_STRONG_WORLD_GETINFO,this.reStrongShopInfoBack);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_STRONG_WORLD_SHOP_GETINGO,param1.data);
         }
      }
      
      public function buyStrongShopItem(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BUY_STRONGWORLD_SHOPITEM,this.rebuyStrongItem);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_STRONGWORLD_SHOPITEM,new SocketCallback(NetConst.RE_BUY_STRONGWORLD_SHOPITEM,[param1,param2,param3]),param1,param2);
      }
      
      private function rebuyStrongItem(param1:SocketDataEvent) : void
      {
         var _loc9_:* = undefined;
         var _loc10_:String = null;
         var _loc11_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_STRONGWORLD_SHOPITEM,this.rebuyStrongItem);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         var _loc5_:Object = param1.data.bagInfo;
         var _loc6_:String = "";
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         for(_loc9_ in _loc5_)
         {
            if(_loc5_[_loc9_].item_template_id)
            {
               _loc7_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc5_[_loc9_].item_template_id));
               _loc11_ = ItemFactory.creatItem(_loc5_[_loc9_]);
               MainData.getInstance().bagData.setGridItem(_loc9_,_loc11_);
               _loc8_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc5_[_loc9_].item_template_id));
               _loc3_ = int(_loc8_ - _loc7_);
            }
            _loc10_ = StringUtil.substitute(Globalization.getString("StrongWorldFight.19"),_loc11_.name,_loc3_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc10_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
         }
         sendNotification(NoticeConst.SC_STRONG_WORLD_SHOP_BUYITEM,{
            "dt":param1.data,
            "costP":_loc4_
         });
      }
      
      public function refreshStrongShopInfo(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REFRESH_STRONG_WORLDSHOP_ITEM,this.reStrongShopInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REFRESH_STRONG_WORLDSHOP_ITEM,new SocketCallback(NetConst.RE_REFRESH_STRONG_WORLDSHOP_ITEM,[param1,param2]),param1);
      }
      
      private function reStrongShopInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REFRESH_STRONG_WORLDSHOP_ITEM,this.reStrongShopInfo);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         if(param1.data)
         {
            if(_loc2_ == 2)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            }
            sendNotification(NoticeConst.SC_STRONG_WORLD_SHOP_REFRESH,param1.data);
         }
      }
   }
}

