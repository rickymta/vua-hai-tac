package kitchen.proxy
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.geom.Point;
   import game.data.MainData;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.net.BabelTimeSocket;
   import game.net.NetConst;
   import game.net.SocketCallback;
   import game.net.SocketDataEvent;
   import game.rooms.RoomManager;
   import game.rooms.RoomsLib;
   import game.rooms.framework.rooms.KitchenRoom;
   import game.rooms.framework.rooms.TradeRoom;
   import game.rooms.framework.templates.Template_TradeRoom;
   import game.xmlParsers.user.VIPManager;
   import kitchen.kitchenData.DishData;
   import kitchen.kitchenData.DishNumImg;
   import kitchen.kitchenData.UserKitchenData;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mx.utils.StringUtil;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class KitchenProxy extends Proxy
   {
      
      public static const NAME:String = "KitchenProxy";
      
      public static const CRITICAL_NEED_GOLD:int = 1;
      
      public static const GOLD_COOK30_NEED_GOLD:int = 20;
      
      public static const GOLD_COOK50_NEED_GOLD:int = 50;
      
      public static const GOLD_COOK100_NEED_GOLD:int = 100;
      
      public static const GOLD_COOK_NEED_GOLD_MAX:int = 200;
      
      private var _userKithcenData:UserKitchenData = new UserKitchenData();
      
      private var _dishStaticData:Array = [];
      
      private var _dishListData:Array = [];
      
      private var _dishUnitPrice:Array = [];
      
      private var _dishStock:Array = [];
      
      public function KitchenProxy(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      public function get userCookLevel() : int
      {
         return MainData.getInstance().kitchenData.lv;
      }
      
      public function get curSkilled() : int
      {
         return MainData.getInstance().kitchenData.exp;
      }
      
      public function get goldMakeTimes() : int
      {
         return MainData.getInstance().kitchenData.gold_cook_times;
      }
      
      public function getUpgradeSkilledById(param1:int) : int
      {
         var upgradeSkilled:int = 0;
         var cookDegree:int = param1;
         ;
         upgradeSkilled = int(XmlManager.cookUpgrade.cook_lv.(@cookDegree == cookDegree).@upgradeSkill);
         return upgradeSkilled;
      }
      
      public function get surplusMakeTimes() : int
      {
         var _loc1_:int = int(MainData.getInstance().kitchenData.cook_times);
         var _loc2_:int = int(MainData.getInstance().kitchenData.makeTimesTotal);
         var _loc3_:int = int(MainData.getInstance().kitchenData.cook_accumulate);
         return _loc2_ - _loc1_ + _loc3_;
      }
      
      public function get coolTime() : int
      {
         return MainData.getInstance().kitchenData.cook_cd_time - TimeManager.getInstance().getTime() / 1000;
      }
      
      public function getMoreGoldTimes() : int
      {
         return this.userGoldCookNum - this.goldMakeTimes >= 10 ? 10 : int(this.userGoldCookNum - this.goldMakeTimes);
      }
      
      public function get dishUnitPrice() : Array
      {
         var _loc12_:int = 0;
         var _loc1_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         var _loc2_:TradeRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.TRADE_ROOM) as TradeRoom;
         var _loc3_:Template_TradeRoom = Template_TradeRoom(RoomManager.instance.getRoomTemplate(RoomsLib.TRADE_ROOM));
         var _loc4_:int = int(_loc1_.kitchenBaseBelly);
         var _loc5_:int = int(_loc1_.kitchenLevel);
         var _loc6_:Number = this.getPortInfoById()[0] / 10000;
         var _loc7_:Number = 0;
         var _loc8_:int = _loc2_ == null ? 0 : int(_loc2_.level);
         if(_loc2_ != null)
         {
            _loc7_ = _loc3_.kitchen_rateBelly / 10000;
         }
         var _loc9_:int = int(this.getPortInfoById()[1]);
         var _loc10_:int = int(this._dishStaticData.length);
         var _loc11_:int = 0;
         while(_loc11_ < _loc10_)
         {
            _loc12_ = int(this._dishStaticData[_loc11_].basePrice);
            this._dishUnitPrice[_loc11_] = int((_loc12_ + _loc4_ * _loc5_) * _loc6_ * (1 + _loc7_ * _loc8_ + _loc9_));
            _loc11_++;
         }
         return this._dishUnitPrice;
      }
      
      public function get userGoldCookNum() : int
      {
         var _loc1_:int = int(MainData.getInstance().userData.vip);
         return VIPManager.instance.getVIPDataByVIP(_loc1_).getGoldCookNum();
      }
      
      public function getGoldMakeNeedGold(param1:int) : int
      {
         var _loc2_:KitchenRoom = MainData.getInstance().shipData.getRoomByRoomClass(RoomsLib.KITCHEN_ROOM) as KitchenRoom;
         var _loc3_:int = int(_loc2_.glodMakeBaseGlod);
         var _loc4_:int = int(_loc2_.goldMakeRapid);
         if(param1 < 10)
         {
            return _loc3_ + _loc4_ * param1;
         }
         if(param1 >= 10 && param1 < 30)
         {
            return KitchenProxy.GOLD_COOK30_NEED_GOLD;
         }
         if(param1 >= 30 && param1 < 50)
         {
            return KitchenProxy.GOLD_COOK50_NEED_GOLD;
         }
         if(param1 >= 50 && param1 < 100)
         {
            return KitchenProxy.GOLD_COOK100_NEED_GOLD;
         }
         if(param1 >= 100)
         {
            return KitchenProxy.GOLD_COOK_NEED_GOLD_MAX;
         }
         return 0;
      }
      
      public function getMoreMakeNeedGold(param1:int) : int
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         while(_loc3_ < param1)
         {
            _loc2_ += this.getGoldMakeNeedGold(this.goldMakeTimes + _loc3_);
            _loc3_++;
         }
         return _loc2_;
      }
      
      private function getCookDishInfo() : void
      {
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:DishData = null;
         this._dishStaticData.length = 0;
         this._dishListData.length = 0;
         for each(_loc2_ in XmlManager.dishConf)
         {
            if(int(_loc2_.@id) > 0)
            {
               this._dishStaticData.push({
                  "id":_loc2_.@id,
                  "level":_loc2_.@showLevel,
                  "name":_loc2_.@name,
                  "icon":_loc2_.@iconid,
                  "desc":_loc2_.@desc,
                  "cost":_loc2_.@baseMakePrice,
                  "exp":_loc2_.@exp,
                  "basePrice":_loc2_.@basePrice
               });
            }
         }
         this._dishStaticData.sort(compareDishByLevel);
         _loc3_ = int(this._dishStaticData.length);
         _loc4_ = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = new DishData();
            _loc5_.dishId = this._dishStaticData[_loc4_].id;
            _loc5_.level = this._dishStaticData[_loc4_].level;
            _loc5_.dishImgUrl = this._dishStaticData[_loc4_].icon;
            _loc5_.dishDesc = this._dishStaticData[_loc4_].desc;
            _loc5_.dishName = this._dishStaticData[_loc4_].name;
            _loc5_.dishCost = this._dishStaticData[_loc4_].cost;
            _loc5_.dishUnitPrice = this.dishUnitPrice[_loc4_];
            _loc5_.dishStockNum = this.stock[_loc4_];
            this._dishListData[_loc4_] = _loc5_;
            _loc4_++;
         }
      }
      
      private static function compareDishByLevel(param1:Object, param2:Object) : int
      {
         var _loc3_:int = int(param1.level) - int(param2.level);
         if(_loc3_ == 0)
         {
            _loc3_ = int(param1.id) - int(param2.id);
         }
         return _loc3_ < 0 ? -1 : (_loc3_ > 0 ? 1 : 0);
      }

      public function get stock() : Array
      {
         var _loc4_:* = undefined;
         this._dishStock.length = this._dishStaticData.length;
         var _loc1_:int = int(this._dishStaticData.length);
         var _loc2_:Object = MainData.getInstance().kitchenData.va_kitchen_info.stock;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            for(_loc4_ in _loc2_)
            {
               if(this._dishStaticData[_loc3_].id == _loc2_[_loc4_].id)
               {
                  this._dishStock[_loc3_] = _loc2_[_loc4_].num;
                  break;
               }
               this._dishStock[_loc3_] = 0;
            }
            _loc3_++;
         }
         return this._dishStock;
      }
      
      public function updateUserKitchenInfo() : void
      {
         this._userKithcenData.userCookLevel = this.userCookLevel;
         this._userKithcenData.surplusTimes = this.surplusMakeTimes;
         this._userKithcenData.curSkilledValue = this.curSkilled;
         this._userKithcenData.skilledTotal = this.getUpgradeSkilledById(this.userCookLevel);
         this._userKithcenData.coolTime = this.coolTime;
         this._userKithcenData.criticalNeedGold = KitchenProxy.CRITICAL_NEED_GOLD;
         this._userKithcenData.surGoldCookTimes = this.userGoldCookNum - this.goldMakeTimes;
         this._userKithcenData.onceMakeNeedGold = this.getGoldMakeNeedGold(this.goldMakeTimes);
         this._userKithcenData.isCookAll = this.canCookAll();
         this._userKithcenData.isCrit = MainData.getInstance().kitchenData.isCrit;
         this._userKithcenData.moreGoldTimes = this._userKithcenData.surGoldCookTimes >= 10 ? 10 : this._userKithcenData.surGoldCookTimes;
         this._userKithcenData.moreMakeNeedGold = this.getMoreMakeNeedGold(this._userKithcenData.moreGoldTimes);
         this.getCookDishInfo();
         this._userKithcenData.dishListData = this._dishListData;
      }
      
      public function get userKitchenData() : UserKitchenData
      {
         return this._userKithcenData;
      }
      
      public function changeSaleDishStock(param1:int) : void
      {
         MainData.getInstance().kitchenData.va_kitchen_info.stock[param1].num = 0;
      }
      
      public function getDishCostById(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc2_:int = int(this._dishStaticData.length);
         if(_loc2_ != 0)
         {
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               if(this._dishStaticData[_loc3_].id == param1)
               {
                  return this._dishStaticData[_loc3_].cost;
               }
               _loc3_++;
            }
         }
         return 0;
      }
      
      public function getPortInfoById() : Array
      {
         var _loc3_:XML = null;
         var _loc4_:int = 0;
         var _loc1_:int = int(MainData.getInstance().userData.curSeaPort);
         var _loc2_:Object = XmlManager.seaPortConf;
         for each(_loc3_ in _loc2_)
         {
            if(int(_loc3_.@portId) == _loc1_)
            {
               _loc4_ = _loc3_.@attr == 3 ? int(_loc3_.@num) : 0;
               return [int(_loc3_.@outOdds),_loc4_];
            }
         }
         return [10000,0];
      }
      
      private function canCookAll() : Boolean
      {
         var _loc1_:int = int(XmlManager.getXml("dish").children().length());
         var _loc2_:XML = XmlManager.getXml("dish").children()[_loc1_ - 1];
         if(this.userCookLevel >= int(_loc2_.@makeLevel))
         {
            return true;
         }
         return false;
      }
      
      private function getDishIdMax() : int
      {
         var _loc1_:int = 0;
         var _loc2_:XML = null;
         var _loc3_:int = 0;
         var _loc4_:XML = null;
         for each(_loc2_ in XmlManager.dishConf)
         {
            if(int(_loc2_.@makeLevel) >= this.userCookLevel)
            {
               _loc1_ = int(_loc2_.@makeLevel);
               if(_loc1_ > this.userCookLevel)
               {
                  return int(_loc2_.@id) - 1;
               }
               return int(_loc2_.@id);
            }
         }
         _loc3_ = int(XmlManager.getXml("dish").children().length());
         _loc4_ = XmlManager.getXml("dish").children()[_loc3_ - 1];
         return int(_loc4_.@id);
      }
      
      private function getNextDishLevel() : int
      {
         var curMaxDishId:int = this.getDishIdMax();
         var nextDishId:int = this.canCookAll() ? curMaxDishId : int(curMaxDishId + 1);
         return XmlManager.getXml("dish").dish.(@id == nextDishId).@makeLevel;
      }
      
      public function commandHandler(param1:String, param2:Object) : void
      {
         var _loc3_:Array = param2 as Array;
         switch(param1)
         {
            case NoticeConst.CS_MAKE_DISH_INNER:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_MAKEDISH_INNER,this.onMakeDishComplete);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MAKEDISH_INNER,new SocketCallback(NetConst.RE_MAKEDISH_INNER,[_loc3_[0],_loc3_[1],_loc3_[2]]),_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_GOLD_MAKE_DISH:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_GOLD_MAKEDISH,this.onGoldMakeDishComplete);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_GOLD_MAKEDISH,new SocketCallback(NetConst.RE_GOLD_MAKEDISH,[_loc3_[0],_loc3_[1],_loc3_[2]]),_loc3_[0],_loc3_[1]);
               break;
            case NoticeConst.CS_MORE_GOLD_MAKE_DISH:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_MORE_GOLD_MAKE_DISH,this.onMoreGoldMakeDish);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_MORE_GOLD_MAKE_DISH,new SocketCallback(NetConst.RE_MORE_GOLD_MAKE_DISH,[_loc3_[0],_loc3_[1],_loc3_[2]]),_loc3_[0],_loc3_[1],_loc3_[3]);
               break;
            case NoticeConst.CS_SALE_DISH:
               BabelTimeSocket.getInstance().regCallback(NetConst.RE_SALE_DISH,this.onSaleDishComplete);
               BabelTimeSocket.getInstance().sendMessage(NetConst.CS_SALE_DISH,new SocketCallback(NetConst.RE_SALE_DISH,[_loc3_[0],_loc3_[1]]),_loc3_[0]);
         }
      }
      
      private function onMakeDishComplete(param1:SocketDataEvent) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         var _loc10_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MAKEDISH_INNER,this.onMakeDishComplete);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:Point = param1.callbackParames[2];
         var _loc5_:Point = new Point(_loc4_.x,_loc4_.y - 100);
         var _loc6_:Object = MainData.getInstance().kitchenData.va_kitchen_info.stock;
         var _loc7_:int = _loc6_[_loc2_] == undefined ? 0 : int(_loc6_[_loc2_].num);
         if(param1.data != "err")
         {
            MainData.getInstance().kitchenData.updateKitchenData(param1.data);
            _loc8_ = int(MainData.getInstance().kitchenData.va_kitchen_info.stock[_loc2_].num);
            _loc9_ = this.getDishCostById(_loc2_);
            _loc10_ = _loc8_ - _loc7_;
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num - _loc9_;
            if(_loc3_ == 1)
            {
               --MainData.getInstance().userData.gold_num;
            }
            this.updateUserKitchenInfo();
            sendNotification(NoticeConst.SC_MAKEDISH_INNER);
            sendNotification(NoticeConst.POP_IMG_TIPS,{"imgData":DishNumImg.getDishNumImg(_loc10_)});
         }
      }
      
      private function onGoldMakeDishComplete(param1:SocketDataEvent) : void
      {
         var _loc8_:int = 0;
         var _loc9_:int = 0;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_GOLD_MAKEDISH,this.onGoldMakeDishComplete);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:int = int(param1.callbackParames[1]);
         var _loc4_:Point = param1.callbackParames[2];
         var _loc5_:Point = new Point(_loc4_.x,_loc4_.y - 100);
         var _loc6_:Object = MainData.getInstance().kitchenData.va_kitchen_info.stock;
         var _loc7_:int = _loc6_[_loc2_] == undefined ? 0 : int(_loc6_[_loc2_].num);
         if(param1.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - param1.data.gold;
            MainData.getInstance().kitchenData.updateKitchenData(param1.data.info);
            _loc8_ = int(MainData.getInstance().kitchenData.va_kitchen_info.stock[_loc2_].num);
            _loc9_ = _loc8_ - _loc7_;
            sendNotification(NoticeConst.SC_GOLD_MAKEDISH);
            sendNotification(NoticeConst.POP_IMG_TIPS,{"imgData":DishNumImg.getDishNumImg(_loc9_)});
         }
      }
      
      private function onMoreGoldMakeDish(param1:SocketDataEvent) : void
      {
         var dishId:int;
         var isCritical:int;
         var dishPoint:Point;
         var imgPoint:Point;
         var dishStock:Object;
         var dishOriginalNum:int;
         var dishNowNum:int = 0;
         var getNum:int = 0;
         var tipSprite:UISprite = null;
         var stockImg:Bitmap = null;
         var getNumStr:String = null;
         var i:int = 0;
         var numImg:Bitmap = null;
         var event:SocketDataEvent = param1;
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_MORE_GOLD_MAKE_DISH,this.onMoreGoldMakeDish);
         dishId = int(event.callbackParames[0]);
         isCritical = int(event.callbackParames[1]);
         dishPoint = event.callbackParames[2];
         imgPoint = new Point(dishPoint.x,dishPoint.y - 100);
         dishStock = MainData.getInstance().kitchenData.va_kitchen_info.stock;
         dishOriginalNum = dishStock[dishId] == undefined ? 0 : int(dishStock[dishId].num);
         if(event.data != "err")
         {
            MainData.getInstance().userData.gold_num = MainData.getInstance().userData.gold_num - event.data.gold;
            MainData.getInstance().kitchenData.updateKitchenData(event.data.info);
            dishNowNum = int(MainData.getInstance().kitchenData.va_kitchen_info.stock[dishId].num);
            getNum = dishNowNum - dishOriginalNum;
            sendNotification(NoticeConst.SC_MORE_GOLD_MAKEDISH);
            tipSprite = new UISprite();
            stockImg = AssetManager.getImg("stock");
            tipSprite.addChild(stockImg);
            getNumStr = getNum.toString();
            i = 0;
            while(i < getNumStr.length)
            {
               numImg = AssetManager.getImg("s" + getNumStr.charAt(i));
               numImg.x = 80 + i * 15;
               numImg.y = 4;
               tipSprite.addChild(numImg);
               i++;
            }
            Core.topView.addChild(tipSprite);
            tipSprite.x = Core.stgW - tipSprite.width >> 1;
            tipSprite.y = (Core.stgH - tipSprite.height >> 1) - 100;
            TweenLite.to(tipSprite,2,{
               "delay":0.5,
               "y":tipSprite.y - 40,
               "alpha":0,
               "onComplete":function():void
               {
                  Core.topView && Core.topView.removeChild(tipSprite);
                  tipSprite.dispose();
                  tipSprite = null;
               }
            });
         }
      }
      
      private function onSaleDishComplete(param1:SocketDataEvent) : void
      {
         BabelTimeSocket.getInstance().removeCallback(NetConst.RE_SALE_DISH,this.onSaleDishComplete);
         var _loc2_:int = int(param1.callbackParames[0]);
         var _loc3_:Point = param1.callbackParames[1];
         var _loc4_:Point = new Point(_loc3_.x,_loc3_.y - 100);
         if(param1.data == "err_reach_max_belly")
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bellyMaxTip.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(param1.data != "err")
         {
            this.changeSaleDishStock(_loc2_);
            MainData.getInstance().userData.belly_num = MainData.getInstance().userData.belly_num + param1.data;
            sendNotification(NoticeConst.SC_SALE_DISH);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.maichuhuodebeili,param1.data),
               "textFormat":TextFormatLib.format_0xFFFFFF_14px
            });
         }
      }
   }
}

