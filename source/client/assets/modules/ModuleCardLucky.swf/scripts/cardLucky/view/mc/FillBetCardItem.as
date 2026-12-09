package cardLucky.view.mc
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.view.BetWindow;
   import flash.display.Bitmap;
   import flash.events.MouseEvent;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FillBetCardItem extends BetCardBase
   {
      
      private var _betNumValue:Label;
      
      private var _rankImg:Bitmap;
      
      private var _alreadyBetNum:int;
      
      private var _assemIndex:int;
      
      private var _assemCardIds:Array;
      
      private var _isBet:Boolean;
      
      public function FillBetCardItem()
      {
         super();
         this._betNumValue = new Label("",TextFormatLib.format_0xFFFFFF_12px_center);
         this._betNumValue.y = 22;
         this._betNumValue.width = 48;
         this._betNumValue.autoSize = "center";
         this.addChild(this._betNumValue);
         this._rankImg = new Bitmap();
         this._rankImg.x = -20;
         this._rankImg.y = -16;
         betButton.text = Globalization.getString("cardLucky.18");
      }
      
      override protected function createCardIcon() : void
      {
         var _loc2_:UISkin = null;
         var _loc3_:Icon = null;
         var _loc1_:int = 0;
         while(_loc1_ < CARD_SEL_NUM_MAX)
         {
            _loc2_ = UIManager.getUISkin("formation_bg");
            this.addChild(_loc2_);
            _loc2_.x = 50 + _loc1_ * 60;
            _loc2_.y = 6;
            _loc3_ = new Icon();
            _loc3_.x = 50 + _loc1_ * 60;
            _loc3_.y = 6;
            this.addChild(_loc3_);
            cardIconArr.push(_loc3_);
            _loc1_++;
         }
      }
      
      override protected function onBetClickHandler(param1:MouseEvent) : void
      {
         var _loc2_:BetWindow = null;
         if(CardLuckyManager.getCurState() != CardLuckyManager.BETTING_STATE)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardLucky.31"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(!this._isBet)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("cardLucky.36"),BetCardBase.CARD_SEL_NUM_MAX),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(PopUpCenter.containsWin(BetWindow.NAME))
         {
            PopUpCenter.removePopUp(BetWindow.NAME);
         }
         else
         {
            _loc2_ = new BetWindow(false,this._alreadyBetNum);
            _loc2_.assemId = this.assemIndex;
            _loc2_.showBetCardData(this._assemCardIds);
            PopUpCenter.addPopUp(BetWindow.NAME,_loc2_,true,true);
         }
      }
      
      public function setBetCardIcon(param1:int, param2:Array, param3:int, param4:int = -1) : void
      {
         var xml:XML;
         var i:int = 0;
         var cardIcon:Icon = null;
         var iconUrl:String = null;
         var cardSuitId:int = param1;
         var cardIds:Array = param2;
         var betNum:int = param3;
         var rank:int = param4;
         if(!cardIds)
         {
            return;
         }
         this._isBet = true;
         this._assemCardIds = cardIds;
         xml = XmlManager.getXml("cardguess_series").children().(@id == cardSuitId)[0];
         i = 0;
         while(i < CARD_SEL_NUM_MAX)
         {
            cardIcon = cardIconArr[i];
            iconUrl = "bitmaps/" + xml.attribute("card_" + cardIds[i]);
            cardIcon.setData(iconUrl);
            i++;
         }
         this._alreadyBetNum += betNum;
         this._betNumValue.text = String(this._alreadyBetNum);
         if(rank > -1)
         {
            this._rankImg.bitmapData = AssetManager.getImgData("cardPrize" + rank);
            this.addChild(this._rankImg);
         }
         else
         {
            this._rankImg.parent && this._rankImg.parent.removeChild(this._rankImg);
         }
      }
      
      public function setRankImg(param1:int) : void
      {
         this._rankImg.bitmapData = AssetManager.getImgData("cardPrize" + param1);
         this.addChild(this._rankImg);
      }
      
      override public function clearCard() : void
      {
         var _loc2_:Icon = null;
         this._isBet = false;
         var _loc1_:int = 0;
         while(_loc1_ < CARD_SEL_NUM_MAX)
         {
            _loc2_ = cardIconArr[_loc1_];
            _loc2_.clear();
            _loc1_++;
         }
         this._alreadyBetNum = 0;
         this._betNumValue.text = "";
         this._rankImg.parent && this._rankImg.parent.removeChild(this._rankImg);
      }
      
      public function get assemIndex() : int
      {
         return this._assemIndex;
      }
      
      public function set assemIndex(param1:int) : void
      {
         this._assemIndex = param1;
      }
      
      public function get isBet() : Boolean
      {
         return this._isBet;
      }
   }
}

