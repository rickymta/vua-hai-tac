package game.modules.pointExchange.mediator
{
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.modules.pointExchange.command.ShopExchangeCommand;
   import game.modules.pointExchange.exchangeManager.ExchangeConfig;
   import game.modules.pointExchange.proxy.ShopExchangeProxy;
   import game.modules.pointExchange.view.ShopExchangeWin;
   import game.mvc.NoticeConst;
   import game.xmlParsers.activity.shopExchange.ShopExchangeXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.time.TimeManager;
   
   public class ShopExchangeMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.pointExchange.mediator.ShopExchangeMediator";
      
      private var _shopWin:ShopExchangeWin;
      
      private var _shopType:String;
      
      public function ShopExchangeMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._shopWin = param1 as ShopExchangeWin;
         this._shopWin.showHander = this.showHandler;
         this._shopWin.exchangeDetailWin.confirmExchange = this.exchangeHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._shopType = String(param1);
         this._shopWin.initUI(this._shopType);
         this._shopWin.exchangeFun = this.exchangeHandler;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_ENTER_EXCHANGE_SHOP,this._shopType);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      public function powerballShow() : Boolean
      {
         var _loc1_:Boolean = false;
         var _loc5_:Boolean = false;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc8_:Number = NaN;
         var _loc9_:Number = NaN;
         var _loc10_:Number = NaN;
         var _loc2_:int = this.getAciTimeId(XmlManager.powerballXml);
         var _loc3_:XML = XmlManager.powerballXml.guaguale[_loc2_];
         var _loc4_:int = int(_loc3_.@levelLimit);
         if(MainData.getInstance().groupData.available && MainData.getInstance().groupData.roleModle.level >= _loc4_)
         {
            _loc6_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc7_ = ModelUtilities.timeStringToNumber(String(_loc3_.@showtime));
            if(_loc6_ <= _loc7_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc8_ = ModelUtilities.timeStringToNumber(String(_loc3_.@opentime));
               _loc9_ = ModelUtilities.timeStringToNumber(String(_loc3_.@endtime));
               _loc10_ = TimeManager.getInstance().getTime();
               if(_loc10_ > _loc8_ && _loc10_ < _loc9_)
               {
                  _loc1_ = true;
               }
            }
         }
         else
         {
            _loc1_ = false;
         }
         return _loc1_;
      }
      
      public function getAciTimeId(param1:XML) : int
      {
         var _loc5_:Number = NaN;
         var _loc6_:Number = NaN;
         var _loc7_:Number = NaN;
         var _loc2_:int = param1.children().length();
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < _loc2_)
         {
            _loc5_ = ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@opentime));
            _loc6_ = ModelUtilities.timeStringToNumber(String(param1.children()[_loc4_].@endtime));
            _loc7_ = TimeManager.getInstance().getTime();
            if(_loc7_ > _loc5_ && _loc7_ < _loc6_)
            {
               _loc3_ = _loc4_;
               break;
            }
            _loc4_++;
         }
         return _loc3_;
      }
      
      private function exchangeHandler(param1:int, param2:Point, param3:int) : void
      {
         var proxy:ShopExchangeProxy;
         var myPoint:int;
         var pointArr:Array;
         var exchangeTimes:int;
         var lv:int;
         var prestige:int;
         var userLv:int;
         var userPrestige:int;
         var userBagGridNum:int;
         var temp:IBasicInterface;
         var itemName:String;
         var color:uint;
         var itemColor:String;
         var getPoint:Number = NaN;
         var exchangeTipsStr:String = null;
         var itemInfo:Object = null;
         var tempId:int = 0;
         var unitIntegral:int = 0;
         var popText:String = null;
         var preId:int = 0;
         var preExchangeTimes:int = 0;
         var preItemInfo:Object = null;
         var preTempId:int = 0;
         var preName:String = null;
         var exchangeId:int = param1;
         var point:Point = param2;
         var exchangeNum:int = param3;
         if(this._shopType == ExchangeConfig.SWEEPSTAKE_SHOP)
         {
            if(!this.powerballShow())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("teamModule.32"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         proxy = facade.retrieveProxy(ShopExchangeProxy.NAME) as ShopExchangeProxy;
         myPoint = 0;
         pointArr = proxy.myGetPointArr;
         for each(getPoint in pointArr)
         {
            myPoint += getPoint;
         }
         exchangeTipsStr = "";
         switch(this._shopType)
         {
            case ExchangeConfig.BLOOD_STAR_SHOP:
               exchangeTipsStr = Globalization.getString("activity.101");
               break;
            case ExchangeConfig.CARD_SHOP:
               exchangeTipsStr = Globalization.getString("activity.66");
               break;
            case ExchangeConfig.WORLD_TREE_SHOP:
               exchangeTipsStr = Globalization.getString("activity.87");
               break;
            case ExchangeConfig.BOAT_BATTLE_SHOP:
               exchangeTipsStr = Globalization.getString("activity.108");
               break;
            case ExchangeConfig.PIRATE_ARENA_SHOP:
               exchangeTipsStr = Globalization.getString("activity.120");
               break;
            case ExchangeConfig.SWEEPSTAKE_SHOP:
               exchangeTipsStr = Globalization.getString("sweepStakes.2");
         }
         exchangeTimes = proxy.getItemExchangeTimes(exchangeId);
         itemInfo = ShopExchangeXmlManager.getExchangeInfoByExchangeId(exchangeId,this._shopType);
         tempId = int(itemInfo.tempId);
         unitIntegral = int(itemInfo.integral);
         lv = int(itemInfo.lv);
         prestige = int(itemInfo.prestige);
         userLv = MainData.getInstance().groupData.roleModle.level;
         userPrestige = MainData.getInstance().userData.prestige_num;
         if(itemInfo.limitTimes > 0)
         {
            if(exchangeTimes >= itemInfo.limitTimes)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("activity.53"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(itemInfo.hasOwnProperty("type"))
         {
            if(itemInfo.type == 0)
            {
               if(pointArr[0] < unitIntegral * exchangeNum)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":exchangeTipsStr,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            else if(pointArr[1] < exchangeNum * itemInfo.needHerointegral)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("composite.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(myPoint < unitIntegral * exchangeNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":exchangeTipsStr,
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userLv < lv)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.33"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(userPrestige < prestige)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("activity.34"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(this._shopType == ExchangeConfig.BOAT_BATTLE_SHOP)
         {
            preId = int(itemInfo.preId);
            preExchangeTimes = proxy.getItemExchangeTimes(preId);
            if(preExchangeTimes < 1)
            {
               preItemInfo = ShopExchangeXmlManager.getExchangeInfoByExchangeId(preId,this._shopType);
               preTempId = int(preItemInfo.tempId);
               if(preTempId > 0)
               {
                  preName = MessageReceive.getItemColorName(preTempId);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":StringUtil.substitute(Globalization.getString("activity.109"),preName),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
         }
         userBagGridNum = MainData.getInstance().bagData.userBag.getLastGridsNum();
         if(MainData.getInstance().bagData.userBag.checkBagIsFull([{
            "itemTempId":tempId,
            "num":itemInfo.num * exchangeNum
         }]))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.40"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         temp = ItemManager.getInstance().getItemTemplate(tempId.toString());
         itemName = temp.name;
         color = ItemQualityInfo.getQualityColor(temp.quality);
         itemColor = MessageReceive.parseColor(color);
         if(itemInfo.limitTimes > 0)
         {
            popText = StringUtil.substitute(Globalization.getString("activity.54"),itemName,itemColor,itemInfo.limitTimes - exchangeTimes,itemInfo.num * exchangeNum);
         }
         else
         {
            popText = StringUtil.substitute(Globalization.getString("activity.55"),itemName,itemColor,itemInfo.num * exchangeNum);
         }
         PopUpCenter.confirmWin(popText,function():void
         {
            sendNotification(NoticeConst.CS_SHOP_EXCHANGE,{
               "exchangeId":exchangeId,
               "tempId":tempId,
               "getNum":itemInfo.num * exchangeNum,
               "itemPoint":point,
               "integral":unitIntegral * exchangeNum,
               "exchangeType":_shopType,
               "exchangeNum":exchangeNum
            });
         },null,0,true);
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(ShopExchangeProxy.NAME))
         {
            facade.registerProxy(new ShopExchangeProxy());
         }
         facade.registerCommand(NoticeConst.CS_ENTER_EXCHANGE_SHOP,ShopExchangeCommand);
         facade.registerCommand(NoticeConst.CS_SHOP_EXCHANGE,ShopExchangeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_ENTER_EXCHANGE_SHOP);
         facade.removeCommand(NoticeConst.CS_SHOP_EXCHANGE);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:ShopExchangeProxy = null;
         var _loc3_:String = null;
         var _loc4_:Array = null;
         var _loc5_:Object = null;
         var _loc6_:int = 0;
         _loc2_ = facade.retrieveProxy(ShopExchangeProxy.NAME) as ShopExchangeProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_ENTER_EXCHANGE_SHOP:
               _loc3_ = String(param1.getBody());
               this._shopWin.updateStarPoint(_loc2_.myGetPointArr);
               _loc4_ = ShopExchangeXmlManager.getActivityExchangeInfo(_loc3_);
               if(_loc3_ == ExchangeConfig.BOAT_BATTLE_SHOP || _loc3_ == ExchangeConfig.CARD_SHOP)
               {
                  _loc4_.sortOn("showId",Array.NUMERIC);
               }
               this._shopWin.shopExchangeUI.setShopItem(_loc4_);
               break;
            case NoticeConst.SC_SHOP_EXCHANGE:
               _loc5_ = param1.getBody();
               _loc6_ = _loc2_.getItemExchangeTimes(_loc5_.exchangeId);
               this._shopWin.updateStarPoint(_loc2_.myGetPointArr);
               this._shopWin.shopExchangeUI.updateExchangeBtnState(_loc5_.exchangeId,_loc6_);
               break;
            case NoticeConst.SC_BUY_KONGDAOBEI:
               _loc2_.updateMyGetPointArr(ExchangeConfig.CARD_SHOP,Number(param1.getBody()[0]));
               this._shopWin.updateStarPoint(_loc2_.myGetPointArr);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ENTER_EXCHANGE_SHOP,NoticeConst.SC_SHOP_EXCHANGE,NoticeConst.SC_BUY_KONGDAOBEI];
      }
   }
}

