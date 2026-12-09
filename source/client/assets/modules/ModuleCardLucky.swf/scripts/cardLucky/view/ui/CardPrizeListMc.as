package cardLucky.view.ui
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.view.mc.CardPrizeItem;
   import cardLucky.view.mc.DragIcon;
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.filters.BlurFilter;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.scrollPane.ScrollPane;
   
   public class CardPrizeListMc extends Sprite
   {
      
      private static const PRIZE_MAX:int = 5;
      
      private static const OPEN_PRIZE_NUM:int = 3;
      
      private var _openPrizeLayer:Sprite;
      
      private var _openPrizeTitle:Bitmap;
      
      private var _prizeUIBox:UIBox;
      
      private var _prizeCardArr:Array = [];
      
      private var _winEffectArr:Array = [];
      
      private var _winCardArr:Array;
      
      private var _prizeScroll:ScrollPane;
      
      private var _showPrizeLayer:Sprite;
      
      private var _prizeItemArr:Array = [];
      
      public var openPrizeHandler:Function;
      
      private var _curPlayIndex:int = 0;
      
      private var _curXml:XML;
      
      public function CardPrizeListMc()
      {
         super();
         this._openPrizeLayer = new Sprite();
         this.addChild(this._openPrizeLayer);
         this._prizeScroll = new ScrollPane(398,172);
         this._prizeScroll.y = 106;
         this.addChild(this._prizeScroll);
         this._showPrizeLayer = new Sprite();
         this._prizeScroll.addToPane(this._showPrizeLayer);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc3_:DragIcon = null;
         var _loc4_:MovieClip = null;
         var _loc5_:int = 0;
         var _loc6_:Icon = null;
         var _loc7_:CardPrizeItem = null;
         this._openPrizeTitle = new Bitmap();
         this._openPrizeTitle.x = 160;
         this._openPrizeTitle.y = 8;
         this._openPrizeLayer.addChild(this._openPrizeTitle);
         this._prizeUIBox = new UIBox();
         this._prizeUIBox.x = 102;
         this._prizeUIBox.y = 44;
         this._prizeUIBox.lineMaxChildrenNumber = OPEN_PRIZE_NUM;
         this._prizeUIBox.rowMaxChildrenNumber = 1;
         this._prizeUIBox.rowSpace = 25;
         this._prizeUIBox.lineSpace = 2;
         this._openPrizeLayer.addChild(this._prizeUIBox);
         var _loc1_:BlurFilter = new BlurFilter(0,10);
         var _loc2_:int = 0;
         while(_loc2_ < OPEN_PRIZE_NUM)
         {
            _loc3_ = new DragIcon(UIManager.getUISkin("weizhi_equip"));
            this._prizeUIBox.addChild(_loc3_);
            this._prizeCardArr.push(_loc3_);
            _loc4_ = AssetManager.getMc("WinShuck");
            _loc4_.stop();
            this._winEffectArr.push(_loc4_);
            _loc4_.x = 102 + _loc2_ * 73;
            _loc4_.y = 44;
            _loc5_ = 0;
            while(_loc5_ < 20)
            {
               _loc6_ = new Icon();
               _loc6_.y = _loc5_ * 48;
               _loc6_.filters = [_loc1_];
               _loc4_.ring.addChild(_loc6_);
               _loc5_++;
            }
            _loc4_.addEventListener(Event.COMPLETE,this.onEffectComplete);
            _loc2_++;
         }
         _loc2_ = 0;
         while(_loc2_ < PRIZE_MAX)
         {
            _loc7_ = new CardPrizeItem(_loc2_);
            this._prizeItemArr.push(_loc7_);
            _loc7_.y = _loc2_ * 62;
            this._showPrizeLayer.addChild(_loc7_);
            _loc2_++;
         }
      }
      
      private function onEffectComplete(param1:Event) : void
      {
         var _loc2_:MovieClip = this._winEffectArr[this._curPlayIndex];
         _loc2_.parent && _loc2_.parent.removeChild(_loc2_);
         var _loc3_:String = "bitmaps/" + this._curXml.attribute("card_" + this._winCardArr[this._curPlayIndex]);
         var _loc4_:DragIcon = this._prizeCardArr[this._curPlayIndex];
         _loc4_.setData(_loc3_);
         ++this._curPlayIndex;
         if(this._curPlayIndex >= OPEN_PRIZE_NUM)
         {
            this._curPlayIndex = 0;
            this._curXml = null;
            this.openPrizeHandler && this.openPrizeHandler();
            return;
         }
         this._winEffectArr[this._curPlayIndex].gotoAndPlay(1);
         this.addChild(this._winEffectArr[this._curPlayIndex]);
      }
      
      public function setWinCards(param1:Array) : void
      {
         var curState:String;
         var len:int = 0;
         var i:int = 0;
         var cardIcon:DragIcon = null;
         var effect:MovieClip = null;
         var iconLen:int = 0;
         var j:int = 0;
         var index:int = 0;
         var icon:Icon = null;
         var iconUrl:String = null;
         var cardArr:Array = param1;
         var preSuitId:int = CardLuckyManager.getPreCardSuitId();
         if(preSuitId == -1)
         {
            return;
         }
         curState = CardLuckyManager.getCurState();
         if(curState == CardLuckyManager.OPEN_PRIZE_STATE)
         {
            this._openPrizeTitle.bitmapData = AssetManager.getImgData("prizeAreaTitle");
         }
         else
         {
            this._openPrizeTitle.bitmapData = AssetManager.getImgData("preTitle");
         }
         if(cardArr != null && cardArr.length != 0)
         {
            this._winCardArr = cardArr;
            this._curXml = XmlManager.getXml("cardguess_series").children().(@id == preSuitId)[0];
            len = int(cardArr.length);
            i = 0;
            while(i < len)
            {
               cardIcon = this._prizeCardArr[i];
               cardIcon.setData(null);
               effect = this._winEffectArr[i];
               iconLen = int(effect.ring.numChildren);
               j = 0;
               while(j < iconLen)
               {
                  index = int(Math.random() * 10);
                  index = index == 0 ? 1 : index;
                  icon = effect.ring.getChildAt(j);
                  iconUrl = "bitmaps/" + this._curXml.attribute("card_" + index);
                  icon.setData(iconUrl);
                  j++;
               }
               i++;
            }
            this.addChild(this._winEffectArr[this._curPlayIndex]);
            this._winEffectArr[this._curPlayIndex].gotoAndPlay(1);
         }
      }
      
      public function setPrizeData(param1:int) : void
      {
         var xml:XML = null;
         var prizeItem:CardPrizeItem = null;
         var cardSuitId:int = param1;
         xml = XmlManager.getXml("cardguess_series").children().(@id == cardSuitId)[0];
         if(!xml)
         {
            return;
         }
         for each(prizeItem in this._prizeItemArr)
         {
            prizeItem.setPrize(xml.attribute("prizeid_" + prizeItem.id),4);
         }
      }
      
      public function setPrizeTitle() : void
      {
         this._openPrizeTitle.bitmapData = AssetManager.getImgData("preTitle");
      }
   }
}

