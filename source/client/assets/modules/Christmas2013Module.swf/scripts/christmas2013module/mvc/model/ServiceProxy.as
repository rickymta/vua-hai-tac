package christmas2013module.mvc.model
{
   import christmas2013module.mvc.view.utils.GL;
   import flash.text.TextField;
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
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "christmas2013module.mvc.model.ServiceProxy";
      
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
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXACTIVITY_EXCHANGE,this._exchangeRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXACTIVITY_EXHISTORY,this._historyRE);
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO,this.reExchangeInfo);
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXACTIVITY_EXCHANGE,this._exchangeRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXACTIVITY_EXHISTORY,this._historyRE);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO,this.reExchangeInfo);
      }
      
      public function exchangeInfo(param1:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_FIREWORKS_INFO,new SocketCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO),param1);
      }
      
      public function reExchangeInfo(param1:SocketDataEvent) : void
      {
         if(int(param1.data) >= 0)
         {
            MainData.getInstance().manlyData.christmasleftNum = int(param1.data);
            sendNotification(NoticeConst.SC_CHRISTMAS_NUM_REFRESH);
         }
      }
      
      public function exchange(param1:int, param2:int) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXACTIVITY_EXCHANGE,new SocketCallback(NetConst.RE_EXACTIVITY_EXCHANGE,[param1 - 1,param2]),1,param1);
      }
      
      private function _exchangeRE(param1:SocketDataEvent) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:Item = null;
         var _loc4_:Object = null;
         var _loc5_:Object = null;
         var _loc6_:Object = null;
         var _loc7_:IBasicInterface = null;
         var _loc8_:Vector.<Vector.<String>> = null;
         var _loc9_:String = null;
         var _loc10_:int = 0;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         if(Boolean(param1.data) && param1.data == "full")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":GL.BAG_FULL,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else if(Boolean(param1.data) && !(param1.data is String))
         {
            if(param1.data.baginfo)
            {
               _loc4_ = param1.data.baginfo;
               for(_loc2_ in _loc4_)
               {
                  _loc3_ = ItemFactory.creatItem(_loc4_[_loc2_]);
                  MainData.getInstance().bagData.setGridItem(_loc2_,_loc3_);
               }
            }
            if(param1.data.reward)
            {
               _loc6_ = param1.data.reward;
               _loc8_ = new Vector.<Vector.<String>>();
               for each(_loc5_ in _loc6_)
               {
                  _loc11_ = _loc5_.item_template_id;
                  _loc10_ = int(_loc5_.item_num);
                  _loc7_ = ItemManager.getInstance().getItemTemplate(_loc11_);
                  _loc9_ = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc7_.quality)) + "\'>" + _loc7_.name + "</font>" + "*" + _loc10_;
                  _loc8_[_loc8_.length] = Vector.<String>([_loc11_,_loc10_,_loc9_]);
               }
               _loc12_ = int(param1.callbackParames[0]);
               this._dataProxy.dataVO.nowGoodNum[_loc12_] -= this._dataProxy.dataVO.needGoodNum[_loc12_];
               sendNotification(NoticeConst.CHRISTMAS2013_EXCHANGE,[_loc12_,_loc8_,param1.callbackParames[1]]);
               sendNotification(NoticeConst.CHRISTMAS2013_BTN_VISIBLE,[param1.callbackParames[1],false]);
            }
         }
      }
      
      public function history() : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXACTIVITY_EXHISTORY,new SocketCallback(NetConst.RE_EXACTIVITY_EXHISTORY),2);
      }
      
      private function _historyRE(param1:SocketDataEvent) : void
      {
         var _loc3_:String = null;
         var _loc4_:IBasicInterface = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Array = null;
         var _loc8_:int = 0;
         var _loc9_:Array = null;
         var _loc11_:String = null;
         var _loc12_:int = 0;
         var _loc13_:int = 0;
         var _loc2_:String = "";
         var _loc10_:TextField = new TextField();
         if(Boolean(param1.data) && param1.data is Array)
         {
            _loc7_ = param1.data as Array;
            _loc5_ = int(_loc7_.length);
            _loc6_ = _loc5_ - 1;
            if(_loc5_)
            {
               _loc12_ = 0;
               while(_loc12_ < _loc5_)
               {
                  _loc11_ = _loc7_[_loc12_].userinfo.uname;
                  _loc10_.htmlText = _loc7_[_loc12_].msg;
                  _loc2_ += StringUtil.substitute(GL.BLESSING,"<font color=\'#00A8FF\'>[" + _loc11_ + "]：</font><font color=\'#ffb932\'>" + _loc10_.text + "</font> ");
                  _loc3_ = "";
                  if(Boolean(_loc7_[_loc12_].iteminfo) && _loc7_[_loc12_].iteminfo is Array)
                  {
                     _loc9_ = _loc7_[_loc12_].iteminfo as Array;
                     _loc8_ = int(_loc9_.length);
                     if(_loc8_)
                     {
                        _loc13_ = 0;
                        while(_loc13_ < _loc8_)
                        {
                           _loc4_ = ItemManager.getInstance().getItemTemplate(_loc9_[_loc13_].item_template_id);
                           _loc3_ += "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc4_.quality)) + "\'>[" + _loc4_.name + "]</font>";
                           _loc13_++;
                        }
                     }
                  }
                  if(_loc3_ != "")
                  {
                     _loc2_ += "<font color=\'#a2f74e\'>" + StringUtil.substitute(GL.BLESSING_REWARD,_loc11_,_loc3_) + "</font>";
                  }
                  if(_loc12_ != _loc6_)
                  {
                     _loc2_ += "\n";
                  }
                  _loc12_++;
               }
            }
         }
         sendNotification(NoticeConst.CHRISTMAS2013_BLESSING_VIEW,_loc2_);
      }
   }
}

