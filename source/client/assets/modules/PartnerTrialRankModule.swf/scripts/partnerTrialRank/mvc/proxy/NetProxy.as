package partnerTrialRank.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class NetProxy extends Proxy
   {
      
      public static const NAME:String = "partnerTrialRank.mvc.proxy.NetProxy";
      
      public function NetProxy()
      {
         super(NAME);
      }
      
      public function getPartnerTrialRankInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PARTNERTRIAL_GET_RANKINFO,this.partnerTrialRankHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PARTNERTRIAL_GET_RANKINFO,new SocketCallback(NetConst.RE_PARTNERTRIAL_GET_RANKINFO,null),null);
      }
      
      private function partnerTrialRankHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:DataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PARTNERTRIAL_GET_RANKINFO,this.partnerTrialRankHandler);
         if(param1.error == "ok")
         {
            _loc2_ = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
            _loc2_.updatePartnerTrialRank(param1.data);
            sendNotification(NoticeConst.SC_PARTNERTRIAL_GET_RANKINFO);
         }
      }
      
      public function getPartnerTrialShopInfo() : void
      {
      }
      
      private function partnerTrialShopHandler(param1:SocketDataEvent) : void
      {
      }
   }
}

