package cardActivity.view
{
   import cardActivity.event.MyEvent;
   import cardActivity.view.ui.CardUI;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.BigPageNavigator;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CardShowGroup extends UISprite
   {
      
      public static const EVENT_ADD_CARD:String = "EVENT_ADD_CARD";
      
      private var _titleBg:UISkin;
      
      private var box:UIBox;
      
      private var _horPage:BigPageNavigator;
      
      private var _cardID:int;
      
      public var _curIndexText:Label;
      
      private var _cardContentSp:Sprite;
      
      public function CardShowGroup()
      {
         super();
         this.box = new UIBox();
         this.box.leftSpace = 0;
         this.box.topSpace = 4;
         this.box.lineMaxChildrenNumber = 6;
         this.box.rowMaxChildrenNumber = 1;
         this.box.rowSpace = 3;
         this.box.x = 20;
         this.box.y = 10;
         this._cardContentSp = new Sprite();
         addChild(this._cardContentSp);
         this._cardContentSp.x = 20;
         this._cardContentSp.y = 10;
         this._curIndexText = new Label("",TextFormatLib.format_0xFFB932_12px_songti);
         addChild(this._curIndexText);
         this._curIndexText.x = 275;
         this._curIndexText.y = 180;
      }
      
      public function setData(param1:int, param2:Boolean = false) : void
      {
         var cardStr:String = null;
         var cardArr:Array = null;
         var max:int = 0;
         var lv:int = 0;
         var index:int = 0;
         var curPage:int = 0;
         var totalPage:int = 0;
         var cardSlot:CardUI = null;
         var cardId:int = 0;
         var cardID:int = param1;
         var changeCard:Boolean = param2;
         this._cardID = cardID;
         cardStr = XmlManager.card_setXML.children().(@id == _cardID).attribute("cardId");
         cardArr = cardStr.split("|");
         max = int(XmlManager.card_setXML.children().(@id == _cardID).attribute("card_prize"));
         lv = int(MainData.getInstance().groupData.roleModle.level);
         this.box.clearAllChild(this.box);
         while(this._cardContentSp.numChildren > 0)
         {
            this._cardContentSp.removeChildAt(0);
         }
         index = 0;
         if(max > 6)
         {
            if(!this._horPage)
            {
               this._horPage = new BigPageNavigator(632,55,UIManager.getMultiUISkin("prizeLeftArrow"),UIManager.getMultiUISkin("prizeRightArrow"));
               this._horPage.x = 5;
               this._horPage.y = 30;
               this.addChild(this._horPage);
               this._horPage.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
               this._horPage.totalPage = Math.ceil(max / 6);
            }
            if(this._horPage)
            {
               this._horPage.visible = true;
            }
            if(changeCard)
            {
               this._horPage.currentPage = 1;
            }
            curPage = int(this._horPage.currentPage);
            totalPage = int(this._horPage.totalPage);
            index = (curPage - 1) * 6;
            max = curPage == totalPage ? max : int(curPage * 6);
         }
         else if(this._horPage)
         {
            this._horPage.visible = false;
         }
         while(index < max)
         {
            cardSlot = new CardUI();
            cardId = int(cardArr[index]);
            cardSlot.setData(cardId,this._cardID,index);
            cardSlot._cardButton.addEventListener(MouseEvent.CLICK,this.onAddCardHandler);
            cardSlot.x = int(index % 6) * 105;
            this._cardContentSp.addChild(cardSlot);
            index++;
         }
         if(curPage == 0)
         {
            curPage = 1;
         }
         this._curIndexText.htmlText = StringUtil.substitute(Globalization.getString("cardActivityAct.6"),curPage);
      }
      
      public function onAddCardHandler(param1:MouseEvent) : void
      {
         var _loc2_:MyEvent = new MyEvent(EVENT_ADD_CARD);
         var _loc3_:Object = new Object();
         _loc3_.bigCardId = this._cardID;
         _loc3_.obj = param1.target.parent;
         _loc2_.obj = _loc3_;
         if(_loc3_.obj._cardNum.text != "0")
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.14"),
               "textFormat":TextFormatLib.format_0xFFFFFF_12px
            });
            return;
         }
         this.dispatchEvent(_loc2_);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.setData(this._cardID,false);
      }
      
      override public function get height() : Number
      {
         return 48;
      }
   }
}

