package union.proxy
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
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class UnionShopProxy extends Proxy
   {
      
      public static const NAME:String = "UnionShopProxy";
      
      private static var forbidTime:Number = 4 * 60 * 60 * 1000;
      
      public function UnionShopProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getUnionShopInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNIONSHOP_INFOGET,this.getUnionInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNIONSHOP_INFOGET,new SocketCallback(NetConst.RE_UNIONSHOP_INFOGET));
      }
      
      private function getUnionInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNIONSHOP_INFOGET,this.getUnionInfoBack);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_GET_UNIONSHOPINFO,param1.data);
         }
      }
      
      public function buyUnionItem(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNIONSHOP_BUYITEM,this.rebuyUnionItem);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNIONSHOP_BUYITEM,new SocketCallback(NetConst.RE_UNIONSHOP_BUYITEM,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function rebuyUnionItem(param1:SocketDataEvent) : void
      {
         var _loc9_:* = undefined;
         var _loc10_:String = null;
         var _loc11_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNIONSHOP_BUYITEM,this.rebuyUnionItem);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = 0;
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
            _loc10_ = StringUtil.substitute(Globalization.getString("unionShop.12"),_loc11_.name,_loc3_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc10_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
         }
         if(_loc4_ == 1)
         {
            sendNotification(NoticeConst.SC_UNION_SHOP_BUY_ITEM,param1.data);
         }
         else
         {
            sendNotification(NoticeConst.UNIONSHOP_BUY_SUCCESS_MYSTERY,param1.data);
         }
      }
      
      public function getMysteryShopInfo(param1:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MYSTERYSHOP_INFOGET,this.reMysteryShopInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MYSTERYSHOP_INFOGET,new SocketCallback(NetConst.RE_MYSTERYSHOP_INFOGET,[param1]));
      }
      
      private function reMysteryShopInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MYSTERYSHOP_INFOGET,this.reMysteryShopInfo);
         if(param1.data)
         {
            _loc2_ = int((param1.callbackParames as Array)[0]);
            sendNotification(NoticeConst.SC_MYSTERY_SHOPINFO,{
               "dt":param1.data,
               "refresh":_loc2_
            });
         }
      }
      
      public function buildShopBlleyGold(param1:int, param2:int, param3:int, param4:int, param5:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNIONSHOP_BUILD,this.reBuildShopBellyGold);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNIONSHOP_BUILD,new SocketCallback(NetConst.RE_UNIONSHOP_BUILD,[param1,param2,param3,param4,param5]),param1,param2);
      }
      
      private function reBuildShopBellyGold(param1:SocketDataEvent) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNIONSHOP_BUILD,this.reBuildShopBellyGold);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:int = int((param1.callbackParames as Array)[2]);
         var _loc5_:int = int((param1.callbackParames as Array)[3]);
         var _loc6_:int = int((param1.callbackParames as Array)[4]);
         if(param1.data)
         {
            if(param1.data == "err")
            {
               _loc9_ = int(XmlManager.unionShopXml.children()[0].attribute("shop_needdays"));
               _loc10_ = StringUtil.substitute(Globalization.getString("unionShop.29"),_loc9_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc10_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               return;
            }
            _loc8_ = int(param1.data.guildLevel);
            if(_loc8_ > _loc6_)
            {
               this.getUnionShopInfo();
               this.getMysteryShopInfo(true);
            }
            if(_loc2_ == 1)
            {
               MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc4_;
            }
            else
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc4_;
            }
         }
         var _loc7_:String = StringUtil.substitute(Globalization.getString("unionShop.33"),_loc5_);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc7_,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         sendNotification(NoticeConst.SC_BUILD_UNIONSHOP,param1.data);
      }
      
      public function buildShopByItem(param1:Object, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_UNIONSHOP_BUILD_BYITEM,this.reBuildShopByItemd);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_UNIONSHOP_BUILD_BYITEM,new SocketCallback(NetConst.RE_UNIONSHOP_BUILD_BYITEM,[param2,param3]),param1);
      }
      
      private function reBuildShopByItemd(param1:SocketDataEvent) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:* = undefined;
         var _loc9_:int = 0;
         var _loc10_:String = null;
         var _loc11_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_UNIONSHOP_BUILD_BYITEM,this.reBuildShopByItemd);
         if(param1.data)
         {
            if(param1.data == "err")
            {
               _loc9_ = int(XmlManager.unionShopXml.children()[0].attribute("shop_needdays"));
               _loc10_ = StringUtil.substitute(Globalization.getString("unionShop.29"),_loc9_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc10_,
                  "textFormat":TextFormatLib.format_0x00FF00_12px
               });
               return;
            }
            _loc3_ = param1.data.bagInfo;
            _loc4_ = int((param1.callbackParames as Array)[0]);
            _loc5_ = int((param1.callbackParames as Array)[1]);
            _loc6_ = 0;
            _loc7_ = int(param1.data.guildLevel);
            if(_loc7_ > _loc5_)
            {
               this.getUnionShopInfo();
               this.getMysteryShopInfo(true);
            }
            for(_loc8_ in _loc3_)
            {
               _loc11_ = ItemFactory.creatItem(_loc3_[_loc8_]);
               MainData.getInstance().bagData.setGridItem(_loc8_,_loc11_);
            }
            _loc6_ = int(param1.data.buildNum) - _loc4_;
         }
         var _loc2_:String = StringUtil.substitute(Globalization.getString("unionShop.33"),_loc6_);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0x00FF00_12px
         });
         sendNotification(NoticeConst.SC_BUILD_UNIONSHOP_BYITEM,param1.data);
      }
      
      public function resetMysteryShopInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REFRESH_MYSTERY_INFO,this.reResetMysteryShopInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REFRESH_MYSTERY_INFO,new SocketCallback(NetConst.RE_REFRESH_MYSTERY_INFO));
      }
      
      private function reResetMysteryShopInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REFRESH_MYSTERY_INFO,this.reResetMysteryShopInfo);
         if(param1.data)
         {
            sendNotification(NoticeConst.UNION_MYSTERY_SHOP_REFRESH,param1.data);
            MainData.getInstance().userData.gold_num = param1.data.goldNum;
         }
      }
   }
}

