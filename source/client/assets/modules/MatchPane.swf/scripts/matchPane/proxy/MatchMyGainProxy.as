package matchPane.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MatchMyGainProxy extends Proxy
   {
      
      public static const NAME:String = "MatchMyGainProxy";
      
      public function MatchMyGainProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function accept() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS,this.myGrades);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_MATCHMASS,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS));
      }
      
      private function myGrades(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS,this.myGrades);
         sendNotification(NoticeConst.SC_MATCHMYGAINS,param1.data);
      }
   }
}

