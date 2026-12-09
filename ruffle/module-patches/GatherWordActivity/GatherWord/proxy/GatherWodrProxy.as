package GatherWord.proxy
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class GatherWodrProxy extends Proxy
   {
      
      public static const NAME:String = "GatherWodrProxy";
      
      public function GatherWodrProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function convert(param1:Object) : void
      {
         var _loc2_:Array = String(param1).split("_");
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GATHERWEALEXCHANGE,this.convertHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GATHERWEALEXCHANGE,new SocketCallback(NetConst.RE_GATHERWEALEXCHANGE),_loc2_[0],_loc2_[1]);
      }
      
      private function convertHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GATHERWEALEXCHANGE,this.convertHandler);
         // VHT: bản gốc viết "error = \"ok\"" (gán), luôn báo đổi thành công
         if(param1.data != null && param1.data.ret == "ok")
         {
            for(_loc2_ in param1.data.baginfo)
            {
               MainData.getInstance().bagData.setGridItem(_loc2_,ItemFactory.creatItem(param1.data.baginfo[_loc2_]));
            }
            sendNotification(NoticeConst.SC_GATHERWORDACTIVITY);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("GatherWordTxt.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("GatherWordTxt.7"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

