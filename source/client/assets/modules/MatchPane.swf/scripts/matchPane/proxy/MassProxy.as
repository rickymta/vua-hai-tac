package matchPane.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class MassProxy extends Proxy
   {
      
      public static const NAME:String = "MassProxy";
      
      public function MassProxy()
      {
         super(NAME);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS,this.myGains);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SERVICEOLYMPIC_MATCHMASS,new SocketCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS));
      }
      
      private function myGains(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SERVICEOLYMPIC_MATCHMASS,this.myGains);
         sendNotification(NoticeConst.SC_MATCHMASS,param1.data);
      }
   }
}

