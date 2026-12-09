package rank.proxys
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class RankProxy extends Proxy
   {
      
      public static const NAME:String = "RankProxy";
      
      private var optionList:Array = ["level","arena","prestige","achieve","copy"];
      
      public function RankProxy()
      {
         super(NAME);
      }
      
      public function getRank(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_RANK,this.getRankListResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_RANK,new SocketCallback(NetConst.CS_GET_RANK,[param1]),this.optionList[param1],param2,param3);
      }
      
      private function getRankListResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get rank list errror !");
         }
         this.sendNotification(NoticeConst.SC_SET_RANK,[param1.data,param1.callbackParames[0]]);
      }
      
      public function getUserInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_RANK_USERINFO,this.getRankUserInfoResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_RANK_USERINFO,new SocketCallback(NetConst.CS_GET_RANK_USERINFO),param1);
      }
      
      private function getRankUserInfoResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get RankUserInfo Result errror !");
         }
         this.sendNotification(NoticeConst.SC_SET_RANK_USERINFO,param1.data);
      }
      
      public function getMyRank(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_RANK_MYRANK,this.getMyRankResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_RANK_MYRANK,new SocketCallback(NetConst.CS_GET_RANK_MYRANK),this.optionList[param1]);
      }
      
      private function getMyRankResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get my Rank Result errror !");
         }
         this.sendNotification(NoticeConst.SC_SET_RANK_MYRANK,param1.data);
      }
   }
}

