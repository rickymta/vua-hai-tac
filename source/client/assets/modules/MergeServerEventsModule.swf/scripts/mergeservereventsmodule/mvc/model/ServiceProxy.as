package mergeservereventsmodule.mvc.model
{
   import game.Environment;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mergeservereventsmodule.mvc.model.utils.RetState;
   import mergeservereventsmodule.mvc.utils.VectorUtilities;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "mergeservereventsmodule.mvc.model.ServiceProxy";
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MERGESERVER_GET_REWARD_LAST,this._rewardLastReady);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_MERGESERVER_GET_REWARD,this._rewardReady);
      }
      
      public function removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MERGESERVER_GET_REWARD_LAST,this._rewardLastReady);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MERGESERVER_GET_REWARD,this._rewardReady);
      }
      
      public function getStartTime() : void
      {
         var _loc1_:String = null;
         var _loc2_:Array = null;
         if(Environment.loadingParams.mergeServerTime)
         {
            _loc1_ = Environment.loadingParams.mergeServerTime;
            _loc2_ = _loc1_.split(TextStyle.CHAR_HYPHEN);
            --_loc2_[1];
            this._dataProxy.setDataStartTime(_loc2_);
         }
      }
      
      public function getConfig(param1:XMLList) : void
      {
         var _loc4_:Vector.<String> = null;
         var _loc5_:XML = null;
         var _loc2_:int = param1.length();
         var _loc3_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc2_,true);
         var _loc6_:int = 0;
         while(_loc6_ < _loc2_)
         {
            _loc5_ = param1[_loc6_];
            _loc4_ = VectorUtilities.getFixedString([String(_loc5_.@name),String(_loc5_.@info1),String(_loc5_.@info2),String(_loc5_.@time),String(_loc5_.@rewardInfo)]);
            _loc3_[_loc6_] = _loc4_;
            _loc6_++;
         }
         this._dataProxy.setDataConfig(_loc3_);
      }
      
      public function getEndDate() : void
      {
         var _loc4_:Date = null;
         var _loc5_:Array = null;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc1_:Array = this._dataProxy.getDataStartTime();
         var _loc2_:Vector.<Vector.<String>> = this._dataProxy.getDataConfig();
         var _loc3_:Date = new Date(Number(_loc1_[0]),Number(_loc1_[1]),Number(_loc1_[2]),Number(_loc1_[3]),Number(_loc1_[4]),Number(_loc1_[5]));
         if(Boolean(_loc1_) && Boolean(_loc2_))
         {
            _loc5_ = [];
            _loc6_ = int(_loc2_.length);
            _loc7_ = 0;
            while(_loc7_ < _loc6_)
            {
               _loc4_ = new Date();
               _loc4_.setTime(_loc3_.getTime() + int(_loc2_[_loc7_][3]) * 86400000);
               _loc5_[_loc5_.length] = _loc4_;
               _loc7_++;
            }
            this._dataProxy.setDataEndDate(_loc5_);
         }
      }
      
      public function getRewardLast() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MERGESERVER_GET_REWARD_LAST,new SocketCallback(NetConst.RE_MERGESERVER_GET_REWARD_LAST));
      }
      
      private function _rewardLastReady(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == RetState.OK)
         {
            this._dataProxy.setDataRewardLast([param1.data.res.reward,param1.data.res.can]);
         }
      }
      
      public function getReward() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MERGESERVER_GET_REWARD,new SocketCallback(NetConst.RE_MERGESERVER_GET_REWARD));
      }
      
      private function _rewardReady(param1:SocketDataEvent) : void
      {
         if(param1.data.ret == RetState.OK)
         {
            this._dataProxy.setDataReward(param1.data);
         }
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
   }
}

