package game.modules.store.proxys
{
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.Environment;
   import game.data.MainData;
   import game.data.bag.GridItem;
   import game.data.user.UserData;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.modules.store.RepurchaseItem;
   import game.modules.store.configDatas.SellerInfo;
   import game.modules.store.configDatas.StoreItemInfo;
   import game.modules.store.configDatas.StoreManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class StoreProxy extends Proxy
   {
      
      public static const NAME:String = "StoreProxy";
      
      private var _sellerInfo:SellerInfo;
      
      private var _repurchaseList:Vector.<RepurchaseItem>;
      
      private var _autoClearTimer:Timer;
      
      private var _earlistItem:RepurchaseItem;
      
      public function StoreProxy(param1:Object = null)
      {
         super(NAME,param1);
         this._repurchaseList = Vector.<RepurchaseItem>([]);
         this._autoClearTimer = new Timer(1000);
         this._autoClearTimer.addEventListener(TimerEvent.TIMER,this.onTimer);
      }
      
      private function onTimer(param1:TimerEvent) : void
      {
         this._repurchaseList.shift();
         sendNotification(NoticeConst.SC_REPURCHASE,this._repurchaseList);
         this.refreshAutoClearTimer();
      }
      
      override public function setData(param1:Object) : void
      {
         throw new Error("请换用setSellerInfo方法或者setRepurchaseInfo方法");
      }
      
      public function clearRepurchaseList() : void
      {
         this._repurchaseList.length = 0;
      }
      
      public function addRepurchaseItem(param1:game.items.framework.items.Item, param2:Number, param3:Boolean = true) : void
      {
         var _loc4_:RepurchaseItem = new RepurchaseItem(param1,param2);
         var _loc5_:int = int(this._repurchaseList.length);
         var _loc6_:* = int(_loc5_ - 1);
         while(_loc6_ >= -1)
         {
            if(_loc6_ == -1)
            {
               this._repurchaseList.unshift(_loc4_);
               this.refreshAutoClearTimer();
               break;
            }
            if(this._repurchaseList[_loc6_].sellTime <= param2)
            {
               this._repurchaseList.splice(_loc6_ + 1,0,_loc4_);
               break;
            }
            _loc6_--;
         }
         param3 && sendNotification(NoticeConst.ADD_REPURCHASE);
      }
      
      private function refreshAutoClearTimer() : void
      {
         var _loc1_:Number = NaN;
         if(this._repurchaseList.length)
         {
            this._autoClearTimer.reset();
            _loc1_ = Environment.STORE_BUY_TIME * 1000 - (TimeManager.getInstance().getTime() - this._repurchaseList[0].sellTime * 1000);
            if(_loc1_ <= 0)
            {
               this.onTimer(null);
               return;
            }
            this._autoClearTimer.delay = _loc1_;
            this._autoClearTimer.start();
         }
         else
         {
            this._autoClearTimer.reset();
         }
      }
      
      public function removeRepurchaseItem(param1:game.items.framework.items.Item) : void
      {
         var _loc2_:int = int(this._repurchaseList.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(this._repurchaseList[_loc3_].item == param1)
            {
               this._repurchaseList.splice(_loc3_,1);
               if(_loc3_ == 0)
               {
                  this.refreshAutoClearTimer();
               }
               return;
            }
            _loc3_++;
         }
      }
      
      public function getRepurchaseList() : Vector.<RepurchaseItem>
      {
         return this._repurchaseList;
      }
      
      public function setSellerInfo(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:* = undefined;
         this._sellerInfo = StoreManager.getSellerInfo(param1.id);
         for(_loc2_ in param1.data)
         {
            for(_loc3_ in param1.data[_loc2_])
            {
               this._sellerInfo.goods[_loc2_][_loc3_] = param1.data[_loc2_][_loc3_];
            }
         }
      }
      
      public function getSellerInfo() : SellerInfo
      {
         return this._sellerInfo;
      }
      
      public function buyItem(param1:int, param2:int, param3:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRADE_BUY,this.buyCallback);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRADE_BUY,new SocketCallback(NetConst.RE_TRADE_BUY,[param1,param2,param3]),param1,param2,param3);
      }
      
      private function buyCallback(param1:SocketDataEvent) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:StoreItemInfo = null;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         var _loc11_:UserData = null;
         var _loc12_:game.items.framework.items.Item = null;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRADE_BUY,this.buyCallback);
         var _loc2_:* = param1.data;
         if(param1.error == "ok" && _loc2_.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.39"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         for(_loc3_ in _loc2_)
         {
            _loc12_ = ItemFactory.creatItem(_loc2_[_loc3_]);
            MainData.getInstance().bagData.setGridItem(_loc3_,_loc12_);
         }
         _loc4_ = param1.callbackParames;
         _loc5_ = int(_loc4_[0]);
         _loc6_ = int(_loc4_[1]);
         _loc7_ = int(_loc4_[2]);
         _loc8_ = StoreManager.getStoreItemInfoByStorePlace(_loc6_,_loc5_);
         _loc9_ = _loc8_.cost * _loc7_;
         _loc10_ = _loc8_.currencyType;
         _loc11_ = MainData.getInstance().userData;
         switch(_loc10_)
         {
            case 1:
               _loc11_.belly_num -= _loc9_;
               break;
            case 2:
               _loc11_.experience_num -= _loc9_;
               break;
            case 3:
               _loc11_.food_num -= _loc9_;
               break;
            case 4:
               _loc11_.gold_num -= _loc9_;
               break;
            case 5:
               _loc11_.reward_point -= _loc9_;
               break;
            case 6:
               _loc11_.gift_cash -= _loc9_;
               break;
            case 7:
         }
      }
      
      public function repurchase(param1:int) : void
      {
         BabelTimeSocket.getInstance().regCallback(NetConst.RE_TRADE_REPURCHASE,this.onRepurchase);
         BabelTimeSocket.getInstance().sendMessage(NetConst.CS_TRADE_REPURCHASE,new SocketCallback(NetConst.RE_TRADE_REPURCHASE,[param1]),param1);
      }
      
      private function onRepurchase(param1:SocketDataEvent) : void
      {
         var _loc6_:String = null;
         var _loc7_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRADE_REPURCHASE,this.onRepurchase);
         var _loc2_:game.items.framework.items.Item = ItemManager.getInstance().getItemInstanceByID(param1.callbackParames[0]);
         var _loc3_:UserData = MainData.getInstance().userData;
         var _loc4_:Array = [];
         var _loc5_:* = param1.data;
         if(param1.error == "ok" && _loc5_.length == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.39"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         for(_loc6_ in _loc5_)
         {
            _loc4_.push(new GridItem(int(_loc6_),ItemFactory.creatItem(_loc5_[_loc6_])));
         }
         this.removeRepurchaseItem(_loc2_);
         ItemManager.getInstance().unregItemInstance(_loc2_.item_id,false);
         _loc7_ = _loc2_.sellNum * _loc2_.item_num;
         switch(_loc2_.sellType)
         {
            case 1:
               _loc3_.belly_num -= _loc7_;
               break;
            case 2:
         }
         MainData.getInstance().bagData.setGridItems(Vector.<GridItem>(_loc4_));
         sendNotification(NoticeConst.SC_REPURCHASE,this._repurchaseList);
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_TRADE_REPURCHASE,this.onRepurchase);
      }
   }
}

