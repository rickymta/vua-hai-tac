package wanted.proxy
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
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class WantedActProxy extends Proxy
   {
      
      public static const NAME:String = "wanted.proxy.WantedActProxy";
      
      public function WantedActProxy()
      {
         super(NAME);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WANTED_INFO,this.getInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WANTED_INFO,new SocketCallback(NetConst.RE_WANTED_INFO));
      }
      
      private function getInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WANTED_INFO,this.getInfoHandler);
         sendNotification(NoticeConst.SC_GET_WANTED_INFO,param1.data);
      }
      
      public function detailExplainInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WANTED_DETAIL_EXPLAIN,this.detailExplainInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WANTED_DETAIL_EXPLAIN,new SocketCallback(NetConst.RE_WANTED_DETAIL_EXPLAIN));
      }
      
      private function detailExplainInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WANTED_DETAIL_EXPLAIN,this.detailExplainInfoHandler);
         sendNotification(NoticeConst.SC_WANTED_DETAIL_EXPLAIN,param1.data);
      }
      
      public function exchangeInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_WANTED_ITEM,this.exchangeInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_WANTED_ITEM,new SocketCallback(NetConst.RE_EXCHANGE_WANTED_ITEM));
      }
      
      private function exchangeInfoHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:String = null;
         var _loc4_:* = undefined;
         var _loc5_:int = 0;
         var _loc6_:Item = null;
         var _loc7_:int = 0;
         var _loc8_:String = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_WANTED_ITEM,this.exchangeInfoHandler);
         if(param1.data)
         {
            _loc2_ = param1.data.retbaginfo.bag;
            _loc3_ = "";
            for(_loc4_ in _loc2_)
            {
               _loc5_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc2_[_loc4_].item_template_id));
               _loc6_ = ItemFactory.creatItem(_loc2_[_loc4_]);
               _loc7_ = _loc6_.item_num - _loc5_;
               _loc8_ = _loc6_.name;
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc6_);
               _loc3_ += "\n" + _loc8_ + "*" + _loc7_;
            }
            sendNotification(NoticeConst.SC_EXCHANGE_WANTED,param1.data);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("wantedModule.19") + _loc3_,
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function getAchivPoints() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS,this.getAchvtPointsHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ACHIEVEMENT_GETACHIEVEMENTPOINTS,new SocketCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS));
      }
      
      private function getAchvtPointsHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ACHIEVEMENT_GETACHIEVEMENTPOINTS,this.getAchvtPointsHandler);
         if(param1.data != "err")
         {
            sendNotification(NoticeConst.SC_WANTED_ACHIVMENT,param1.data);
         }
      }
   }
}

