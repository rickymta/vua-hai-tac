package game.modules.pointExchange.view.mc
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.pointExchange.proxy.ShopExchangeProxy;
   import game.mvc.AppFacade;
   import game.xmlParsers.activity.shopExchange.ShopExchangeXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class ShopExchangeUI extends UISprite
   {
      
      public static const LIST_MAX_NUM:int = 9;
      
      public var myPoint:Label;
      
      private var _itemBox:UIBox;
      
      private var _pageBtn:PageNavigator;
      
      private var _itemListArr:Array = [];
      
      private var _itemDataArr:Array;
      
      private var _curPage:int = 1;
      
      public var exchangeFun:Function;
      
      private var _shopType:String;
      
      private var sweepShopB:Boolean;
      
      public function ShopExchangeUI(param1:String, param2:int = 600, param3:int = 35, param4:Boolean = false)
      {
         super();
         this.sweepShopB = param4;
         this._shopType = param1;
         this.initUI(param2,param3);
      }
      
      private function initUI(param1:int, param2:int) : void
      {
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         this.addChild(_loc3_);
         this.myPoint = new Label("",TextFormatLib.format_verdana_0xffed89_14px);
         this.myPoint.width = 605;
         this.myPoint.autoSize = "center";
         this.addChild(this.myPoint);
         var _loc4_:UISkin = UIManager.getUISkin("honourListBg");
         _loc4_.y = param2 + 2;
         this.addChild(_loc4_);
         this._itemBox = new UIBox();
         this._itemBox.lineMaxChildrenNumber = 3;
         this._itemBox.rowMaxChildrenNumber = 3;
         this._itemBox.lineSpace = 1;
         this._itemBox.rowSpace = 4;
         this.addChild(this._itemBox);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 254;
         this.addChild(this._pageBtn);
         if(this.sweepShopB)
         {
            _loc3_.setSize(param1,30);
            _loc3_.x = int(612 - param1 >> 1) - 5;
            this.myPoint.y = 2;
            _loc4_.setSize(612,295);
            this._itemBox.x = 25;
            this._itemBox.y = param2 + 10;
            this._pageBtn.y = _loc4_.y + _loc4_.height - 35;
         }
         else
         {
            _loc3_.setSize(param1,param2);
            _loc3_.x = 612 - param1 >> 1;
            this.myPoint.y = 4;
            _loc4_.setSize(612,404);
            this._itemBox.x = 12;
            this._itemBox.y = param2 + 10;
            this._pageBtn.y = _loc4_.y + _loc4_.height;
         }
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.freshItemList(this._itemDataArr);
      }
      
      private function onExchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:ExchangeItem = param1.target.parent as ExchangeItem;
         var _loc3_:Point = _loc2_.itemSlot.localToGlobal(new Point(0,0));
         var _loc4_:Object = {
            "exchangeId":_loc2_.exchangeId,
            "point":_loc3_
         };
         this.exchangeFun && this.exchangeFun(_loc4_);
      }
      
      private function freshItemList(param1:Array) : void
      {
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:ExchangeItem = null;
         var _loc9_:ExchangeItem = null;
         while(this._itemBox.numChildren)
         {
            _loc8_ = this._itemBox.removeChildAt(0) as ExchangeItem;
            _loc8_.exchangeBtn.removeEventListener(MouseEvent.CLICK,this.onExchangeHandler);
         }
         this._curPage = this._pageBtn.currentPage;
         var _loc2_:int = int(this._pageBtn.totalPage);
         var _loc3_:int = (this._curPage - 1) * LIST_MAX_NUM;
         var _loc4_:int = this._curPage >= _loc2_ ? int(param1.length) : int(this._curPage * LIST_MAX_NUM);
         var _loc6_:ShopExchangeProxy = AppFacade.instance.retrieveProxy(ShopExchangeProxy.NAME) as ShopExchangeProxy;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1[_loc3_];
            if(this._itemListArr[_loc3_ % LIST_MAX_NUM])
            {
               _loc9_ = this._itemListArr[_loc3_ % LIST_MAX_NUM];
            }
            else
            {
               _loc9_ = new ExchangeItem(this.sweepShopB);
               _loc9_.exchangeBtn.enabled = false;
               this._itemListArr.push(_loc9_);
            }
            _loc9_.setExchangeData(_loc5_.exchangeId,_loc5_.tempId,_loc5_.getNum,_loc5_.integral,_loc5_.lv,_loc5_.prestige,this._shopType,_loc5_.type,_loc5_.needHerointegral);
            if(_loc5_.limitTimes > 0)
            {
               _loc7_ = _loc6_.getItemExchangeTimes(_loc5_.exchangeId);
               if(_loc7_ >= _loc5_.limitTimes)
               {
                  _loc9_.exchangeBtn.enabled = false;
                  _loc9_.exchangeBtn.text = Globalization.getString("activity.105");
               }
               else
               {
                  _loc9_.exchangeBtn.enabled = true;
                  _loc9_.exchangeBtn.text = Globalization.getString("equipmentExchange.5");
               }
            }
            else
            {
               _loc9_.exchangeBtn.enabled = true;
               _loc9_.exchangeBtn.text = Globalization.getString("equipmentExchange.5");
            }
            _loc9_.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchangeHandler);
            this._itemBox.addChild(_loc9_);
            _loc3_++;
         }
      }
      
      public function setShopItem(param1:Array) : void
      {
         if(param1 != null && param1.length != 0)
         {
            this._itemDataArr = param1;
            this._pageBtn.init(this._curPage,Math.ceil(param1.length / LIST_MAX_NUM));
            this.freshItemList(param1);
         }
      }
      
      public function updateExchangeBtnState(param1:int, param2:int) : void
      {
         var _loc4_:ExchangeItem = null;
         var _loc3_:Object = ShopExchangeXmlManager.getExchangeInfoByExchangeId(param1,this._shopType);
         if(_loc3_.limitTimes <= 0)
         {
            return;
         }
         for each(_loc4_ in this._itemListArr)
         {
            if(_loc4_.exchangeId == param1)
            {
               if(param2 >= _loc3_.limitTimes)
               {
                  _loc4_.exchangeBtn.enabled = false;
                  _loc4_.exchangeBtn.text = Globalization.getString("activity.105");
               }
               break;
            }
         }
      }
   }
}

