package redpaper.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class RedPaperProxy extends Proxy
   {
      
      public static const NAME:String = "RedPaperProxy";
      
      public function RedPaperProxy()
      {
         super(NAME);
      }
      
      public function getSendPaperInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REDPAPER_MYINFO,this.reSendPaperInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REDPAPER_MYINFO,new SocketCallback(NetConst.RE_REDPAPER_MYINFO),2);
      }
      
      private function reSendPaperInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REDPAPER_MYINFO,this.reSendPaperInfo);
         if(param1.error != "ok")
         {
            throw new Error("get RedPaper errror !");
         }
         sendNotification(NoticeConst.SC_REDPAPER_SENDWIN_INFO,param1.data);
      }
      
      public function sendRedPaper(param1:Object) : void
      {
         var _loc2_:int = int(param1.type);
         var _loc3_:int = int(param1.location);
         var _loc4_:int = int(param1.paperNum);
         var _loc5_:int = int(param1.goldNum);
         var _loc6_:Array = param1.sendList;
         var _loc7_:String = param1.blessTxt;
         var _loc8_:int = 0;
         if(_loc2_ == 1)
         {
            _loc8_ = _loc5_ * _loc4_;
         }
         else
         {
            _loc8_ = _loc5_;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SEND_REDPAPER,this.getSendRedPaper);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SEND_REDPAPER,new SocketCallback(NetConst.RE_SEND_REDPAPER,[_loc8_]),_loc2_,_loc3_,_loc4_,_loc5_,_loc6_,_loc7_);
      }
      
      private function getSendRedPaper(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SEND_REDPAPER,this.getSendRedPaper);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.error != "ok")
         {
            throw new Error("get my Rank Result errror !");
         }
         if(param1.data == "notSendtime")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("redPaper.17"),
               "textFormat":TextFormatLib.red_12px
            });
            return;
         }
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("redPaper.38"),
            "textFormat":TextFormatLib.green_12px
         });
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
         sendNotification(NoticeConst.SC_SENDRED_PAPAER,_loc2_);
      }
      
      public function getRewardHandler() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_REDPAPER_REWARD,this.reRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_REDPAPER_REWARD,new SocketCallback(NetConst.RE_GET_REDPAPER_REWARD));
      }
      
      private function reRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:* = undefined;
         var _loc7_:String = null;
         var _loc8_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_REDPAPER_REWARD,this.reRewardHandler);
         if(param1.error == "ok")
         {
            _loc2_ = param1.data.bagInfo;
            for(_loc6_ in _loc2_)
            {
               if(_loc2_[_loc6_].item_template_id)
               {
                  _loc3_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc2_[_loc6_].item_template_id));
                  _loc8_ = ItemFactory.creatItem(_loc2_[_loc6_]);
                  MainData.getInstance().bagData.setGridItem(_loc6_,_loc8_);
                  _loc4_ = int(MainData.getInstance().bagData.getNumItemByItemTemplate(_loc2_[_loc6_].item_template_id));
                  _loc5_ = int(_loc4_ - _loc3_);
               }
               _loc7_ = StringUtil.substitute(Globalization.getString("spirit.67"),_loc8_.name,_loc5_);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":_loc7_,
                  "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
               });
            }
            this.sendNotification(NoticeConst.SC_REDPAPER_GOLDREWARD,param1.data.userInfo);
         }
      }
      
      public function getMyGrapWinInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REDPAPER_MYINFO,this.reMyGrapWinInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REDPAPER_MYINFO,new SocketCallback(NetConst.RE_REDPAPER_MYINFO,[param1]),param1);
      }
      
      private function reMyGrapWinInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REDPAPER_MYINFO,this.reMyGrapWinInfo);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_GETMY_REDPAPER_INFO,{
               "backData":param1.data,
               "tab":_loc2_
            });
         }
      }
   }
}

