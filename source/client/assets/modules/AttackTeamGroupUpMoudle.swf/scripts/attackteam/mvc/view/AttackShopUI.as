package attackteam.mvc.view
{
   import attackteam.mvc.proxy.AttackGetPrizeProxy;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.mvc.AppFacade;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class AttackShopUI extends UISprite
   {
      
      public static const LIST_MAX_NUM:int = 9;
      
      private var _itemBox:UIBox;
      
      private var _pageBtn:PageNavigator;
      
      private var _itemDataArr:Array;
      
      private var _curPage:int = 1;
      
      private var _itemListArr:Array = [];
      
      public var exchangeFun:Function;
      
      public function AttackShopUI()
      {
         super();
         this._itemBox = new UIBox();
         this._itemBox.x = 12;
         this._itemBox.y = 40;
         this._itemBox.lineMaxChildrenNumber = 3;
         this._itemBox.rowMaxChildrenNumber = 3;
         this._itemBox.lineSpace = 1;
         this._itemBox.rowSpace = 4;
         this.addChild(this._itemBox);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 244;
         this._pageBtn.y = 432;
         this.addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.freshItemList(this._itemDataArr);
      }
      
      private function freshItemList(param1:Array) : void
      {
         var _loc5_:Object = null;
         var _loc7_:int = 0;
         var _loc8_:PrizeExchangeItem = null;
         var _loc9_:PrizeExchangeItem = null;
         while(this._itemBox.numChildren)
         {
            _loc8_ = this._itemBox.removeChildAt(0) as PrizeExchangeItem;
            _loc8_.exchangeBtn.removeEventListener(MouseEvent.CLICK,this.onExchangeHandler);
         }
         this._curPage = this._pageBtn.currentPage;
         var _loc2_:int = int(this._pageBtn.totalPage);
         var _loc3_:int = (this._curPage - 1) * LIST_MAX_NUM;
         var _loc4_:int = this._curPage >= _loc2_ ? int(param1.length) : int(this._curPage * LIST_MAX_NUM);
         var _loc6_:AttackGetPrizeProxy = AppFacade.instance.retrieveProxy(AttackGetPrizeProxy.NAME) as AttackGetPrizeProxy;
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1[_loc3_];
            if(this._itemListArr[_loc3_ % LIST_MAX_NUM])
            {
               _loc9_ = this._itemListArr[_loc3_ % LIST_MAX_NUM];
            }
            else
            {
               _loc9_ = new PrizeExchangeItem();
               this._itemListArr.push(_loc9_);
            }
            _loc9_.setExchangeData(_loc5_.exchangeId,_loc5_.tempId,_loc5_.getNum,_loc5_.integral,_loc5_.lv,_loc5_.prestige);
            this._itemBox.addChild(_loc9_);
            _loc9_.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchangeHandler);
            if(_loc5_.getNum > 0)
            {
               _loc7_ = _loc6_.getNum(_loc5_.exchangeId);
               if(_loc7_ >= _loc5_.getNum)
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
      
      private function onExchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:PrizeExchangeItem = param1.target.parent as PrizeExchangeItem;
         var _loc3_:Point = _loc2_.itemSlot.localToGlobal(new Point(0,0));
         var _loc4_:Object = {
            "exchangeId":_loc2_.exchangeId,
            "point":_loc3_
         };
         this.exchangeFun && this.exchangeFun(_loc4_);
      }
      
      public function setHonourShopItem(param1:Array) : void
      {
         if(param1 != null && param1.length != 0)
         {
            this._itemDataArr = param1;
            this._pageBtn.init(this._curPage,Math.ceil(param1.length / LIST_MAX_NUM));
            this.freshItemList(param1);
         }
      }
   }
}

