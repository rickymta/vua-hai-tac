package kingPeakRank.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RankNetProxy extends Proxy
   {
      
      public static const NAME:String = "kingPeakRank.mvc.proxy.RankNetProxy";
      
      public function RankNetProxy()
      {
         super(NAME);
      }
      
      public function getEveryDaySendPopularTop(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAKRANK_GET_DAYCONTRIBUTION,this.everyDaySendPopularHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAKRANK_GET_DAYCONTRIBUTION,new SocketCallback(NetConst.RE_KINGPEAKRANK_GET_DAYCONTRIBUTION,[param1]),param1);
      }
      
      private function everyDaySendPopularHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:RankDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAKRANK_GET_DAYCONTRIBUTION,this.everyDaySendPopularHandler);
         if(param1.error == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
            _loc3_.updateDayContributeRank(param1.data);
            sendNotification(NoticeConst.SC_KINGPEAKRANK_GET_DAYCONTRIBUTION,_loc2_);
         }
      }
      
      public function getEveryDayReceivePopularTop() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAKRANK_GET_DAYPOPULARITY,this.everyDayReceivePopularHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAKRANK_GET_DAYPOPULARITY,new SocketCallback(NetConst.RE_KINGPEAKRANK_GET_DAYPOPULARITY));
      }
      
      private function everyDayReceivePopularHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:RankDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAKRANK_GET_DAYPOPULARITY,this.everyDayReceivePopularHandler);
         if(param1.error == "ok")
         {
            _loc2_ = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
            _loc2_.updateDayPopularRank(param1.data);
            sendNotification(NoticeConst.SC_KINGPEAKRANK_GET_DAYPOPULARITY);
         }
      }
      
      public function getTotalReceivePopularTop() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_KINGPEAKRANK_GET_TOTALPOPULARITY,this.totalReceivePopularHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_KINGPEAKRANK_GET_TOTALPOPULARITY,new SocketCallback(NetConst.RE_KINGPEAKRANK_GET_TOTALPOPULARITY));
      }
      
      private function totalReceivePopularHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:RankDataProxy = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_KINGPEAKRANK_GET_TOTALPOPULARITY,this.totalReceivePopularHandler);
         if(param1.error == "ok")
         {
            _loc2_ = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
            _loc2_.updateTotalPopularRank(param1.data);
            sendNotification(NoticeConst.SC_KINGPEAKRANK_GET_TOTALPOPULARITY);
         }
      }
   }
}

