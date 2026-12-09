package game.modules.pointExchange.proxy
{
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.ModuleData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.mainUI.mediator.BottomCapabilityMediator;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.xmlParsers.activity.shopExchange.ShopExchangeXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   
   public class ShopExchangeProxy extends Proxy
   {
      
      public static const NAME:String = "game.modules.pointExchange.proxy.ShopExchangeProxy";
      
      private var _myGetPointArr:Array = [];
      
      private var _exchangeArr:Array = [];
      
      public function ShopExchangeProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function getItemExchangeTimes(param1:int) : int
      {
         var _loc2_:Object = null;
         for each(_loc2_ in this._exchangeArr)
         {
            if(_loc2_.exchangeId == param1)
            {
               return _loc2_.exchangeTimes;
            }
         }
         return 0;
      }
      
      public function enterExchangeShop(param1:String) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_ENTER_SHOP_EXCHANGE,this.getPointBack);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_ENTER_SHOP_EXCHANGE,new SocketCallback(NetConst.RE_ENTER_SHOP_EXCHANGE,[param1]),param1);
      }
      
      private function getPointBack(param1:SocketDataEvent) : void
      {
         var _loc4_:* = undefined;
         var _loc5_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_ENTER_SHOP_EXCHANGE,this.getPointBack);
         var _loc2_:String = param1.callbackParames[0];
         this._exchangeArr.length = 0;
         this._myGetPointArr.length = 0;
         if(_loc2_ == ExchangeConfig.BLOOD_STAR_SHOP)
         {
            this._myGetPointArr.push(param1.data.starpoint);
         }
         else if(_loc2_ == ExchangeConfig.CARD_SHOP)
         {
            this._myGetPointArr.push(param1.data.bindPoint);
            this._myGetPointArr.push(param1.data.unbindPoint);
         }
         else if(_loc2_ == ExchangeConfig.WORLD_TREE_SHOP)
         {
            this._myGetPointArr.push(param1.data.contribute);
            this._myGetPointArr.push(param1.data.heroPoint);
         }
         else if(_loc2_ == ExchangeConfig.BOAT_BATTLE_SHOP || _loc2_ == ExchangeConfig.PIRATE_ARENA_SHOP)
         {
            this._myGetPointArr.push(param1.data.resource);
         }
         else if(_loc2_ == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            this._myGetPointArr.push(param1.data.resource);
         }
         var _loc3_:Object = param1.data.exiteminfo;
         for(_loc4_ in _loc3_)
         {
            _loc5_ = {};
            _loc5_.exchangeId = _loc4_;
            _loc5_.exchangeTimes = _loc3_[_loc4_];
            this._exchangeArr.push(_loc5_);
         }
         sendNotification(NoticeConst.SC_ENTER_EXCHANGE_SHOP,_loc2_);
      }
      
      public function shopExchangeHandler(param1:Object) : void
      {
         if(param1 == null)
         {
            return;
         }
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_SHOP_EXCHANGE_HANDLER,this.exchangeResult);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SHOP_EXCHANGE_HANDLER,new SocketCallback(NetConst.RE_SHOP_EXCHANGE_HANDLER,[param1.exchangeId,param1.tempId,param1.itemPoint,param1.integral,param1.getNum,param1.exchangeType]),param1.exchangeType,param1.exchangeId,param1.exchangeNum);
      }
      
      private function exchangeResult(param1:SocketDataEvent) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Point = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:Point = null;
         var _loc9_:Object = null;
         var _loc10_:* = undefined;
         var _loc11_:String = null;
         var _loc12_:Object = null;
         var _loc13_:Object = null;
         var _loc14_:game.items.framework.items.Item = null;
         var _loc15_:Object = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SHOP_EXCHANGE_HANDLER,this.exchangeResult);
         if(!(param1.data is String))
         {
            _loc2_ = int(param1.callbackParames[0]);
            _loc3_ = int(param1.callbackParames[1]);
            _loc4_ = param1.callbackParames[2];
            _loc5_ = int(param1.callbackParames[3]);
            _loc6_ = int(param1.callbackParames[4]);
            _loc7_ = param1.callbackParames[5];
            _loc8_ = BottomCapabilityMediator(facade.retrieveMediator(BottomCapabilityMediator.NAME)).getBagPoint();
            _loc9_ = param1.data;
            for(_loc10_ in _loc9_)
            {
               _loc14_ = ItemFactory.creatItem(_loc9_[_loc10_]);
               MainData.getInstance().bagData.setGridItem(_loc10_,_loc14_);
            }
            sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{
               "itemInfo":[{
                  "tempId":_loc3_,
                  "point":_loc4_
               }],
               "bagPoint":_loc8_
            });
            _loc11_ = MessageReceive.getItemColorName(_loc3_);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("activity.67"),_loc11_,_loc6_),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            if(_loc7_ == ExchangeConfig.BLOOD_STAR_SHOP)
            {
               this._myGetPointArr[0] -= _loc5_;
               sendNotification(NoticeConst.BLOODY_BATTLE_HAD_STARS_UPDATE,this._myGetPointArr[0]);
            }
            else if(_loc7_ == ExchangeConfig.CARD_SHOP)
            {
               if(this._myGetPointArr[0] - _loc5_ > 0)
               {
                  this._myGetPointArr[0] -= _loc5_;
               }
               else
               {
                  this._myGetPointArr[1] -= _loc5_ - this._myGetPointArr[0];
                  this._myGetPointArr[0] = 0;
               }
            }
            else if(_loc7_ == ExchangeConfig.WORLD_TREE_SHOP)
            {
               _loc15_ = ShopExchangeXmlManager.getExchangeInfoByExchangeId(_loc2_,_loc7_);
               if(_loc15_.type == 0)
               {
                  this._myGetPointArr[0] -= _loc5_;
                  ModuleData.allEventMyTotalDonation -= _loc5_;
               }
               else
               {
                  this._myGetPointArr[1] -= _loc15_.needHerointegral * _loc6_;
               }
            }
            else if(_loc7_ == ExchangeConfig.BOAT_BATTLE_SHOP)
            {
               this._myGetPointArr[0] -= _loc5_;
            }
            else if(_loc7_ == ExchangeConfig.PIRATE_ARENA_SHOP)
            {
               this._myGetPointArr[0] -= _loc5_;
            }
            else if(_loc7_ == ExchangeConfig.SWEEPSTAKE_SHOP)
            {
               this._myGetPointArr[0] -= _loc5_;
            }
            for each(_loc13_ in this._exchangeArr)
            {
               if(_loc13_.exchangeId == _loc2_)
               {
                  _loc12_ = _loc13_;
                  break;
               }
            }
            if(_loc12_)
            {
               ++_loc12_.exchangeTimes;
            }
            else
            {
               _loc12_ = {};
               _loc12_.exchangeId = _loc2_;
               _loc12_.exchangeTimes = 1;
               this._exchangeArr.push(_loc12_);
            }
            if(_loc7_ == ExchangeConfig.SWEEPSTAKE_SHOP)
            {
               sendNotification(NoticeConst.CS_UIDATEDATAPANEL,this._myGetPointArr[0]);
            }
            sendNotification(NoticeConst.SC_SHOP_EXCHANGE,{
               "exchangeType":_loc7_,
               "exchangeId":_loc2_
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.39"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
         }
      }
      
      public function get myGetPointArr() : Array
      {
         return this._myGetPointArr;
      }
      
      public function updateMyGetPointArr(param1:String, param2:Number) : void
      {
         if(param1 == ExchangeConfig.CARD_SHOP)
         {
            this._myGetPointArr[1] += param2;
         }
      }
   }
}

