package captain.mvc.proxy
{
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class VassalProxy extends Proxy
   {
      
      public static const NAME:String = "captain.mvc.proxy.VassalProxy";
      
      public function VassalProxy(param1:String = null, param2:Object = null)
      {
         super(param1,param2);
      }
      
      public function trainVassal(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_VASSAL_TRAIN,this.trainVassal_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_VASSAL_TRAIN,new SocketCallback(NetConst.RE_VASSAL_TRAIN,[param1,param2]),param1,param2);
      }
      
      private function trainVassal_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:VassalDataProxy = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_VASSAL_TRAIN,this.trainVassal_Handler);
         if(param1.data.ret == "ok")
         {
            _loc2_ = facade.retrieveProxy(VassalDataProxy.NAME) as VassalDataProxy;
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = int(param1.callbackParames[0]);
            _loc2_.addTrainNumByID(_loc3_);
            _loc2_.addMasterBellyNum(param1.data.master_belly);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":_loc2_.getTrainVassalInfo(_loc3_,_loc4_,param1.data.master_belly,param1.data.vassal_belly),
               "textFormat":TextFormatLib.format_0x00FF00_12px
            });
         }
      }
      
      public function releaseVassal(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_VASSAL_RELIEVE,this.relieve_Handler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_VASSAL_RELIEVE,new SocketCallback(NetConst.RE_VASSAL_RELIEVE,[param1]),param1);
      }
      
      private function relieve_Handler(param1:SocketDataEvent) : void
      {
         var _loc2_:VassalDataProxy = null;
         var _loc3_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_VASSAL_RELIEVE,this.relieve_Handler);
         if(param1.data == "ok")
         {
            _loc2_ = facade.retrieveProxy(VassalDataProxy.NAME) as VassalDataProxy;
            _loc3_ = int(param1.callbackParames[0]);
            _loc2_.removeVassal(_loc3_);
            sendNotification(NoticeConst.FRESH_VASSALINFO,[-1,_loc3_]);
         }
      }
      
      public function getVassalData() : void
      {
         BabelTimeSocket.getInstance().regCallback("NetConst.RE_SLAVEGROUPDATA",this.getVassalDataHandler);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SLAVEGROUPDATA,new SocketCallback("NetConst.RE_SLAVEGROUPDATA"));
      }
      
      private function getVassalDataHandler(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback("NetConst.RE_SLAVEGROUPDATA",this.getVassalDataHandler);
         var _loc2_:VassalDataProxy = facade.retrieveProxy(VassalDataProxy.NAME) as VassalDataProxy;
         _loc2_.setData(param1.data);
         sendNotification(NoticeConst.SC_GETVASSALSDATA);
      }
   }
}

