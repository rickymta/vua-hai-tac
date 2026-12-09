package blacksmith.proxy
{
   import blacksmith.mc.EquipPotentialityUI;
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.user.VIPManager;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class BlackSmithNetProxy extends Proxy
   {
      
      public static const NAME:String = "blacksmith.proxy.BlackSmithNetProxy";
      
      public var potentiality_free_time:int;
      
      public function BlackSmithNetProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function potentialityShift(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_POTENTIALITYTRANSFER,this.transferHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_POTENTIALITYTRANSFER,new SocketCallback(NetConst.RE_FORGE_POTENTIALITYTRANSFER,[param3]),param1,param2,param3);
      }
      
      private function transferHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:String = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         if(param1.data.transfer_success)
         {
            for(_loc2_ in param1.data.items)
            {
               ItemManager.getInstance().getItemInstanceByID(int(_loc2_)).data = param1.data.items[_loc2_];
            }
            for(_loc3_ in param1.data.bag_info)
            {
               MainData.getInstance().bagData.setGridItem(int(_loc3_),ItemFactory.creatItem(param1.data.bag_info[_loc3_]));
            }
            _loc4_ = int(param1.callbackParames[0]);
            if(_loc4_ == EquipPotentialityUI.SHIFT_FREE)
            {
               ++this.potentiality_free_time;
            }
            else if(_loc4_ == EquipPotentialityUI.SHIFT_GOLD)
            {
               _loc5_ = int(MainData.getInstance().userData.vip);
               _loc6_ = VIPManager.instance.getVIPDataByVIP(_loc5_).getPotentialyTransferInfo();
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc6_[1];
            }
            sendNotification(NoticeConst.SC_SHIFT_POTENTIALITYTRANSFER);
            sendNotification(NoticeConst.SC_SHIFT_GETPOTENTIALITYTRANSFER,this.potentiality_free_time);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("blackSmith.38"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function getPotentityTransferInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_FORGE_GETPOTENTIALITYTRANSFER,this.transferInfoHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_FORGE_GETPOTENTIALITYTRANSFER,new SocketCallback(NetConst.RE_FORGE_GETPOTENTIALITYTRANSFER));
      }
      
      private function transferInfoHandler(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this.potentiality_free_time = param1.data.potentiality_free_time;
            sendNotification(NoticeConst.SC_SHIFT_GETPOTENTIALITYTRANSFER,this.potentiality_free_time);
         }
      }
   }
}

