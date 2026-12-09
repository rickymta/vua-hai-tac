package digtreasuremodule.mvc.model
{
   import game.data.MainData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DIGACTIVE_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_DIGACTIVE_DIG,this._reDig);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DIGACTIVE_INIT_DATA,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_DIGACTIVE_DIG,this._reDig);
      }
      
      public function getInitData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DIGACTIVE_INIT_DATA,new SocketCallback(NetConst.RE_DIGACTIVE_INIT_DATA));
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.dataInitReady(param1.data);
      }
      
      public function dig() : void
      {
         var _loc1_:int = 1;
         if(this._dataProxy.dataVO.digGoldSpend)
         {
            _loc1_ = 2;
         }
         var _loc2_:int = this._dataProxy.dataVO.batch;
         if(_loc2_ == 0)
         {
            _loc2_ = 1;
         }
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_DIGACTIVE_DIG,new SocketCallback(NetConst.RE_DIGACTIVE_DIG),_loc1_,_loc2_);
      }
      
      private function _reDig(param1:SocketDataEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:* = undefined;
         var _loc4_:Item = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:IBasicInterface = null;
         var _loc9_:Vector.<Vector.<String>> = null;
         var _loc10_:String = null;
         var _loc11_:int = 0;
         if(this._dataProxy.dataVO.batch)
         {
            if(this._dataProxy.dataVO.batch < this._dataProxy.dataVO.remainderNoGoldDraw)
            {
               this._dataProxy.dataVO.remainderNoGoldDraw -= this._dataProxy.dataVO.batch;
            }
            else
            {
               if(this._dataProxy.dataVO.remainderGoldDraw > 0)
               {
                  this._dataProxy.dataVO.remainderGoldDraw -= this._dataProxy.dataVO.batch - this._dataProxy.dataVO.remainderNoGoldDraw;
               }
               this._dataProxy.dataVO.remainderNoGoldDraw = 0;
            }
            this._dataProxy.dataVO.batch = 0;
         }
         else if(this._dataProxy.dataVO.remainderNoGoldDraw > 0)
         {
            --this._dataProxy.dataVO.remainderNoGoldDraw;
         }
         else if(this._dataProxy.dataVO.remainderGoldDraw > 0)
         {
            --this._dataProxy.dataVO.remainderGoldDraw;
         }
         if(param1.data.grid)
         {
            _loc2_ = param1.data.grid;
            for(_loc3_ in _loc2_)
            {
               _loc4_ = ItemFactory.creatItem(_loc2_[_loc3_]);
               MainData.getInstance().bagData.setGridItem(_loc3_,_loc4_);
            }
         }
         MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.needGold;
         if(param1.data.drop)
         {
            _loc7_ = param1.data.drop;
            if(_loc9_ == null)
            {
               _loc9_ = new Vector.<Vector.<String>>();
            }
            for(_loc3_ in _loc7_)
            {
               _loc8_ = ItemManager.getInstance().getItemTemplate(_loc3_);
               _loc11_ = int(_loc7_[_loc3_]);
               _loc10_ = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc8_.quality)) + "\'>" + _loc8_.name + "</font>" + "*" + _loc11_;
               _loc9_[_loc9_.length] = Vector.<String>([_loc3_,_loc11_,_loc10_]);
            }
         }
         sendNotification(NoticeConst.DIG_TREASURE_OK,_loc9_);
      }
   }
}

