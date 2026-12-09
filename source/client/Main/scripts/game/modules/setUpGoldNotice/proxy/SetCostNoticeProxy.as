package game.modules.setUpGoldNotice.proxy
{
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class SetCostNoticeProxy extends Proxy
   {
      
      public static const NAME:String = "proxy.SetCostNoticeProxy";
      
      public function SetCostNoticeProxy()
      {
         super(NAME);
      }
      
      public function setNoticeNodes(param1:Array) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SET_GOLDNOTICE,this.setNoticeNodeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SET_GOLDNOTICE,new SocketCallback(NetConst.RE_SET_GOLDNOTICE,param1),param1);
      }
      
      private function setNoticeNodeHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SET_GOLDNOTICE,this.setNoticeNodeHandler);
         if(param1.data == "ok")
         {
            MainData.getInstance().closeGoldNoticeData.updateNoticeData(param1.callbackParames as Array);
         }
         sendNotification(NoticeConst.SC_SET_COSTNOTICE);
      }
   }
}

