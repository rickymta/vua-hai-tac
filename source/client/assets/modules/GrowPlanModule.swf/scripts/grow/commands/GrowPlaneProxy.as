package grow.commands
{
   import game.data.MainData;
   import game.manager.XmlManager;
   import game.modules.mainUI.command.ReceiveBattlePrizeProxy;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class GrowPlaneProxy extends Proxy
   {
      
      public static const NAME:String = "grow.commands.GrowPlaneProxy";
      
      public function GrowPlaneProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function recieveReward(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GROWUPPLAN_RECIEVE,this.recieveRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROWUPPLAN_RECIEVE,new SocketCallback(NetConst.CS_GROWUPPLAN_RECIEVE,[param1]),param1);
      }
      
      private function recieveRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:ReceiveBattlePrizeProxy = null;
         var _loc3_:XML = null;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GROWUPPLAN_RECIEVE,this.recieveRewardHandler);
         if(param1.data == "ok")
         {
            _loc2_ = ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME));
            _loc2_.growInfo.prized[int(param1.callbackParames[0])] = true;
            if(!(_loc2_.growInfo.prized is Array))
            {
               _loc2_.growInfo.prized.length += 1;
            }
            _loc3_ = XmlManager.getXml("growReward").children()[0];
            _loc4_ = String(_loc3_.@levelGetDold).split(",");
            _loc5_ = int(_loc4_[int(param1.callbackParames[0])].split("|")[1]);
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + _loc5_;
            if(!_loc2_.canRecieveGrowPlaneReward(_loc4_))
            {
               if(_loc4_.length <= _loc2_.growInfo.prized.length)
               {
                  sendNotification(NoticeConst.SC_GROWPLAN_GETINFO,true);
               }
               else
               {
                  sendNotification(NoticeConst.HIDE_SPECIALBUTTON_EFFECT,"growplan");
               }
            }
            sendNotification(NoticeConst.SC_GROWPLAN_RECIEVE,param1.callbackParames[0]);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("growPlane.8"),_loc5_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      public function activeReward() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.CS_GROWUPPLAN_ACTIVATION,this.activeRewardHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GROWUPPLAN_ACTIVATION,new SocketCallback(NetConst.CS_GROWUPPLAN_ACTIVATION));
      }
      
      private function activeRewardHandler(param1:SocketDataEvent) : void
      {
         var _loc2_:XML = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.CS_GROWUPPLAN_ACTIVATION,this.activeRewardHandler);
         if(param1.data != "err")
         {
            _loc2_ = XmlManager.getXml("growReward").children()[0];
            ReceiveBattlePrizeProxy(facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME)).growInfo = {
               "prized":{"length":0},
               "days":param1.data
            };
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - int(_loc2_.@buyNeedGold);
            sendNotification(NoticeConst.SC_GROWPLAN_ACTIVE);
         }
      }
   }
}

