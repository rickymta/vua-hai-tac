package cardLucky.view.ui
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.proxy.CardLuckyProxy;
   import cardLucky.view.mc.BetCardBase;
   import cardLucky.view.mc.BetCardItem;
   import cardLucky.view.mc.DragIcon;
   import cardLucky.view.mc.FillBetCardItem;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CardListMc extends Sprite
   {
      
      private static const CARD_MAX_NUM:int = 10;
      
      private static const CAN_ASSEMBLY_NUM:int = 3;
      
      private var _cardSelectLayer:Sprite;
      
      private var _cardNameLabel:Label;
      
      private var _cardUIBox:UIBox;
      
      private var _cardArr:Array = [];
      
      private var _selectBetItem:BetCardItem;
      
      private var _showBetItemArr:Array = [];
      
      public function CardListMc()
      {
         super();
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc7_:DragIcon = null;
         var _loc8_:FillBetCardItem = null;
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(365,450);
         this.addChild(_loc1_);
         this._cardSelectLayer = new Sprite();
         this.addChild(this._cardSelectLayer);
         this._cardNameLabel = new Label("",TextFormatLib.format_0xffb932_12px_center);
         this._cardNameLabel.y = 1;
         this._cardNameLabel.width = 365;
         this._cardNameLabel.autoSize = "center";
         this._cardSelectLayer.addChild(this._cardNameLabel);
         var _loc2_:Label = new Label("",TextFormatLib.format_0x00FF00_12px);
         _loc2_.y = 22;
         _loc2_.width = 356;
         _loc2_.autoSize = "center";
         _loc2_.htmlText = StringUtil.substitute(Globalization.getString("cardLucky.45"),BetCardBase.CARD_SEL_NUM_MAX);
         this._cardSelectLayer.addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc3_.setSize(352,57);
         _loc3_.x = 4;
         _loc3_.y = 41;
         this._cardSelectLayer.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc4_.setSize(352,57);
         _loc4_.x = 4;
         _loc4_.y = 100;
         this._cardSelectLayer.addChild(_loc4_);
         this._cardUIBox = new UIBox();
         this._cardUIBox.x = 36;
         this._cardUIBox.y = 45;
         this._cardUIBox.lineMaxChildrenNumber = CARD_MAX_NUM / 2;
         this._cardUIBox.rowMaxChildrenNumber = 2;
         this._cardUIBox.rowSpace = 8;
         this._cardUIBox.lineSpace = 10;
         this._cardSelectLayer.addChild(this._cardUIBox);
         var _loc5_:int = 0;
         while(_loc5_ < CARD_MAX_NUM)
         {
            _loc7_ = new DragIcon();
            _loc7_.id = _loc5_ + 1;
            _loc7_.enableMouseOver(true);
            _loc7_.dealDropFun = this.dealDropHandler;
            this._cardArr.push(_loc7_);
            this._cardUIBox.addChild(_loc7_);
            _loc5_++;
         }
         this._selectBetItem = new BetCardItem();
         this._selectBetItem.x = 12;
         this._selectBetItem.y = 162;
         this.addChild(this._selectBetItem);
         var _loc6_:UISkin = UIManager.getUISkin("betAlready");
         _loc6_.x = 12;
         _loc6_.y = 224;
         this.addChild(_loc6_);
         _loc5_ = 0;
         while(_loc5_ < CAN_ASSEMBLY_NUM)
         {
            _loc8_ = new FillBetCardItem();
            _loc8_.x = 12;
            _loc8_.y = 246 + _loc5_ * 66;
            _loc8_.assemIndex = _loc5_ + 1;
            this.addChild(_loc8_);
            this._showBetItemArr.push(_loc8_);
            _loc5_++;
         }
      }
      
      private function dealDropHandler(param1:DragIcon, param2:DragIcon) : void
      {
         if(this._cardArr.indexOf(param1) != -1)
         {
            return;
         }
         param1.id = 0;
         param1.setData(null,true,true);
      }
      
      private function getFillBetItemById(param1:int) : FillBetCardItem
      {
         var _loc2_:FillBetCardItem = null;
         for each(_loc2_ in this._showBetItemArr)
         {
            if(_loc2_.assemIndex == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
      
      public function setCardListInfo(param1:int, param2:Array, param3:Array) : void
      {
         var xml:XML = null;
         var i:int = 0;
         var len:int = 0;
         var nextAssemIndex:int = 0;
         var curState:String = null;
         var j:int = 0;
         var cardIcon:DragIcon = null;
         var iconUrl:String = null;
         var fillBetItem:FillBetCardItem = null;
         var assemCardInfo:Array = null;
         var betItem:FillBetCardItem = null;
         var cardsId:Array = null;
         var rank:int = 0;
         var cardSuitId:int = param1;
         var assemCardArr:Array = param2;
         var lastWinCard:Array = param3;
         xml = XmlManager.getXml("cardguess_series").children().(@id == cardSuitId)[0];
         if(!xml)
         {
            return;
         }
         this._cardNameLabel.text = xml.@name;
         i = 0;
         while(i < CARD_MAX_NUM)
         {
            cardIcon = this._cardArr[i];
            iconUrl = "bitmaps/" + xml.attribute("card_" + (i + 1));
            cardIcon.setData(iconUrl,true);
            i++;
         }
         if(!assemCardArr)
         {
            this._selectBetItem.clearCard();
            i = 0;
            while(i < CAN_ASSEMBLY_NUM)
            {
               fillBetItem = this._showBetItemArr[i];
               fillBetItem.clearCard();
               i++;
            }
            return;
         }
         len = int(assemCardArr.length);
         nextAssemIndex = 0;
         curState = CardLuckyManager.getCurState();
         j = 0;
         while(j < len)
         {
            assemCardInfo = assemCardArr[j];
            betItem = this.getFillBetItemById(assemCardInfo[0]);
            if(betItem)
            {
               cardsId = String(assemCardInfo[1]).split(",");
               if(curState == CardLuckyManager.OPEN_PRIZE_STATE)
               {
                  rank = CardLuckyManager.getRank(lastWinCard,cardsId);
                  betItem.setBetCardIcon(cardSuitId,cardsId,assemCardInfo[2],rank);
               }
               else
               {
                  betItem.setBetCardIcon(cardSuitId,cardsId,assemCardInfo[2]);
               }
               nextAssemIndex = assemCardInfo[0] > nextAssemIndex ? int(assemCardInfo[0]) : nextAssemIndex;
            }
            j++;
         }
         nextAssemIndex++;
         nextAssemIndex = nextAssemIndex >= BetCardBase.CARD_SEL_NUM_MAX ? BetCardBase.CARD_SEL_NUM_MAX : nextAssemIndex;
         this._selectBetItem.nextAssemIndex = nextAssemIndex;
         if(len == CardLuckyManager.ASSEM_INDEX.length)
         {
            this._selectBetItem.isAssemFull = true;
         }
      }
      
      public function updateAssemCardById(param1:int, param2:Array, param3:int) : void
      {
         var _loc6_:FillBetCardItem = null;
         var _loc4_:FillBetCardItem = this.getFillBetItemById(param1);
         if(!_loc4_)
         {
            return;
         }
         var _loc5_:Boolean = _loc4_.isBet;
         _loc4_.setBetCardIcon(CardLuckyProxy.curCardSuitId,param2,param3);
         if(_loc5_)
         {
            return;
         }
         for each(_loc6_ in this._showBetItemArr)
         {
            if(!_loc6_.isBet)
            {
               this._selectBetItem.isAssemFull = false;
               this._selectBetItem.nextAssemIndex = _loc6_.assemIndex;
               return;
            }
         }
         this._selectBetItem.isAssemFull = true;
         this._selectBetItem.nextAssemIndex = BetCardBase.CARD_SEL_NUM_MAX;
      }
      
      public function setRank(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:FillBetCardItem = null;
         for(_loc2_ in param1)
         {
            for each(_loc3_ in this._showBetItemArr)
            {
               if(_loc3_.assemIndex == int(_loc2_))
               {
                  _loc3_.setRankImg(param1[_loc2_]);
                  break;
               }
            }
         }
      }
   }
}

