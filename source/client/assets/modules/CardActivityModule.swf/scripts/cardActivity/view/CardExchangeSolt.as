package cardActivity.view
{
   import cardActivity.event.MyEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.events.PageNavigatorEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.onLineReward.OnLineRewardManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.page.BigPageNavigator;
   import mmo.ui.control.slot.PrizeSlot;
   
   public class CardExchangeSolt extends UISprite
   {
      
      public static const EVENT_EXCHANGE_ITEM:String = "EVENT_EXCHANGE_ITEM";
      
      private var box:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _day:int;
      
      private var _cardID:int;
      
      private var _titleBg:UISkin;
      
      public var _exchangeBtn:Button;
      
      private var _cardName:String;
      
      public var maxNum:int;
      
      public var EXCHANGE_MAX_NUM:int = 6;
      
      public var itemNum:int;
      
      public var mc:MovieClip;
      
      public function CardExchangeSolt()
      {
         super();
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 6;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 8;
         this.box.x = 20;
         this.box.y = 10;
         addChild(this.box);
         this._exchangeBtn = new Button("",TextFormatLib.format_verdana_0xffed89_12px,120,UIManager.getMultiUISkin("card_exchangeBtn"));
         addChild(this._exchangeBtn);
         this._exchangeBtn.x = 442;
         this._exchangeBtn.y = 15;
         this._exchangeBtn.addEventListener(MouseEvent.CLICK,this.exchangeHandler);
         this.mc = AssetManager.getMc("CardActExchangeTip");
         this.mc.x = 540;
         this.mc.y = 355;
         addChild(this.mc);
         this.mc.mouseChildren = false;
         this.mc.mouseEnabled = false;
         this.mc.visible = false;
      }
      
      private function exchangeHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_EXCHANGE_ITEM);
         var _loc3_:Object = new Object();
         _loc3_.id = this._cardID;
         _loc3_.name = this._cardName;
         _loc3_.maxNum = this.maxNum;
         _loc3_.itemNum = this.itemNum;
         _loc2_.obj = _loc3_;
         dispatchEvent(_loc2_);
      }
      
      public function setData(param1:int, param2:Boolean = false) : void
      {
         var prizeId:int = 0;
         var max:int = 0;
         var lv:int = 0;
         var curY:int = 0;
         var index:int = 0;
         var curPage:int = 0;
         var totalPage:int = 0;
         var slot:PrizeSlot = null;
         var cardID:int = param1;
         var isChange:Boolean = param2;
         this._cardID = cardID;
         prizeId = int(XmlManager.card_setXML.children().(@id == _cardID).attribute("prizeId"));
         this.itemNum = OnLineRewardManager.getRewardItemNum(prizeId);
         this._cardName = XmlManager.card_setXML.children().(@id == _cardID).attribute("name");
         max = int(XmlManager.giftPrize[prizeId].attribute("max_prize"));
         this.maxNum = max;
         lv = int(HeroData(MainData.getInstance().groupData.roleModle).level);
         curY = 10;
         this.box.clearAllChild(this.box);
         index = 0;
         if(max > this.EXCHANGE_MAX_NUM)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(338,55,UIManager.getMultiUISkin("littlePrizeLeftArrow"),UIManager.getMultiUISkin("littlePrizeRightArrow"));
               this._horPage.x = 5;
               this._horPage.y = 10;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(max / this.EXCHANGE_MAX_NUM);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            if(isChange)
            {
               this._horPage.currentPage = 1;
            }
            curPage = int(this._horPage.currentPage);
            totalPage = int(this._horPage.totalPage);
            index = (curPage - 1) * this.EXCHANGE_MAX_NUM;
            max = curPage == totalPage ? max : int(curPage * this.EXCHANGE_MAX_NUM);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         while(index < max)
         {
            slot = new PrizeSlot();
            slot.setData(prizeId,index + 1,lv);
            this.box.addChild(slot);
            index++;
         }
         isChange = false;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this._cardID);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

