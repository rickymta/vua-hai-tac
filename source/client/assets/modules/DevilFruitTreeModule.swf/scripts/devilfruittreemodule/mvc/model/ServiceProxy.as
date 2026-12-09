package devilfruittreemodule.mvc.model
{
   import game.data.ModuleData;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "devilfruittreemodule.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_INFO,this._reInitData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_RANK_INFO,this._reRank);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_USERS,this._reRecentlyContribute);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_ITEM,this._reContributeByItem);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_MONEY,this._reContributeByMoney);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_WORLD_TREE_CLEAR_CD,this._reKillRefreshCD);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_INFO,this._reInitData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_RANK_INFO,this._reRank);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_USERS,this._reRecentlyContribute);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_ITEM,this._reContributeByItem);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_MONEY,this._reContributeByMoney);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_WORLD_TREE_CLEAR_CD,this._reKillRefreshCD);
      }
      
      public function initData() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_INFO,new SocketCallback(NetConst.RE_WORLD_TREE_INFO));
         this.recentlyContribute();
      }
      
      private function _reInitData(param1:SocketDataEvent) : void
      {
         this._dataProxy.initData(param1.data);
         this.rank();
      }
      
      public function rank() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_RANK_INFO,new SocketCallback(NetConst.RE_WORLD_TREE_RANK_INFO));
      }
      
      private function _reRank(param1:SocketDataEvent) : void
      {
         var _loc4_:Number = NaN;
         if(ModuleData.treeTotalGrow > Number(param1.data.tree_exp))
         {
            this._dataProxy.updateTreeTotalGrow(ModuleData.treeTotalGrow);
         }
         else
         {
            this._dataProxy.updateTreeTotalGrow(Number(param1.data.tree_exp));
         }
         if(ModuleData.nowEventMyTotalDonation > int(param1.data.user.rank.num))
         {
            this._dataProxy.setNowEventMyTotalDonation(ModuleData.nowEventMyTotalDonation);
         }
         else
         {
            this._dataProxy.setNowEventMyTotalDonation(int(param1.data.user.rank.num));
         }
         var _loc2_:String = "-";
         if(int(param1.data.user.rank.rank))
         {
            _loc2_ = param1.data.user.rank.rank;
         }
         this._dataProxy.userRank(_loc2_,String(this._dataProxy.dataVO.nowEventMyTotalDonation),param1.data.user.list);
         if(ModuleData.nowEventMyGuildTotalDonation > int(param1.data.guild.rank.num))
         {
            this._dataProxy.setNowEventMyGuildTotalDonation(ModuleData.nowEventMyGuildTotalDonation);
         }
         else
         {
            this._dataProxy.setNowEventMyGuildTotalDonation(int(param1.data.guild.rank.num));
         }
         var _loc3_:String = "-";
         if(int(param1.data.guild.rank.rank))
         {
            _loc3_ = param1.data.guild.rank.rank;
         }
         this._dataProxy.guildRank(_loc3_,String(this._dataProxy.dataVO.nowEventMyGuildTotalDonation),param1.data.guild.list);
         if(this._dataProxy.dataVO.refreshTop)
         {
            _loc4_ = Number(TimeManager.getInstance().getTime());
            this._dataProxy.dataVO.refreshCD[0] = _loc4_;
            this._dataProxy.dataVO.refreshCD[1] = _loc4_ + this._dataProxy.dataVO.refreshCDDuration;
            this._dataProxy.dataVO.refreshTop = false;
         }
         this._dataProxy.refreshCDUpdate(Number(param1.data.cd) * 1000);
      }
      
      public function recentlyContribute() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_CONTRIBUTE_USERS,new SocketCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_USERS));
      }
      
      private function _reRecentlyContribute(param1:SocketDataEvent) : void
      {
         if(param1.data is Array)
         {
            this._dataProxy.recentlyContribute(param1.data as Array);
         }
      }
      
      public function contributeByItem(param1:int, param2:Array, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_CONTRIBUTE_ITEM,new SocketCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_ITEM,[param1,param3]),param2);
      }
      
      private function _reContributeByItem(param1:SocketDataEvent) : void
      {
         var _loc2_:Array = null;
         if(!(param1.data is String))
         {
            _loc2_ = param1.callbackParames as Array;
            _loc2_[_loc2_.length] = param1.data;
            this._dataProxy.contribute(_loc2_);
            sendNotification(NoticeConst.DEVIL_FRUIT_TREE_CONTRIBUTE_BY_ITEM);
         }
      }
      
      public function contributeByMoney(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_CONTRIBUTE_MONEY,new SocketCallback(NetConst.RE_WORLD_TREE_CONTRIBUTE_MONEY,[param1,param3,param2]),param1,param2);
      }
      
      private function _reContributeByMoney(param1:SocketDataEvent) : void
      {
         if(param1.data == "ok")
         {
            this._dataProxy.contribute(param1.callbackParames as Array);
         }
      }
      
      public function killRefreshCD() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_WORLD_TREE_CLEAR_CD,new SocketCallback(NetConst.RE_WORLD_TREE_CLEAR_CD));
      }
      
      private function _reKillRefreshCD(param1:SocketDataEvent) : void
      {
         if(param1.data is int)
         {
            this._dataProxy.killRefreshCD(int(param1.data));
         }
      }
   }
}

