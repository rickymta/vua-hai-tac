package fire.proxy
{
   import fire.manager.FireworkManager;
   import flash.geom.Point;
   import game.data.MainData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class FireworksProxy extends Proxy
   {
      
      public static const NAME:String = "fire.proxy.FireworksProxy";
      
      private var _exchangeNum:int;
      
      public function FireworksProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getExchangeInfo() : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO,this.getExchangeInfoBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_FIREWORKS_INFO,new SocketCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO),FireworkManager.ACTIVITY_TYPE);
      }
      
      private function getExchangeInfoBack(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_FIREWORKS_INFO,this.getExchangeInfoBack);
         if(param1.data != "err")
         {
            this._exchangeNum = int(param1.data);
            sendNotification(NoticeConst.SC_EXCHANGE_FIREWORKS_INFO,this._exchangeNum);
         }
      }
      
      public function exchangeHandler(param1:int, param2:int, param3:int, param4:int, param5:Point) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.exchangeBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_EXCHANGE_FIREWORKS,new SocketCallback(NetConst.RE_EXCHANGE_FIREWORKS,[param2,param3,param4,param5]),FireworkManager.ACTIVITY_TYPE,param1,param3);
      }
      
      private function exchangeBack(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc5_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:Point = null;
         var _loc8_:* = undefined;
         var _loc9_:String = null;
         var _loc10_:Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_EXCHANGE_FIREWORKS,this.exchangeBack);
         if(param1.data != "err")
         {
            _loc2_ = int(param1.callbackParames[2]);
            if(_loc2_ > 0)
            {
               MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - _loc2_;
            }
            _loc3_ = int(param1.callbackParames[0]);
            _loc4_ = param1.callbackParames[3];
            _loc5_ = int(param1.callbackParames[1]);
            this._exchangeNum -= _loc5_;
            this._exchangeNum = this._exchangeNum <= 0 ? 0 : this._exchangeNum;
            _loc6_ = param1.data.baginfo;
            _loc7_ = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
            for(_loc8_ in _loc6_)
            {
               _loc10_ = ItemFactory.creatItem(_loc6_[_loc8_]);
               MainData.getInstance().bagData.setGridItem(_loc8_,_loc10_);
            }
            sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
               "itemInfo":[{
                  "tempId":_loc3_,
                  "point":_loc4_
               }],
               "bagPoint":_loc7_
            });
            _loc9_ = MessageReceive.getItemColorName(_loc3_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.67"),_loc9_,_loc5_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            sendNotification(NoticeConst.SC_EXCHANGE_FIREWORKS);
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.39"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function get exchangeNum() : int
      {
         return this._exchangeNum;
      }
   }
}

