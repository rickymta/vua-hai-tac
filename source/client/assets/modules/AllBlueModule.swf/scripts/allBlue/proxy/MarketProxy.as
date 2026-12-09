package allBlue.proxy
{
   import game.mvc.NoticeConst;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MarketProxy extends Proxy
   {
      
      public static const NAME:String = "AllBlueMarketProxy";
      
      public function MarketProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get surplusDealNum() : int
      {
         return data.times;
      }
      
      public function handleNotice(param1:String, param2:Object) : void
      {
         switch(param1)
         {
            case NoticeConst.CS_ALLBLUE_ENTER_MARKET:
            case NoticeConst.CS_ALLBLUE_DEAL:
            case NoticeConst.CS_ALLBLUE_MARKET_REFRESH:
         }
      }
      
      private function enterInfoBack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            setData(param1.data);
            sendNotification(NoticeConst.SC_ALLBLUE_ENTER_MARKET);
         }
      }
      
      private function dealBack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            sendNotification(NoticeConst.SC_ALLBLUE_DEAL);
         }
      }
      
      private function refreshBack(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == "ok")
         {
            sendNotification(NoticeConst.SC_ALLBLUE_MARKET_REFRESH);
         }
      }
   }
}

