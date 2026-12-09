package consumptiontotalmodule.mvc.model
{
   import consumptiontotalmodule.mvc.model.utils.RetState;
   import consumptiontotalmodule.mvc.utils.VectorUtilities;
   import consumptiontotalmodule.mvc.view.utils.GL;
   import consumptiontotalmodule.mvc.view.utils.TextStyle;
   import game.manager.XmlManager;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "ConsumptionTotalServiceProxy";
      
      private var _dataProxy:DataProxy;
      
      public function ServiceProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPEND_GET_INFO,this._readyInfoData);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SPEND_GET_REWARD,this._readyRewardData);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      public function removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPEND_GET_INFO,this._readyInfoData);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SPEND_GET_REWARD,this._readyRewardData);
      }
      
      public function getConsumptionTotalXML() : void
      {
         var _loc4_:Array = null;
         var _loc5_:Date = null;
         var _loc6_:Number = NaN;
         var _loc7_:Array = null;
         var _loc8_:Date = null;
         var _loc9_:Number = NaN;
         var _loc10_:XML = null;
         var _loc11_:int = 0;
         var _loc12_:String = null;
         var _loc16_:Vector.<String> = null;
         var _loc17_:int = 0;
         var _loc1_:Array = [];
         var _loc2_:XMLList = XmlManager.xiaofei_leiji_xml.xiaofei_leiji;
         var _loc3_:int = _loc2_.length();
         var _loc13_:Number = Number(TimeManager.getInstance().getTime());
         _loc11_ = 0;
         while(_loc11_ < _loc3_)
         {
            _loc10_ = _loc2_[_loc11_];
            _loc4_ = String(_loc10_.@beginTime).split(TextStyle.CHAR_HYPHEN);
            --_loc4_[1];
            _loc5_ = new Date(Number(_loc4_[0]),Number(_loc4_[1]),Number(_loc4_[2]),Number(_loc4_[3]),Number(_loc4_[4]),Number(_loc4_[5]));
            _loc6_ = _loc5_.getTime();
            _loc7_ = String(_loc10_.@endTime).split(TextStyle.CHAR_HYPHEN);
            --_loc7_[1];
            _loc8_ = new Date(Number(_loc7_[0]),Number(_loc7_[1]),Number(_loc7_[2]),Number(_loc7_[3]),Number(_loc7_[4]),Number(_loc7_[5]));
            _loc9_ = _loc8_.getTime();
            if(_loc13_ >= _loc6_ && _loc13_ <= _loc9_)
            {
               _loc1_[_loc1_.length] = _loc10_;
               if(_loc12_ == null)
               {
                  _loc12_ = StringUtil.substitute(Globalization.getString(GL.TIME_TEMPLATE),_loc4_[0],TextStyle.addZero(++_loc4_[1]),_loc4_[2],_loc4_[3],_loc4_[4],_loc4_[5]) + "--" + StringUtil.substitute(Globalization.getString(GL.TIME_TEMPLATE),_loc7_[0],TextStyle.addZero(++_loc7_[1]),_loc7_[2],_loc7_[3],_loc7_[4],_loc7_[5]);
               }
            }
            _loc11_++;
         }
         var _loc14_:int = int(_loc1_.length);
         var _loc15_:Vector.<Vector.<String>> = new Vector.<Vector.<String>>(_loc14_,true);
         _loc17_ = 0;
         while(_loc17_ < _loc14_)
         {
            _loc16_ = new Vector.<String>(6,true);
            _loc10_ = _loc1_[_loc17_];
            _loc16_ = VectorUtilities.getFixedString([String(_loc10_.@ID),String(_loc10_.@money),String(_loc10_.@info),String(_loc10_.@icons),String(_loc10_.@rewardInfo),String(_loc10_.@goods),_loc12_]);
            _loc15_[_loc17_] = _loc16_;
            _loc17_++;
         }
         this._dataProxy.setDataXML(_loc15_);
      }
      
      public function getInfo() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPEND_GET_INFO,new SocketCallback(NetConst.RE_SPEND_GET_INFO));
      }
      
      private function _readyInfoData(param1:SocketDataEvent) : void
      {
         var _loc2_:String = param1.data.ret;
         this._dataProxy.setDataInfoState(_loc2_);
         if(_loc2_ == RetState.OK)
         {
            this._dataProxy.setDataInfo(param1.data.res);
         }
      }
      
      public function getReward(param1:String, param2:String) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SPEND_GET_REWARD,new SocketCallback(NetConst.RE_SPEND_GET_REWARD,[param2]),param1);
      }
      
      private function _readyRewardData(param1:SocketDataEvent) : void
      {
         this._dataProxy.setDataRewardState(param1.data.ret);
         this._dataProxy.setDataReward([param1.data.res,param1.callbackParames[0]]);
      }
   }
}

