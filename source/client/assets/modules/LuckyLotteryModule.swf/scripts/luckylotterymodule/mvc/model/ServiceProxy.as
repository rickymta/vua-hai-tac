package luckylotterymodule.mvc.model
{
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "luckylotterymodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PACHINKO_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PACHINKO_PLAY,this._rePlay);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_PACHINKO_SHOW_HAND,this._reShowHand);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PACHINKO_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PACHINKO_PLAY,this._rePlay);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_PACHINKO_SHOW_HAND,this._reShowHand);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PACHINKO_INIT_DATA,new SocketCallback(NetConst.RE_PACHINKO_INIT_DATA));
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.initDataReady(param1.data);
      }
      
      public function play() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PACHINKO_PLAY,new SocketCallback(NetConst.RE_PACHINKO_PLAY));
      }
      
      private function _rePlay(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         try
         {
            if(this._dataProxy.dataVO.freeRemainingTimes == 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - this._dataProxy.dataVO.singleGold;
            }
            this._addBagData(event.data.bag);
            this._dataProxy.reward(event.data.id);
         }
         catch(e:Error)
         {
         }
      }
      
      public function showHand(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_PACHINKO_SHOW_HAND,new SocketCallback(NetConst.RE_PACHINKO_SHOW_HAND,[param1,param2]),param2);
      }
      
      private function _reShowHand(param1:SocketDataEvent) : void
      {
         var event:SocketDataEvent = param1;
         try
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - event.callbackParames[0];
            this._addBagData(event.data.bag);
            this._dataProxy.reward(event.data.ids,event.data.inner_circle,event.callbackParames[1]);
            if(ModuleManager.instance.chkModuleIsOpen(ModuleName.LUCKY_LOTTERY_REWARDS_MODULE))
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.LUCKY_LOTTERY_REWARDS_MODULE,ModuleParams.act_Close));
            }
            else
            {
               sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.LUCKY_LOTTERY_REWARDS_MODULE,ModuleParams.act_Open,[this._dataProxy.dataVO.rewardContent,this._dataProxy.dataVO.rewardGoods],true,true));
            }
         }
         catch(e:Error)
         {
         }
         this._dataProxy.dataVO.rewardContent = null;
      }
      
      private function _addBagData(param1:Object) : void
      {
         var _loc2_:int = 0;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         if(param1)
         {
            for(_loc3_ in param1)
            {
               _loc2_ = int(param1[_loc3_].grid);
               delete param1[_loc3_].grid;
               _loc4_ = ItemFactory.creatItem(param1[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc2_,_loc4_);
            }
         }
      }
   }
}

