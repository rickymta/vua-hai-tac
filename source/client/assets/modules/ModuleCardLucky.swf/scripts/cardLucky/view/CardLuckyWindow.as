package cardLucky.view
{
   import cardLucky.manager.CardLuckyManager;
   import cardLucky.mediator.CardLuckyMediator;
   import cardLucky.proxy.CardLuckyProxy;
   import cardLucky.view.ui.CardListMc;
   import cardLucky.view.ui.CardPrizeListMc;
   import cardLucky.view.ui.CardTimeMc;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import game.manager.UIManager;
   import game.modules.MenuInfo;
   import game.modules.user.UserBaseInfoGroup;
   import game.mvc.AppFacade;
   import game.xmlParsers.activity.ActivityManager;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.HTMLForTextField;
   
   public class CardLuckyWindow extends PopUpWindow
   {
      
      private var _timeInfoMc:CardTimeMc;
      
      private var _prizeListMc:CardPrizeListMc;
      
      private var _cardListMc:CardListMc;
      
      private var _winUserLayer:Sprite;
      
      private var _winUserArr:Array = [];
      
      private var _textEvent:TextEvent;
      
      private var _rankData:Object;
      
      public function CardLuckyWindow()
      {
         super(800,532);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("cardGuessTitle").bitmapData,-16);
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc4_:Label = null;
         this._winUserLayer = new Sprite();
         this._winUserLayer.x = 12;
         pane.addChild(this._winUserLayer);
         this._winUserLayer.addEventListener(TextEvent.LINK,this.onTextLink);
         this._winUserLayer.addEventListener(MouseEvent.CLICK,this.onClick);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(760,28);
         this._winUserLayer.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc4_ = new Label("",TextFormatLib.format_0xffb932_12px);
            _loc4_.x = _loc2_ * 250;
            _loc4_.y = 3;
            _loc4_.width = 240;
            _loc4_.autoSize = "center";
            this._winUserLayer.addChild(_loc4_);
            this._winUserArr.push(_loc4_);
            _loc2_++;
         }
         var _loc3_:UISkin = UIManager.getUISkin("cardGuessPrizeBg");
         _loc3_.x = -4;
         _loc3_.y = 22;
         pane.addChild(_loc3_);
         this._timeInfoMc = new CardTimeMc();
         this._timeInfoMc.x = 12;
         this._timeInfoMc.y = 38;
         this._timeInfoMc.updatePrizeAreaTime();
         pane.addChild(this._timeInfoMc);
         this._timeInfoMc.addEventListener(CardLuckyManager.NEXT_OPEN,this.onNextOpenCardLucky);
         this._prizeListMc = new CardPrizeListMc();
         this._prizeListMc.x = 12;
         this._prizeListMc.y = 192;
         pane.addChild(this._prizeListMc);
         this._prizeListMc.openPrizeHandler = this.showWinRank;
         this._cardListMc = new CardListMc();
         this._cardListMc.x = 420;
         this._cardListMc.y = 32;
         pane.addChild(this._cardListMc);
         AppFacade.instance.registerMediator(new CardLuckyMediator(this));
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         if(this._textEvent != null)
         {
            MenuInfo.show(stage.mouseX,stage.mouseY,int(this._textEvent.text.substring(7)),[MenuInfo.SHOWINFO,MenuInfo.CHAT_PRIVATE,MenuInfo.ADDFRIEND,MenuInfo.SHIELD]);
            this._textEvent = null;
         }
      }
      
      private function onTextLink(param1:TextEvent) : void
      {
         this._textEvent = param1;
         param1.stopPropagation();
      }
      
      private function onNextOpenCardLucky(param1:Event) : void
      {
         var _loc5_:Label = null;
         var _loc2_:XML = ActivityManager.getCurCardLuckyXML();
         var _loc3_:int = CardLuckyManager.getCurPeriods();
         CardLuckyProxy.curCardSuitId = String(_loc2_.@seriesId).split("|")[_loc3_];
         var _loc4_:int = int(CardLuckyManager.getBetNumMaxByVip()[0]);
         CardLuckyProxy.surFreeTimes = _loc4_;
         for each(_loc5_ in this._winUserArr)
         {
            _loc5_.text = "";
         }
         this._prizeListMc.setPrizeTitle();
         this._prizeListMc.setPrizeData(CardLuckyProxy.curCardSuitId);
         this._cardListMc.setCardListInfo(CardLuckyProxy.curCardSuitId,null,null);
      }
      
      public function setCardInfo(param1:int, param2:Array, param3:Array, param4:Array) : void
      {
         this.updateWinUsers(param3);
         this._prizeListMc.setPrizeData(param1);
         this._cardListMc.setCardListInfo(param1,param2,param4);
      }
      
      public function setWinCard(param1:Array, param2:Object = null) : void
      {
         this._rankData = param2;
         this._prizeListMc.setWinCards(param1);
      }
      
      public function updateWinUsers(param1:Array) : void
      {
         var _loc3_:Label = null;
         var _loc4_:Object = null;
         var _loc5_:String = null;
         var _loc6_:String = null;
         if(!param1)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < 3)
         {
            _loc3_ = this._winUserArr[_loc2_];
            _loc4_ = param1[_loc2_];
            if(_loc4_ != null)
            {
               UserBaseInfoGroup.instance.addUserBaseInfo(int(_loc4_.uid),_loc4_.name);
               _loc5_ = HTMLForTextField.getFontTag("<a href=\'event:player." + int(_loc4_.uid) + "\'>[<u>" + _loc4_.name + "</u>]</a>",ColorLib.color_15ABE1,12);
               _loc6_ = CardLuckyManager.getPrizeDescByRank(_loc4_.rank);
               _loc3_.htmlText = StringUtil.substitute(Globalization.getString("cardLucky.35"),_loc5_,_loc6_);
            }
            _loc2_++;
         }
      }
      
      public function updateAssemById(param1:int, param2:Array, param3:int) : void
      {
         this._cardListMc.updateAssemCardById(param1,param2,param3);
      }
      
      public function showWinRank() : void
      {
         if(!this._rankData)
         {
            return;
         }
         this._cardListMc.setRank(this._rankData);
      }
      
      override public function get height() : Number
      {
         return 530;
      }
      
      override public function close() : void
      {
         if(PopUpCenter.containsWin(BetWindow.NAME))
         {
            PopUpCenter.removePopUp(BetWindow.NAME);
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._timeInfoMc.clearTimer();
         AppFacade.instance.removeMediator(CardLuckyMediator.NAME);
         super.dispose();
      }
   }
}

