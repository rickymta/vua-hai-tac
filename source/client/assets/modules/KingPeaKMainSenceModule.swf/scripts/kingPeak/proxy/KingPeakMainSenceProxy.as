package kingPeak.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class KingPeakMainSenceProxy extends Proxy
   {
      
      public static const NAME:String = "KingPeakMainSenceProxy";
      
      public function KingPeakMainSenceProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function getElementSysInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_MATCHBALL_INFO,this.reElementSysInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MATCHBALL_INFO,new SocketCallback(NetConst.RE_GET_MATCHBALL_INFO));
      }
      
      private function reElementSysInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_MATCHBALL_INFO,this.reElementSysInfo);
         sendNotification(NoticeConst.SC_GET_ELEMENTSYSTEM_INFO,param1.data);
      }
   }
}

