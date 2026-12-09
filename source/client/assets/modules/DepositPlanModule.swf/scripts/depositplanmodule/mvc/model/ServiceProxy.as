package depositplanmodule.mvc.model
{
   import depositplanmodule.mvc.view.utils.GL;
   import game.data.MainData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.RetState;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "depositplanmodule.mvc.model.ServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO,this._reHadFunds);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEPOSIT_PLAN_BUY,this._reBuy);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DEPOSIT_PLAN_RECEIVE,this._reReturnGold);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO,this._reHadFunds);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEPOSIT_PLAN_BUY,this._reBuy);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DEPOSIT_PLAN_RECEIVE,this._reReturnGold);
      }
      
      public function hadFunds() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEPOSIT_PLAN_GET_INFO,new SocketCallback(NetConst.RE_DEPOSIT_PLAN_GET_INFO));
      }
      
      private function _reHadFunds(param1:SocketDataEvent) : void
      {
         this._dataProxy.dataVO.hadFunds = null;
         if(param1.data)
         {
            this._dataProxy.hadFunds(param1.data);
            if(!this._dataProxy.dataVO.inEventTime)
            {
               sendNotification(NoticeConst.DEPOSIT_PLAN_RETURN_ENTER_BTN,true);
            }
         }
         else
         {
            this._dataProxy.dataVO.purchased = 0;
            this._dataProxy.dataVO.purchasedTip = StringUtil.substitute(GL.HAD_FUND,"<font color=\'#FFFFFF\'>" + this._dataProxy.dataVO.purchased + "/" + this._dataProxy.dataVO.max + "</font>");
            sendNotification(NoticeConst.DEPOSIT_PLAN_HAD_FUNDS);
            sendNotification(NoticeConst.DEPOSIT_PLAN_RETURN_ENTER_BTN,false);
         }
      }
      
      public function buy(param1:int, param2:int, param3:Number) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEPOSIT_PLAN_BUY,new SocketCallback(NetConst.RE_DEPOSIT_PLAN_BUY,[param3]),param1,param2);
      }
      
      private function _reBuy(param1:SocketDataEvent) : void
      {
         if(param1.error == RetState.OK)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
            this.hadFunds();
         }
      }
      
      public function returnGold(param1:String, param2:Number) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DEPOSIT_PLAN_RECEIVE,new SocketCallback(NetConst.RE_DEPOSIT_PLAN_RECEIVE,[param2]),param1);
      }
      
      private function _reReturnGold(param1:SocketDataEvent) : void
      {
         if(param1.error == RetState.OK)
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num + param1.callbackParames[0];
            this.hadFunds();
         }
      }
   }
}

