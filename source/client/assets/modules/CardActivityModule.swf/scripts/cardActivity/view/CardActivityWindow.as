package cardActivity.view
{
   import cardActivity.mediator.CardActivityMediator;
   import flash.text.TextFormat;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.xmlParsers.cardActivity.CardActivityActManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class CardActivityWindow extends PopUpWindow
   {
      
      private var _titleBg:UISkin;
      
      private var _ruleLb:Label;
      
      private var _ruleText:Label;
      
      private var _timeLb:Label;
      
      private var _timeText:Label;
      
      public var cardExchange:CardExchangeSolt;
      
      public var cardlist:CardListGroup;
      
      public var cardShowGroup:CardShowGroup;
      
      private var _groupBg:UISkin;
      
      private var _line:UISkin;
      
      public var _ownCardNumText:Label;
      
      public var _addCardNumText:Label;
      
      private var _awardText:Label;
      
      private var exchangeBg:UISkin;
      
      public var curOwnCardNum:int;
      
      public var cardMaxNum:int;
      
      private var _awardBg:UISkin;
      
      public function CardActivityWindow()
      {
         super(840,510);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("card_title").bitmapData,-25);
         this.init();
         AppFacade.instance.registerMediator(new CardActivityMediator(this));
      }
      
      private function init() : void
      {
         this._titleBg = UIManager.getUISkin("titleBg");
         this._titleBg.x = 3;
         pane.addChild(this._titleBg);
         this._groupBg = UIManager.getUISkin("pane_bg");
         this._groupBg.x = 160;
         this._groupBg.y = 172;
         addChild(this._groupBg);
         this._groupBg.width = 670;
         this._groupBg.height = 320;
         this._line = UIManager.getUISkin("line2");
         this._line.x = 165;
         this._line.y = 405;
         addChild(this._line);
         this._line.width = 660;
         this.exchangeBg = UIManager.getUISkin("cardSlotBg");
         this.exchangeBg.x = 195;
         this.exchangeBg.y = 430;
         addChild(this.exchangeBg);
         this.exchangeBg.setSize(380,55);
         this._ruleLb = new Label(Globalization.getString("cardActivityAct.17"),TextFormatLib.format_0x00FF00_12px);
         this._ruleLb.x = 35;
         this._ruleLb.y = 52;
         pane.addChild(this._ruleLb);
         var _loc1_:String = CardActivityActManager.getInstance().getIntroduce();
         var _loc2_:TextFormat = new TextFormat("Verdana",12,65280);
         _loc2_.leading = 2;
         this._ruleText = new Label("",_loc2_);
         this._ruleText.htmlText = decodeURIComponent(_loc1_.replace(/\\n/g,"\n"));
         this._ruleText.x = this._ruleLb.x + this._ruleLb.width + 5;
         this._ruleText.y = 52;
         this._ruleText.width = 705;
         this._ruleText.wordWrap = true;
         this._ruleText.multiline = true;
         pane.addChild(this._ruleText);
         this._timeLb = new Label(Globalization.getString("cardActivityAct.18"),TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._timeLb.x = 35;
         this._timeLb.y = 114;
         pane.addChild(this._timeLb);
         var _loc3_:String = CardActivityActManager.getInstance().getTimeInfo();
         this._timeText = new Label(_loc3_,TextFormatLib.format_Verdana_0xFFFFFF_12px);
         this._timeText.x = this._timeLb.x + this._timeLb.width + 5;
         this._timeText.y = 114;
         pane.addChild(this._timeText);
         this.cardExchange = new CardExchangeSolt();
         addChild(this.cardExchange);
         this.cardExchange.x = 200;
         this.cardExchange.y = 420;
         this.cardlist = new CardListGroup();
         addChild(this.cardlist);
         this.cardlist.x = 8;
         this.cardlist.y = 172;
         this.cardlist.width = 150;
         this.cardShowGroup = new CardShowGroup();
         addChild(this.cardShowGroup);
         this.cardShowGroup.x = 12 + this.cardlist.width;
         this.cardShowGroup.y = 207;
         this._ownCardNumText = new Label("",TextFormatLib.format_0xFFB932_14px_songti);
         this._ownCardNumText.text = StringUtil.substitute(Globalization.getString("cardActivityAct.3"),this.cardlist.ownCardNum,this.cardlist.cardMaxNum);
         addChild(this._ownCardNumText);
         this._ownCardNumText.x = 190;
         this._ownCardNumText.y = 195;
         this._addCardNumText = new Label("",TextFormatLib.format_0xFFB932_14px_songti);
         var _loc4_:String = StringUtil.substitute(Globalization.getString("cardActivityAct.4"),this.cardlist.ownCardNum,this.cardlist.cardMaxNum);
         this._addCardNumText.setText(_loc4_,130);
         addChild(this._addCardNumText);
         this._addCardNumText.x = 675;
         this._addCardNumText.y = 382;
         this._awardBg = UIManager.getUISkin("cardExchangeBg");
         addChild(this._awardBg);
         this._awardBg.x = 170;
         this._awardBg.y = 406;
         this._awardBg.setSize(90,18);
         this._awardText = new Label(Globalization.getString("cardActivityAct.2"),TextFormatLib.format_0xFFB932_14px_songti);
         addChild(this._awardText);
         this._awardText.x = 180;
         this._awardText.y = 408;
      }
      
      public function upData(param1:Object) : void
      {
         this.cardExchange.setData(param1.cardId,true);
         this.cardShowGroup.setData(param1.cardId,true);
         this.cardNumUpdata(param1.cardId);
      }
      
      public function cardNumUpdata(param1:int) : void
      {
         var cardStr:String = null;
         var cardName:String = null;
         var cardIdArr:Array = null;
         var n:int = 0;
         var cardNums:int = 0;
         var cardId:int = param1;
         this.cardMaxNum = 0;
         this.curOwnCardNum = 0;
         cardStr = XmlManager.card_setXML.children().(@id == cardId).attribute("cardId");
         cardName = XmlManager.card_setXML.children().(@id == cardId).attribute("name");
         this.cardMaxNum = int(XmlManager.card_setXML.children().(@id == cardId).attribute("card_prize"));
         cardIdArr = cardStr.split("|");
         n = 0;
         while(n < cardIdArr.length)
         {
            cardNums = int(MainData.getInstance().bagData.getNumItemByItemTemplate(cardIdArr[n]));
            if(cardNums > 0)
            {
               this.curOwnCardNum += 1;
            }
            n++;
         }
         this._ownCardNumText.text = cardName + "   " + StringUtil.substitute(Globalization.getString("cardActivityAct.3"),this.curOwnCardNum,this.cardMaxNum);
         if(this.curOwnCardNum == this.cardMaxNum)
         {
            this.cardExchange.mc.visible = true;
         }
         else
         {
            this.cardExchange.mc.visible = false;
         }
      }
      
      private function updataAddCardNum(param1:int, param2:Array) : void
      {
         var maxAddNum:int = 0;
         var cardId:int = param1;
         var numArr:Array = param2;
         maxAddNum = int(XmlManager.card_setXML.children().(id == cardId).attribute("max"));
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CardActivityMediator.NAME);
      }
      
      override public function get posHeight() : Number
      {
         return 510;
      }
   }
}

