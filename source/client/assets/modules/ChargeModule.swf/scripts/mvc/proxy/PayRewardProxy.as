package mvc.proxy
{
   import game.data.MainData;
   import game.items.framework.items.ItemFactory;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class PayRewardProxy extends Proxy
   {
      
      public static const NAME:String = "mvc.proxy.PayRewardProxy";
      
      public function PayRewardProxy()
      {
         super(NAME);
      }
      
      public function isPay() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_ISPAY,this.isPayHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_ISPAY,new SocketCallback(NetConst.RE_REWARD_ISPAY));
      }
      
      private function isPayHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_ISPAY,this.isPayHandler);
         sendNotification(NoticeConst.SC_ISPAY,int(param1.data) == 1);
      }
      
      public function receivePayReward() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GETPAYREWARD,this.getPayRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GETPAYREWARD,new SocketCallback(NetConst.RE_REWARD_GETPAYREWARD));
      }
      
      private function getPayRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GETPAYREWARD,this.getPayRewardHandler);
         if(param1.data.ret == "ok")
         {
            if(MainData.getInstance().bagData.available)
            {
               for(_loc2_ in param1.data.grid)
               {
                  MainData.getInstance().bagData.setGridItem(_loc2_,ItemFactory.creatItem(param1.data.grid[_loc2_]));
               }
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("charge.1"),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
            sendNotification(NoticeConst.SC_RECEIVEPAYREWARD);
         }
         else if(param1.data.ret == "over")
         {
            sendNotification(NoticeConst.SC_RECEIVEPAYREWARD);
         }
      }
      
      public function receiveCharity(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GIFT_RECEIVEVIPPRIZE,this.receiveCharityHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GIFT_RECEIVEVIPPRIZE,new SocketCallback(NetConst.RE_GIFT_RECEIVEVIPPRIZE,[param1]),param1 - 1);
      }
      
      private function receiveCharityHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         var _loc3_:* = undefined;
         var _loc4_:int = 0;
         var _loc5_:XML = null;
         var _loc6_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GIFT_RECEIVEVIPPRIZE,this.receiveCharityHandler);
         if(param1.data != "err")
         {
            _loc2_ = [];
            for(_loc3_ in param1.data.bag)
            {
               _loc2_.push({"tempId":param1.data.bag[_loc3_].item_template_id});
               if(MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItem(_loc3_,ItemFactory.creatItem(param1.data.bag[_loc3_]));
               }
            }
            _loc4_ = int(param1.callbackParames[0]);
            _loc5_ = XmlManager.getXml("charging_reward").children()[0];
            _loc6_ = int(_loc5_.attribute("prize_" + _loc4_));
            MainData.getInstance().charityData.prize_id = int(param1.data.prized_id).toString(2);
            OnLineRewardManager.setRewards(MainData.getInstance().userData,_loc6_,MainData.getInstance().groupData.roleModle.level);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("openprize.2"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_GIFT_RECEIVEVIPPRIZE,[_loc4_,_loc2_]);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("valueBook.4"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
   }
}

