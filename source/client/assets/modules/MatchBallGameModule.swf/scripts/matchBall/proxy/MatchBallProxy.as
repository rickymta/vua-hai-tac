package matchBall.proxy
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class MatchBallProxy extends Proxy
   {
      
      public static const NAME:String = "MatchBallProxy";
      
      public function MatchBallProxy(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      public function exchangeBall(param1:int, param2:int) : void
      {
         var _loc3_:String = "elementshop";
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_MATCHBALL,this.reExchangeBall);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_MATCHBALL,new SocketCallback(NetConst.RE_EXCHANGE_MATCHBALL,[param1,param2]),_loc3_,param1,param2);
      }
      
      private function reExchangeBall(param1:SocketDataEvent) : void
      {
         var _loc8_:* = undefined;
         var _loc9_:String = null;
         var _loc10_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_MATCHBALL,this.reExchangeBall);
         if(param1.data == "noBag")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("preferenceshop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         var _loc4_:Object = param1.data.bagInfo;
         var _loc5_:String = "";
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         for(_loc8_ in _loc4_)
         {
            if(_loc4_[_loc8_].item_template_id)
            {
               _loc10_ = ItemFactory.creatItem(_loc4_[_loc8_]);
               MainData.getInstance().bagData.setGridItem(_loc8_,_loc10_);
            }
         }
         _loc9_ = StringUtil.substitute(Globalization.getString("equipUpgrade.20"),_loc10_.name,_loc3_);
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc9_,
            "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
         });
         sendNotification(NoticeConst.SC_EXCHANGE_BALL,param1.data);
      }
      
      public function getMatchBallInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_MATCHBALL_INFO,this.reMatchBallInfo);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_MATCHBALL_INFO,new SocketCallback(NetConst.RE_GET_MATCHBALL_INFO));
      }
      
      private function reMatchBallInfo(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_MATCHBALL_INFO,this.reMatchBallInfo);
         sendNotification(NoticeConst.SC_GET_MATCH_BALL_INFO,param1.data);
      }
      
      public function moveBall(param1:String, param2:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MATCHBALL_MOVE,this.reMoveBall);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MATCHBALL_MOVE,new SocketCallback(NetConst.RE_MATCHBALL_MOVE),param1,param2);
      }
      
      private function reMoveBall(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MATCHBALL_MOVE,this.reMoveBall);
         if(param1.error == "ok")
         {
            sendNotification(NoticeConst.SC_TO_MOVE_MATCH_BALL,{
               "err":"ok",
               "data":param1.data
            });
         }
      }
      
      public function burnBall(param1:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MATCHBALL_ENDCURGAME,this.reBurnBall);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MATCHBALL_ENDCURGAME,new SocketCallback(NetConst.RE_MATCHBALL_ENDCURGAME,[param1]),param1);
      }
      
      private function reBurnBall(param1:SocketDataEvent) : void
      {
         var _loc3_:int = 0;
         var _loc2_:Boolean = Boolean((param1.callbackParames as Array)[0]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MATCHBALL_ENDCURGAME,this.reBurnBall);
         if(_loc2_)
         {
            _loc3_ = int(XmlManager.getXml("element").children().attribute("batchGoldCost"));
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            sendNotification(NoticeConst.BATCH_ELEMENTBALL_GAME,param1.data);
         }
         else
         {
            sendNotification(NoticeConst.SC_TO_ENDCUR_MATCHGAME,param1.data);
         }
      }
      
      public function refreshBall(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REFRESH_MATCHBALL_GAME,this.reRefreshBall);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REFRESH_MATCHBALL_GAME,new SocketCallback(NetConst.RE_REFRESH_MATCHBALL_GAME,[param1,param2]),param1);
      }
      
      private function reRefreshBall(param1:SocketDataEvent) : void
      {
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         var _loc3_:int = int((param1.callbackParames as Array)[1]);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REFRESH_MATCHBALL_GAME,this.reRefreshBall);
         if(_loc2_ == 2)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc3_;
            sendNotification(NoticeConst.SC_FRESHELEMENT_BALLGAME,param1.data);
         }
         else
         {
            sendNotification(NoticeConst.SC_FRESHELEMENT_BALLGAME,param1.data);
         }
      }
   }
}

