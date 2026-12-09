package WeekCardModule.proxys
{
   import WeekCardModule.utils.GL;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class WeekCardProxy extends Proxy
   {
      
      public static const NAME:String = "WeekCardProxy";
      
      public function WeekCardProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function buyWeekCard() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_BUY_WEEK_CARD,this.buyWeekCardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_BUY_WEEK_CARD,new SocketCallback(NetConst.RE_BUY_WEEK_CARD));
      }
      
      public function getWeekCardInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WEEK_CARD_INFO,this.getWeekCardInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WEEK_CARD_INFO,new SocketCallback(NetConst.RE_GET_WEEK_CARD_INFO));
      }
      
      public function getWeekCardReward() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GET_WEEK_CARD_REWARD,this.getRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_WEEK_CARD_REWARD,new SocketCallback(NetConst.RE_GET_WEEK_CARD_REWARD));
      }
      
      private function buyWeekCardHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_BUY_WEEK_CARD,this.buyWeekCardHandler);
         if(param1.error == "ok" && param1.data != "fail")
         {
            sendNotification(NoticeConst.SC_BUY_WEEK_CARD,param1.data);
         }
      }
      
      private function getWeekCardInfoHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WEEK_CARD_INFO,this.getWeekCardInfoHandler);
         if(param1.error == "ok" && param1.data != "fail")
         {
            sendNotification(NoticeConst.SC_GET_WEEK_CARD_INFO,param1.data);
         }
      }
      
      private function getRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:Object = null;
         var _loc4_:* = undefined;
         var _loc5_:Item = null;
         var _loc6_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GET_WEEK_CARD_REWARD,this.getRewardHandler);
         if(param1.error == "ok" && param1.data != "fail")
         {
            _loc2_ = GL.REWARD_TIPS + "\n";
            _loc3_ = param1.data.baginfo;
            for(_loc4_ in _loc3_)
            {
               _loc5_ = ItemFactory.creatItem(_loc3_[_loc4_]);
               _loc6_ = (facade.retrieveProxy(DataProxy.NAME) as DataProxy).getNumItemByItemTemplate(_loc5_.itemTemplateID);
               _loc2_ += _loc5_.name + "+" + _loc6_ + "\n";
               MainData.getInstance().bagData.setGridItem(_loc4_,_loc5_);
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_,
               "textFormat":TextFormatLib.format_verdana_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GET_WEEK_CARD_REWARD,param1.data);
         }
      }
   }
}

