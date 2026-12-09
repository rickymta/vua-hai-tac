package discountpromotionsmodule.mvc.model
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.RetState;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "discountpromotionsmodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OUTLET_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OUTLET_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OUTLET_GET_STOCK,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_OUTLET_BUY,this._reBuy);
         BabelTimeSocket.getInstance().regCallback(NetConst.SC_OUTLET_BUY,this._scBuy);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OUTLET_ENTER,this._reEnter);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OUTLET_LEAVE,this._reLeave);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OUTLET_GET_STOCK,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_OUTLET_BUY,this._reBuy);
         BabelTimeSocket.getInstance().removeCallback(NetConst.SC_OUTLET_BUY,this._scBuy);
      }
      
      public function enter() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OUTLET_ENTER,new SocketCallback(NetConst.RE_OUTLET_ENTER));
      }
      
      private function _reEnter(param1:SocketDataEvent) : void
      {
         if(param1.data == RetState.OK)
         {
            this._initData();
         }
      }
      
      public function leave() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OUTLET_LEAVE,new SocketCallback(NetConst.RE_OUTLET_LEAVE));
      }
      
      private function _reLeave(param1:SocketDataEvent) : void
      {
      }
      
      private function _initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OUTLET_GET_STOCK,new SocketCallback(NetConst.RE_OUTLET_GET_STOCK));
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.initDataReady(param1.data);
      }
      
      public function buy(param1:int, param2:int, param3:Number) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_OUTLET_BUY,new SocketCallback(NetConst.RE_OUTLET_BUY,[param1,param2,param3]),param1,param2);
      }
      
      private function _reBuy(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data) && !(param1.data is String))
         {
            this._dataProxy.updateUserData(param1.data,param1.callbackParames[0],param1.callbackParames[1],param1.callbackParames[2]);
         }
      }
      
      private function _scBuy(param1:SocketDataEvent) : void
      {
         this._dataProxy.updateGoods(param1.data[0],param1.data[1]);
      }
   }
}

