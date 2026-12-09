package bank.proxy
{
   import game.data.MainData;
   import game.data.ModuleData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class BankProxy extends Proxy
   {
      
      public static const NAME:String = "bank.proxy.BankProxy";
      
      public function BankProxy()
      {
         super(NAME);
      }
      
      public function inGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_BANKIN,this.getInGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_BANKIN,new SocketCallback(NetConst.RE_WORLD_BOAT_BANKIN,[param1]),param1);
      }
      
      private function getInGoldHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_BANKIN,this.getInGoldHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data != null)
         {
            if(param1.data.success)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
               sendNotification(NoticeConst.SC_WORLD_BANK_IN);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.17"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px,
                  "runTime":2
               });
               ModuleData.crossServerShipFightGold += _loc2_;
               sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
            }
         }
      }
      
      public function outGold(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_BOAT_BANKOUT,this.getOutGoldHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_BOAT_BANKOUT,new SocketCallback(NetConst.RE_WORLD_BOAT_BANKOUT,[param1]),param1);
      }
      
      private function getOutGoldHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_BOAT_BANKOUT,this.getOutGoldHandler);
         var _loc2_:int = int((param1.callbackParames as Array)[0]);
         if(param1.data != null)
         {
            if(param1.data.success)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc2_;
               sendNotification(NoticeConst.SC_WORLD_BANK_IN);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("worldBoatStr.16"),
                  "textFormat":TextFormatLib.format_0x00FF00_12px,
                  "runTime":2
               });
               sendNotification(NoticeConst.WORLD_BOAT_GOLD_CHANGE);
               ModuleData.crossServerShipFightGold -= _loc2_;
            }
         }
      }
   }
}

