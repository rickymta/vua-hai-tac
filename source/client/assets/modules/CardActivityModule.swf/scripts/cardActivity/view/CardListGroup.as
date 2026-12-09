package cardActivity.view
{
   import cardActivity.event.MyEvent;
   import cardActivity.view.ui.CardListBtn;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.xmlParsers.cardActivity.CardActivityActManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import util.Globalization;
   
   public class CardListGroup extends UISprite
   {
      
      public static const MAX_LIST_NUM:int = 5;
      
      public static const EVENT_CHANGE_VALUE:String = "EVENT_CHANGE_VALUE";
      
      private var cardListBg:UISkin;
      
      private var _cardListContainer:Sprite;
      
      private var _pageBtn:PageNavigator;
      
      private var _cardListInfoArr:Array = [];
      
      private var _curPage:int = 1;
      
      private var _cardListUIArr:Array = [];
      
      private var _cardListTitle:Label;
      
      private var setectType:String;
      
      private var curCardListBtn:CardListBtn;
      
      private var changeClickArr:Array = [];
      
      private var cardIdArr:Array;
      
      public var cardMaxNum:int;
      
      public var ownCardNum:int;
      
      private var curClickCardId:int;
      
      public function CardListGroup()
      {
         super();
         this.cardListBg = UIManager.getUISkin("pane_bg");
         this.cardListBg.width = 150;
         this.cardListBg.height = 320;
         addChild(this.cardListBg);
         this._cardListTitle = new Label(Globalization.getString("cardActivityAct.5"),TextFormatLib.format_0xebce82_12px,null,true);
         this._cardListTitle.y = 2;
         this._cardListTitle.autoSize = "center";
         this._cardListTitle.width = 150;
         this.addChild(this._cardListTitle);
         this._cardListContainer = new Sprite();
         this._cardListContainer.x = 16;
         this._cardListContainer.y = 35;
         addChild(this._cardListContainer);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 20;
         this._pageBtn.y = 280;
         addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.initCardListArr();
      }
      
      private function initCardListArr() : void
      {
         var name:String = null;
         var id:int = 0;
         var obj:Object = null;
         var cardIdStr:String = CardActivityActManager.getInstance().getCardId();
         var cardIdArr:Array = cardIdStr.split("|");
         var i:int = 0;
         while(i < cardIdArr.length)
         {
            name = XmlManager.card_setXML.children().(@id == int(cardIdArr[i])).attribute("name");
            id = int(XmlManager.card_setXML.children().(@id == int(cardIdArr[i])).attribute("id"));
            obj = {
               "id":id,
               "name":name
            };
            this._cardListInfoArr.push(obj);
            i++;
         }
         this.setCopyListNum(this._cardListInfoArr);
         this.updateListData(this._cardListInfoArr);
      }
      
      public function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this._cardListInfoArr);
      }
      
      public function setCardCurData(param1:int) : void
      {
         this.curClickCardId = param1;
         this.setectType = this._cardListInfoArr[this.curClickCardId].name;
         this.setSelListUI(this._cardListUIArr[this.curClickCardId]);
      }
      
      private function updateListData(param1:Array) : void
      {
         var listLen:int;
         var maxPage:int;
         var maxNum:int;
         var i:int = 0;
         var cardListInfo:Object = null;
         var cardStr:String = null;
         var n:int = 0;
         var listUI:CardListBtn = null;
         var cardNums:int = 0;
         var cardsListArr:Array = param1;
         while(this._cardListContainer.numChildren > 0)
         {
            this._cardListContainer.removeChildAt(0);
         }
         listLen = int(cardsListArr.length);
         this._curPage = this._pageBtn.currentPage;
         maxPage = Math.ceil(listLen / CardListGroup.MAX_LIST_NUM);
         this._pageBtn.init(this._curPage,Math.ceil(listLen / 5));
         maxNum = this._curPage < maxPage ? int(this._curPage * CardListGroup.MAX_LIST_NUM) : listLen;
         i = (this._curPage - 1) * CardListGroup.MAX_LIST_NUM;
         while(i < maxNum)
         {
            this.ownCardNum = 0;
            if(cardsListArr != null && cardsListArr.length != 0)
            {
               cardListInfo = cardsListArr[i];
               cardStr = XmlManager.card_setXML.children().(@id == cardListInfo.id).attribute("cardId");
               this.cardMaxNum = int(XmlManager.card_setXML.children().(@id == cardListInfo.id).attribute("card_prize"));
               this.cardIdArr = cardStr.split("|");
               n = 0;
               while(n < this.cardIdArr.length)
               {
                  cardNums = int(MainData.getInstance().bagData.getNumItemByItemTemplate(this.cardIdArr[n]));
                  if(cardNums > 0)
                  {
                     this.ownCardNum += 1;
                  }
                  n++;
               }
               listUI = new CardListBtn("",UIManager.getMultiUISkin("button_prize"),cardsListArr[i].name);
               listUI.text = cardsListArr[i].name;
               listUI._NumTxtLb.text = "(" + this.ownCardNum + "/" + this.cardMaxNum + ")";
               listUI.offsetY = 3;
               listUI.normalTextFormat = listUI.checkTextFormat = TextFormatLib.format_0xFFED89_12px;
               listUI.y = int(i % CardListGroup.MAX_LIST_NUM) * 40;
               listUI.cardId = cardListInfo.id;
               listUI.x = -10;
               listUI.cardName = cardsListArr[i].name;
               this._cardListContainer.addChild(listUI);
               listUI.addEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this.changeClickArr.push(listUI);
               if(this.setectType == cardsListArr[i].name)
               {
                  listUI.isCheck = true;
               }
               else
               {
                  listUI.isCheck = false;
               }
            }
            i++;
         }
      }
      
      public function setCopyListNum(param1:Array) : void
      {
         var _loc4_:CardListBtn = null;
         if(this._cardListUIArr.length == CardListGroup.MAX_LIST_NUM)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc3_ >= CardListGroup.MAX_LIST_NUM)
            {
               return;
            }
            _loc4_ = this._cardListUIArr[_loc3_] == null ? new CardListBtn("",UIManager.getMultiUISkin("button_prize")) : this._cardListUIArr[_loc3_];
            this._cardListUIArr[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      private function setSelListUI(param1:CardListBtn) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this.changeClickArr.length)
         {
            if(this.setectType == this.changeClickArr[_loc2_].cardName)
            {
               this.changeClickArr[_loc2_].isCheck = true;
            }
            else
            {
               this.changeClickArr[_loc2_].isCheck = false;
            }
            _loc2_++;
         }
      }
      
      private function listSelectHandler(param1:MouseEvent) : void
      {
         if(this.setectType == param1.target.cardName)
         {
            return;
         }
         var _loc2_:MyEvent = new MyEvent(EVENT_CHANGE_VALUE);
         _loc2_.obj = param1.target;
         this.dispatchEvent(_loc2_);
         this.setectType = param1.target.cardName;
         this.setSelListUI(param1.target as CardListBtn);
      }
   }
}

