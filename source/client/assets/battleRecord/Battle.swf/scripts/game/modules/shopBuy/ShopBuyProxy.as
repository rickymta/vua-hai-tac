package game.modules.shopBuy
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ShopBuyProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.shopBuy.ShopBuyProxy";
      
      public function ShopBuyProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function buyKongdaobeiHandler(param1:String, param2:uint, param3:int) : void
      {
         var _loc4_:BabelTimeSocket = null;
         if(param3 == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
         {
            _loc4_ = BabelTimeSocket.getInstance();
            _loc4_.sendMessage(NetConst.CS_BUY_KONGDAOBEI,new SocketCallback(NetConst.RE_BUY_KONGDAOBEI,[param2,param3]),param1,param2);
         }
         else if(param3 == ShopBuyTypeConfig.BUY_CARD_WIN)
         {
            _loc4_ = BabelTimeSocket.getInstance(BabelTimeSocket.SOCKET_GENERAL_CARD);
            _loc4_.sendMessage(NetConst.CS_BUY_CARD_KONGDAOBEI,new SocketCallback(NetConst.RE_BUY_KONGDAOBEI,[param2,param3]),param2);
         }
         _loc4_.regCallback(NetConst.RE_BUY_KONGDAOBEI,this.buyKongBellyResult);
      }
      
      private function buyKongBellyResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_KONGDAOBEI,this.buyKongBellyResult);
         if(param1.data == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = XmlManager.getXml("card_config").card_config.@exchange.split(",");
            _loc5_ = int(_loc4_[0].split("|")[0]);
            _loc6_ = int(_loc4_[0].split("|")[1]);
            _loc7_ = int(_loc2_ * _loc5_ / _loc6_);
            sendNotification(NoticeConst.SC_BUY_KONGDAOBEI,[_loc2_,_loc7_]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.74"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            if(_loc3_ == ShopBuyTypeConfig.BUY_ACTIVITY_WIN)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc7_;
            }
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.75"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

