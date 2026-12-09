package redpaper.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class GrapRedProxy extends Proxy
   {
      
      public static const NAME:String = "GrapRedProxy";
      
      public function GrapRedProxy()
      {
         super(NAME);
      }
      
      public function getGrapWinInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REDPAPER_MYINFO,this.reGetGrapWinInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REDPAPER_MYINFO,new SocketCallback(NetConst.RE_REDPAPER_MYINFO,[param1]),param1);
      }
      
      private function reGetGrapWinInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REDPAPER_MYINFO,this.reGetGrapWinInfo);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_GETMY_REDPAPER_INFO,{
               "backData":param1.data,
               "tab":_loc2_
            });
         }
      }
      
      public function getSendPaperAgain(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GRAP_REDPAPER_AGAIN,this.reSendPaperAgain);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GRAP_REDPAPER_AGAIN,new SocketCallback(NetConst.RE_GRAP_REDPAPER_AGAIN),param1);
      }
      
      private function reSendPaperAgain(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GRAP_REDPAPER_AGAIN,this.reSendPaperAgain);
         if(param1.error == "ok")
         {
            if(param1.data == "empty")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.37"),
                  "textFormat":TextFormatLib.green_12px
               });
               this.getGrapWinInfo(2);
            }
            else
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.38"),
                  "textFormat":TextFormatLib.green_12px
               });
            }
         }
      }
   }
}

