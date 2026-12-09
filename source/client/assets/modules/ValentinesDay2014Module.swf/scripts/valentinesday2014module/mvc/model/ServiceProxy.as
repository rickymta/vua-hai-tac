package valentinesday2014module.mvc.model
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
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import valentinesday2014module.mvc.view.utils.GL;
   
   public class ServiceProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.model.ServiceProxy";
      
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
      }
      
      private function _removeSocketCallback() : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXACTIVITY_EXCHANGE,this._exchangeRE);
      }
      
      public function exchange(param1:int = 1, param2:int = 0) : void
      {
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXACTIVITY_EXCHANGE,new SocketCallback(NetConst.RE_EXACTIVITY_EXCHANGE,[param2,param1]),5,1,param1);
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
         var _loc12_:Boolean = false;
         var _loc13_:int = 0;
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
                  _loc12_ = false;
                  _loc13_ = 0;
                  while(_loc13_ < _loc8_.length)
                  {
                     if(_loc8_[_loc13_][0] == _loc11_)
                     {
                        _loc12_ = true;
                        _loc8_[_loc13_][1] = String(int(_loc8_[_loc13_][1]) + _loc10_);
                     }
                     _loc13_++;
                  }
                  if(!_loc12_)
                  {
                     _loc8_[_loc8_.length] = Vector.<String>([_loc11_,_loc10_,_loc9_]);
                  }
               }
               if(this._dataProxy.dataVO.expendGoodNumNow > 0)
               {
                  this._dataProxy.dataVO.expendGoodNumNow -= this._dataProxy.dataVO.expendGoodNumNeed * param1.callbackParames[1];
               }
               if(this._dataProxy.dataVO.expendGoodNumNow < 0)
               {
                  this._dataProxy.dataVO.expendGoodNumNow = 0;
               }
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.callbackParames[0];
               sendNotification(NoticeConst.CHRISTMAS2013_EXCHANGE,_loc8_);
            }
         }
      }
   }
}

