package game.modules.equipmentExchange
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.equipmentExchange.event.ExchangeEvent;
   import game.xmlParsers.exchange.IntegralExchangeManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class ExchangeUI extends UISprite
   {
      
      public static const LIST_MAX_NUM:int = 12;
      
      public static const CONFIRM_EVENT:String = "ExchangeConfirm";
      
      private var _topContainer:Sprite;
      
      private var _topBg:UISkin;
      
      private var _logo:UISkin;
      
      private var _integralItemContainer:Sprite;
      
      private var _split:UISkin;
      
      private var _redStarLabel:Label;
      
      private var _redStarValue:Label;
      
      private var _redStar:UISkin;
      
      private var _purpleStarLabel:Label;
      
      private var _purpleStarValue:Label;
      
      private var _purpleStar:UISkin;
      
      private var _tipsLabel:Label;
      
      private var _bottomContainer:Sprite;
      
      private var _bottomBg:UISkin;
      
      private var _itemBox:UIBox;
      
      private var _pageBtn:PageNavigator;
      
      private var _confirmBtn:Button;
      
      private var _exchangeType:String;
      
      private var _itemListArr:Array = [];
      
      private var _itemDataArr:Array;
      
      private var _curPage:int = 1;
      
      public function ExchangeUI(param1:String = "treasure")
      {
         var _loc2_:Array = null;
         super();
         this._exchangeType = param1;
         this._topContainer = new Sprite();
         this.addChild(this._topContainer);
         this._topBg = UIManager.getUISkin("pane_bg_light");
         this._topContainer.addChild(this._topBg);
         this._integralItemContainer = new Sprite();
         this._integralItemContainer.y = 6;
         this._topContainer.addChild(this._integralItemContainer);
         this._split = UIManager.getUISkin("line2");
         this._split.x = 4;
         this._split.width = 618;
         this._topContainer.addChild(this._split);
         this._redStarLabel = new Label(Globalization.getString("equipmentExchange.1"),TextFormatLib.format_verdana_0xffed89_12px);
         this._redStarLabel.x = 138;
         this._topContainer.addChild(this._redStarLabel);
         this._redStarValue = new Label("",TextFormatLib.format_verdana_0x00FF00_14px);
         this._redStarValue.x = this._redStarLabel.x + this._redStarLabel.width;
         this._topContainer.addChild(this._redStarValue);
         this._redStar = UIManager.getUISkin("redStar");
         this._topContainer.addChild(this._redStar);
         this._purpleStarLabel = new Label(Globalization.getString("equipmentExchange.2"),TextFormatLib.format_verdana_0xffed89_12px);
         this._purpleStarLabel.x = 342;
         this._topContainer.addChild(this._purpleStarLabel);
         this._purpleStarValue = new Label("",TextFormatLib.format_verdana_0x00FF00_14px);
         this._purpleStarValue.x = this._purpleStarLabel.x + this._purpleStarLabel.width;
         this._topContainer.addChild(this._purpleStarValue);
         this._purpleStar = UIManager.getUISkin("purpleStar");
         this._topContainer.addChild(this._purpleStar);
         this._tipsLabel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._tipsLabel.x = 165;
         this._topContainer.addChild(this._tipsLabel);
         this._bottomContainer = new Sprite();
         this.addChild(this._bottomContainer);
         this._bottomBg = UIManager.getUISkin("group_bg");
         this._bottomBg.setSize(618,280);
         this._bottomBg.x = 4;
         this._bottomContainer.addChild(this._bottomBg);
         this._itemBox = new UIBox();
         this._itemBox.x = 16;
         this._itemBox.y = 12;
         this._itemBox.lineMaxChildrenNumber = 4;
         this._itemBox.rowMaxChildrenNumber = 3;
         this._itemBox.lineSpace = 10;
         this._itemBox.rowSpace = 10;
         this._bottomContainer.addChild(this._itemBox);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 625 - this._pageBtn.width >> 1;
         this._pageBtn.y = 248;
         this._bottomContainer.addChild(this._pageBtn);
         this._confirmBtn = new Button(Globalization.getString("Gl.161"),null,76,UIManager.getMultiUISkin("button_big"));
         this._confirmBtn.x = 625 - this._confirmBtn.width >> 1;
         this.addChild(this._confirmBtn);
         this._confirmBtn.addEventListener(MouseEvent.CLICK,this.onClickConfirmBtn);
         if(param1 == "treasure")
         {
            this._topBg.setSize(625,150);
            this._integralItemContainer.x = 60;
            this._split.y = 92;
            this._redStarLabel.y = 98;
            this._purpleStarLabel.y = 98;
            this._tipsLabel.text = Globalization.getString("equipmentExchange.3");
            this._tipsLabel.y = 120;
            this._bottomContainer.y = 150;
            this._confirmBtn.y = 436;
            this.initUI(IntegralExchangeManager.instance.getIntegralList("treasure"));
            this.setExchangeItemData(IntegralExchangeManager.instance.getExchangeItem("treasure"));
         }
         else if(param1 == "smelt")
         {
            this._topBg.setSize(625,140);
            this._split.y = 70;
            this._redStarLabel.y = 82;
            this._purpleStarLabel.y = 82;
            this._tipsLabel.text = Globalization.getString("equipmentExchange.4");
            this._tipsLabel.y = 108;
            this._bottomContainer.y = 145;
            this._confirmBtn.y = 428;
            _loc2_ = IntegralExchangeManager.instance.getIntegralList("smelt");
            this.initUI(_loc2_);
            this._integralItemContainer.x = (625 - (_loc2_.length * 90 - 30)) / 2;
            this.setExchangeItemData(IntegralExchangeManager.instance.getExchangeItem("smelt"));
         }
         this._redStarValue.y = this._redStarLabel.y;
         this._redStar.y = this._redStarValue.y;
         this._purpleStarValue.y = this._purpleStarLabel.y;
         this._purpleStar.y = this._purpleStarValue.y;
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onClickConfirmBtn(param1:MouseEvent) : void
      {
         this.dispatchEvent(new Event(ExchangeUI.CONFIRM_EVENT));
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.freshItemList(this._itemDataArr);
      }
      
      private function initUI(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:TreasureIntegralItemUI = null;
         var _loc6_:SmeltIntegralItemUI = null;
         if(param1 != null && param1.length != 0)
         {
            _loc2_ = int(param1.length);
            _loc4_ = 0;
            while(_loc4_ < _loc2_)
            {
               _loc3_ = param1[_loc4_];
               if(this._exchangeType == "treasure")
               {
                  _loc5_ = new TreasureIntegralItemUI(_loc3_.iconIndex,_loc3_.redIntegral,_loc3_.purpleIntegral);
                  _loc5_.x = _loc4_ * 140;
                  this._integralItemContainer.addChild(_loc5_);
               }
               else if(this._exchangeType == "smelt")
               {
                  _loc6_ = new SmeltIntegralItemUI(_loc3_.iconIndex,_loc3_.integralType,_loc3_.integral);
                  _loc6_.x = _loc4_ * 90;
                  this._integralItemContainer.addChild(_loc6_);
               }
               _loc4_++;
            }
         }
      }
      
      public function setData(param1:int, param2:int) : void
      {
         this._redStarValue.text = param1.toString();
         this._purpleStarValue.text = param2.toString();
         this._redStar.x = this._redStarValue.x + this._redStarValue.width;
         this._purpleStar.x = this._purpleStarValue.x + this._purpleStarValue.width;
      }
      
      private function setExchangeItemData(param1:Array) : void
      {
         if(param1 != null && param1.length != 0)
         {
            this._itemDataArr = param1;
            this._pageBtn.init(this._curPage,Math.ceil(param1.length / LIST_MAX_NUM));
            this.freshItemList(param1);
         }
      }
      
      private function freshItemList(param1:Array) : void
      {
         var _loc5_:Object = null;
         var _loc6_:ItemListUI = null;
         var _loc7_:ItemListUI = null;
         while(this._itemBox.numChildren)
         {
            _loc6_ = this._itemBox.removeChildAt(0) as ItemListUI;
            _loc6_.exchangeBtn.removeEventListener(MouseEvent.CLICK,this.onExchangeHandler);
         }
         this._curPage = this._pageBtn.currentPage;
         var _loc2_:int = int(this._pageBtn.totalPage);
         var _loc3_:int = (this._curPage - 1) * LIST_MAX_NUM;
         var _loc4_:int = this._curPage >= _loc2_ ? int(param1.length) : int(this._curPage * LIST_MAX_NUM);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = param1[_loc3_];
            if(this._itemListArr[_loc3_ % LIST_MAX_NUM])
            {
               _loc7_ = this._itemListArr[_loc3_ % LIST_MAX_NUM];
            }
            else
            {
               _loc7_ = new ItemListUI();
               this._itemListArr.push(_loc7_);
            }
            _loc7_.setData(_loc5_.tempId,_loc5_.integral,_loc5_.integralType);
            this._itemBox.addChild(_loc7_);
            _loc7_.exchangeBtn.addEventListener(MouseEvent.CLICK,this.onExchangeHandler);
            _loc3_++;
         }
      }
      
      private function onExchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:ItemListUI = param1.target.parent.parent;
         var _loc3_:Point = _loc2_.slot.localToGlobal(new Point(0,0));
         this.dispatchEvent(new ExchangeEvent(ExchangeEvent.EQUIPMENT_EXCHANGE,_loc2_.temId,_loc3_));
      }
   }
}

