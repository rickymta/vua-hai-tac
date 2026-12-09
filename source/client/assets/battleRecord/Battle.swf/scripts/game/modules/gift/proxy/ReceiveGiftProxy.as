package game.modules.gift.proxy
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
   import util.time.TimeManager;
   
   public class ReceiveGiftProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.gift.proxy.ReceiveGiftProxy";
      
      public function ReceiveGiftProxy()
      {
         super(NAME);
      }
      
      public function getGift(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GETGIFT,this.getGiftHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GETGIFT,new SocketCallback(NetConst.RE_REWARD_GETGIFT,[param1,param2]),param1,param2);
      }
      
      private function getGiftHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:String = null;
         var _loc5_:* = undefined;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GETGIFT,this.getGiftHandler);
         if(param1.data.ret == "ok")
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = param1.callbackParames[1] + 1;
            _loc4_ = Globalization.getString("sign.1");
            param1.data.reward.belly && (MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + int(param1.data.reward.belly));
            _loc4_ = _loc4_ + ("\n" + Globalization.beili + param1.data.reward.belly);
            param1.data.reward.belly && (_loc4_);
            param1.data.reward.experience && (MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + int(param1.data.reward.experience));
            _loc4_ = _loc4_ + ("\n" + Globalization.yueli + param1.data.reward.experience);
            param1.data.reward.experience && (_loc4_);
            param1.data.reward.gold && (MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + int(param1.data.reward.gold));
            _loc4_ = _loc4_ + ("\n<font color=\'#fff600\'>" + Globalization.jinbi + param1.data.reward.gold + "</font>");
            param1.data.reward.gold && (_loc4_);
            param1.data.reward.execution && (MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + int(param1.data.reward.execution));
            _loc4_ = _loc4_ + ("\n" + Globalization.xingdongli + param1.data.reward.execution);
            param1.data.reward.execution && (_loc4_);
            for(_loc5_ in param1.data.reward.grid)
            {
               MainData.getInstance().bagData.setGridItem(_loc5_,ItemFactory.creatItem(param1.data.reward.grid[_loc5_]));
               _loc4_ += "\n" + MainData.getInstance().bagData.userBag.getGridByIndex(_loc5_).name;
            }
            MainData.getInstance().giftData.getGiftByID(_loc2_).step = _loc3_;
            MainData.getInstance().giftData.getGiftByID(_loc2_).accumulate_time = 0;
            MainData.getInstance().giftData.getGiftByID(_loc2_).begin_time = TimeManager.getInstance().getTime();
            sendNotification(NoticeConst.FRESH_GIFT_PANEL,_loc2_);
            sendNotification(NoticeConst.SHOW_PACKAGE);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc4_,
               "textFormat":TextFormatLib.format_0x00FF00_14px,
               "runTime":4
            });
         }
      }
      
      public function receiveVipPrize() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_GIFT_RECEIVEVIPPRIZE,this.receiveVIPPrizeHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GIFT_RECEIVEVIPPRIZE,new SocketCallback(NetConst.RE_GIFT_RECEIVEVIPPRIZE));
      }
      
      private function receiveVIPPrizeHandler(param1:SocketDataEvent) : void
      {
      }
   }
}

