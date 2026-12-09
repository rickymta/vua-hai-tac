package game.modules.prize.proxys
{
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.prize.view.Prize;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class OpenPrizeProxy extends Proxy
   {
      
      public static const NAME:String = "OpenPrizeProxy";
      
      public function OpenPrizeProxy()
      {
         super(NAME);
      }
      
      public function getPrizeStatus() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GET_PRIZESTATUS,this.getPrizeStatusResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GET_PRIZESTATUS,new SocketCallback(NetConst.CS_GET_PRIZESTATUS));
      }
      
      private function getPrizeStatusResult(param1:SocketDataEvent) : void
      {
         if(param1.error != "ok")
         {
            throw new Error("get Prize Status error !");
         }
         if(param1.data == "err")
         {
            return;
         }
         AppFacade.instance.sendNotification(NoticeConst.SET_PRIZE_STATUS,param1.data);
      }
      
      public function fetchPrize(param1:Prize) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_FETCHPRIZE,this.fetchPrizeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FETCHPRIZE,new SocketCallback(NetConst.CS_FETCHPRIZE,[param1]),param1.id);
      }
      
      private function fetchPrizeResult(param1:SocketDataEvent) : void
      {
         var _loc2_:Vector.<GridItem> = null;
         var _loc3_:Object = null;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc6_:* = undefined;
         if(param1.error != "ok")
         {
            throw new Error("fetch Prize Result error !");
         }
         if(param1.data == "err")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("openprize.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "runTime":2
            });
            return;
         }
         if(MainData.getInstance().bagData.available)
         {
            for(_loc6_ in param1.data)
            {
               _loc2_ = new Vector.<GridItem>();
               _loc3_ = param1.data[_loc6_];
               _loc4_ = ItemFactory.creatItem(_loc3_);
               _loc2_.push(new GridItem(int(_loc6_),_loc4_));
               if(Boolean(_loc2_.length) && MainData.getInstance().bagData.available)
               {
                  MainData.getInstance().bagData.setGridItems(_loc2_);
               }
            }
         }
         var _loc5_:Prize = param1.callbackParames[0] as Prize;
         MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + _loc5_.belly;
         MainData.getInstance().userData.cur_execution = MainData.getInstance().userData.cur_execution + _loc5_.execution;
         MainData.getInstance().userData.experience_num = MainData.getInstance().userData.experience_num + _loc5_.experience;
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc5_.gold;
         MainData.getInstance().userData.prestige_num = MainData.getInstance().userData.prestige_num + _loc5_.prestige;
         sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":Globalization.getString("openprize.2"),
            "textFormat":TextFormatLib.format_0x00FF00_14px,
            "runTime":2
         });
         this.getPrizeStatus();
      }
   }
}

