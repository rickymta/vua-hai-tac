package roulettewheelmodule.mvc.model
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "roulettewheelmodule.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._regSocketCallback();
      }
      
      override public function onRemove() : void
      {
         this._removeSocketCallback();
         super.onRemove();
      }
      
      private function _regSocketCallback() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LUCKYPOINTER_INIT_DATA,this._initDataRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LUCKYPOINTER_ROLL,this._luckyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_LUCKYPOINTER_ROLL_LOG,this._luckyLogRE);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LUCKYPOINTER_INIT_DATA,this._initDataRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LUCKYPOINTER_ROLL,this._luckyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_LUCKYPOINTER_ROLL_LOG,this._luckyLogRE);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LUCKYPOINTER_INIT_DATA,new SocketCallback(NetConst.RE_LUCKYPOINTER_INIT_DATA));
      }
      
      private function _initDataRE(param1:SocketDataEvent) : void
      {
         this._dataProxy.initData(param1.data);
      }
      
      public function lucky(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LUCKYPOINTER_ROLL,new SocketCallback(NetConst.RE_LUCKYPOINTER_ROLL,[param1]),param1,this._dataProxy.dataVO.freeTimes,this._dataProxy.dataVO.goodsTimes,this._dataProxy.dataVO.goldTimes);
      }
      
      private function _luckyRE(param1:SocketDataEvent) : void
      {
         this._dataProxy.lucky(param1.callbackParames[0],this._dataProxy.dataVO.lastFreeTimes - this._dataProxy.dataVO.freeTimes,this._dataProxy.dataVO.lastGoldTimes - this._dataProxy.dataVO.goldTimes,param1.data);
      }
      
      public function luckyLog() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_LUCKYPOINTER_ROLL_LOG,new SocketCallback(NetConst.RE_LUCKYPOINTER_ROLL_LOG));
      }
      
      private function _luckyLogRE(param1:SocketDataEvent) : void
      {
         this._dataProxy.luckyLog(param1.data);
      }
   }
}

