package chat.mvc.proxy
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.modules.activity.view.win.redPaperOtherInfo.RedPaperGrapInfo;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ItemInfoProxy extends Proxy
   {
      
      public static const NAME:String = "chat.mvc.proxy.ItemInfoProxy";
      
      public function ItemInfoProxy()
      {
         super(NAME);
      }
      
      public function getItemInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ITEMINFO_ITEMINFO,this.getItemInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ITEMINFO_ITEMINFO,new SocketCallback(NetConst.RE_ITEMINFO_ITEMINFO),param1);
      }
      
      private function getItemInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ITEMINFO_ITEMINFO,this.getItemInfoHandler);
         if(param1.data)
         {
            sendNotification(NoticeConst.SC_ITEMINFO,ItemFactory.creatItem(param1.data,false,false));
         }
      }
      
      public function grapRedPaperInfo(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GRAP_REDPAPER,this.getGrapRedPaperInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GRAP_REDPAPER,new SocketCallback(NetConst.RE_GRAP_REDPAPER),param1,param2,param3);
      }
      
      private function getGrapRedPaperInfo(param1:SocketDataEvent) : void
      {
         var _loc2_:RedPaperGrapInfo = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GRAP_REDPAPER,this.getGrapRedPaperInfo);
         if(param1.error == "ok")
         {
            if(param1.data == "notGraptime")
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.32"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            if(PopUpCenter.containsWin(RedPaperGrapInfo.NAME))
            {
               PopUpCenter.removePopUp(RedPaperGrapInfo.NAME);
            }
            _loc2_ = new RedPaperGrapInfo();
            _loc2_.setPaperWin(param1.data);
            PopUpCenter.addPopUp(RedPaperGrapInfo.NAME,_loc2_,true);
            if(param1.data.receive_gold == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.41"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            if(param1.data.isFirst == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("redPaper.42"),
                  "textFormat":TextFormatLib.red_12px
               });
               return;
            }
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.receive_gold);
            sendNotification(NoticeConst.CS_REDPAPER_SENDWIN_INFO);
         }
      }
   }
}

