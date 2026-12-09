package summerholidayonlinemodule.mvc.model
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "summerholidayonlinemodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_HOLIDAYS_REWARD,this._reReward);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_REWARD_ALL_HOLIDAYS_REWARD,this._reRewardAll);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_HOLIDAYS_REWARD,this._reReward);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_REWARD_ALL_HOLIDAYS_REWARD,this._reRewardAll);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_GET_HOLIDAYS_INFO,new SocketCallback(NetConst.RE_REWARD_GET_HOLIDAYS_INFO));
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.initDataReady(param1.data);
      }
      
      public function reward(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_HOLIDAYS_REWARD,new SocketCallback(NetConst.RE_REWARD_HOLIDAYS_REWARD,[param1]),param1);
      }
      
      private function _reReward(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data) && !(param1.data is String))
         {
            this._dataProxy.updateReward(param1.data,param1.callbackParames[0]);
         }
      }
      
      public function rewardAll(param1:Number) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_REWARD_ALL_HOLIDAYS_REWARD,new SocketCallback(NetConst.RE_REWARD_ALL_HOLIDAYS_REWARD,[param1]));
      }
      
      private function _reRewardAll(param1:SocketDataEvent) : void
      {
         if(Boolean(param1.data) && !(param1.data is String))
         {
            this._dataProxy.updateRewardAll(param1.data,param1.callbackParames[0]);
         }
      }
   }
}

