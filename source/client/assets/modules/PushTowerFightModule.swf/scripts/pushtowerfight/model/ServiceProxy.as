package pushtowerfight.model
{
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "pushtowerfight.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public var isFlase:Boolean = true;
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_RANK,this._reRank);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_REFRESH_HEROS,this._reRefreshHeros);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_CHALLENGE,this._reChallenge);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_GUIDE,this._reGuide);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PUSHMAP_BUY_FAIL_COUNT,this._reBuyFailCount);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_RANK,this._reRank);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_REFRESH_HEROS,this._reRefreshHeros);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_CHALLENGE,this._reChallenge);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_GUIDE,this._reGuide);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PUSHMAP_BUY_FAIL_COUNT,this._reBuyFailCount);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_INIT_DATA,new SocketCallback(NetConst.RE_PUSHMAP_INIT_DATA));
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.initData(param1.data);
         this.rank(2,1,true);
      }
      
      public function rank(param1:int, param2:int, param3:Boolean = false) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_RANK,new SocketCallback(NetConst.RE_PUSHMAP_RANK,[param1,param2,param3]),param1,param2);
      }
      
      private function _reRank(param1:SocketDataEvent) : void
      {
         this._dataProxy.top(param1.callbackParames[0],param1.callbackParames[1],param1.data,param1.callbackParames[2]);
         if(param1.callbackParames[2])
         {
            this.rank(1,1);
         }
      }
      
      public function refreshHeros(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_REFRESH_HEROS,new SocketCallback(NetConst.RE_PUSHMAP_REFRESH_HEROS,[param1]),param1);
      }
      
      private function _reRefreshHeros(param1:SocketDataEvent) : void
      {
         this._dataProxy.refreshTimes(param1.callbackParames[0],param1.data.cost_gold);
         this._dataProxy.refreshHeros(param1.data.heros);
      }
      
      public function guide() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_GUIDE,new SocketCallback(NetConst.RE_PUSHMAP_GUIDE),this._dataProxy.dataVO.bigIDPlaying,this._dataProxy.dataVO.armyIDPlaying);
      }
      
      private function _reGuide(param1:SocketDataEvent) : void
      {
         this._dataProxy.guide(param1.data.campinfo,param1.data.topuser);
      }
      
      public function challenge() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_CHALLENGE,new SocketCallback(NetConst.RE_PUSHMAP_CHALLENGE),this._dataProxy.dataVO.bigIDPlaying,this._dataProxy.dataVO.armyIDPlaying,this._dataProxy.dataVO.saveFormation);
      }
      
      private function _reChallenge(param1:SocketDataEvent) : void
      {
         this._dataProxy.challenge(param1.data.issuccess,param1.data.heors,param1.data.bag,param1.data.brid,param1.data.battle);
      }
      
      public function buyFailCount(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PUSHMAP_BUY_FAIL_COUNT,new SocketCallback(NetConst.RE_PUSHMAP_BUY_FAIL_COUNT,[param1]),param1);
      }
      
      private function _reBuyFailCount(param1:SocketDataEvent) : void
      {
         if(param1.error == "ok")
         {
            this._dataProxy.buyFailCount(param1.data.costgold);
         }
      }
   }
}

