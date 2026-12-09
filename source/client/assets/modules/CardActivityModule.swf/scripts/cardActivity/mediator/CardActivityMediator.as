package cardActivity.mediator
{
   import cardActivity.command.CardActivityCommand;
   import cardActivity.event.MyEvent;
   import cardActivity.proxy.CardActivityProxy;
   import cardActivity.view.CardActivityWindow;
   import cardActivity.view.CardExchangeSolt;
   import cardActivity.view.CardListGroup;
   import cardActivity.view.CardShowGroup;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import game.xmlParsers.cardActivity.CardActivityActManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class CardActivityMediator extends PirateMediator
   {
      
      public static const NAME:String = "CardActivityMediator";
      
      private var _cardActivity:CardActivityWindow;
      
      private var _cardListGroup:CardListGroup;
      
      private var _cardShow:CardShowGroup;
      
      private var _cardExchange:CardExchangeSolt;
      
      public var cardIdStr:String;
      
      public var cardIdArr:Array;
      
      public var numValueData:Array = [];
      
      public var firstId:int;
      
      private var lastAddNum:int;
      
      public function CardActivityMediator(param1:Object = null)
      {
         this._cardActivity = param1 as CardActivityWindow;
         super(NAME,this._cardActivity);
         this._cardActivity.showHander = this.showHandler;
         this._cardListGroup = this._cardActivity.cardlist;
         this._cardListGroup.addEventListener(CardListGroup.EVENT_CHANGE_VALUE,this.upDataValue);
         this._cardShow = this._cardActivity.cardShowGroup;
         this._cardShow.addEventListener(CardShowGroup.EVENT_ADD_CARD,this.onAddCardHandler);
         this._cardExchange = this._cardActivity.cardExchange;
         this._cardExchange.addEventListener(CardExchangeSolt.EVENT_EXCHANGE_ITEM,this.onExchangeHandler);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.upData();
         sendNotification(NoticeConst.CS_ADD_CARD_NUM);
      }
      
      public function upData() : void
      {
         this.cardIdStr = CardActivityActManager.getInstance().getCardId();
         this.cardIdArr = this.cardIdStr.split("|");
         this._cardActivity.cardExchange.setData(int(this.cardIdArr[0]),true);
         this._cardActivity.cardlist.setCardCurData(0);
         this._cardActivity.cardShowGroup.setData(int(this.cardIdArr[0]),true);
         this._cardActivity.cardNumUpdata(int(this.cardIdArr[0]));
         this.firstId = int(this.cardIdArr[0]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_ADD_CARD_SUC,NoticeConst.CS_ADD_NUM_UPDATA];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:Object = null;
         var _loc4_:Number = NaN;
         var _loc5_:* = undefined;
         var _loc6_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.CS_ADD_CARD_SUC:
               _loc2_ = int(param1.getBody());
               this.buyUpData(_loc2_);
               break;
            case NoticeConst.CS_ADD_NUM_UPDATA:
               if(this.numValueData != null)
               {
                  _loc4_ = this.numValueData.length - 1;
                  while(_loc4_ >= 0)
                  {
                     this.numValueData.pop();
                     _loc4_--;
                  }
               }
               _loc3_ = param1.getBody();
               for(_loc5_ in _loc3_)
               {
                  _loc6_ = new Object();
                  _loc6_.id = _loc5_;
                  _loc6_.value = _loc3_[_loc5_];
                  this.numValueData.push(_loc6_);
               }
               this.changeNumVlaue(this.numValueData,this.firstId);
         }
      }
      
      public function changeNumVlaue(param1:Array, param2:int = 0) : void
      {
         var cardStr:String = null;
         var cardIDArr:Array = null;
         var addCardMaxNum:int = 0;
         var hasAddNum:int = 0;
         var i:int = 0;
         var arr:Array = param1;
         var cardID:int = param2;
         cardStr = XmlManager.card_setXML.children().(@id == cardID).attribute("cardId");
         cardIDArr = cardStr.split("|");
         addCardMaxNum = int(XmlManager.card_setXML.children().(@id == cardID).attribute("max"));
         hasAddNum = 0;
         while(i < this.numValueData.length)
         {
            if(this.numValueData[i].id == cardID)
            {
               if(CardActivityActManager.getInstance().getActCheckTime(this.numValueData[i].value.time))
               {
                  hasAddNum += this.numValueData[i].value.buy_times;
               }
            }
            i++;
         }
         this.lastAddNum = addCardMaxNum - hasAddNum;
         this._cardActivity._addCardNumText.htmlText = StringUtil.substitute(Globalization.getString("cardActivityAct.4"),this.lastAddNum,addCardMaxNum);
      }
      
      public function buyUpData(param1:int) : void
      {
         this.cardIdStr = CardActivityActManager.getInstance().getCardId();
         this.cardIdArr = this.cardIdStr.split("|");
         var _loc2_:int = this.cardIdArr.indexOf(String(param1));
         this._cardActivity.cardExchange.setData(param1);
         this._cardActivity.cardlist.setCardCurData(_loc2_);
         this._cardActivity.cardlist.onPageChange(null);
         this._cardActivity.cardShowGroup.setData(param1);
         this._cardActivity.cardNumUpdata(param1);
         this.changeNumVlaue(this.numValueData,param1);
         this.firstId = param1;
      }
      
      private function onExchangeHandler(param1:MyEvent) : void
      {
         var cardId:int = 0;
         var cardName:String = null;
         var e:MyEvent = param1;
         var obj:Object = e.obj;
         cardId = int(obj.id);
         cardName = obj.name;
         var maxNum:int = int(obj.maxNum);
         var itemNum:int = int(obj.itemNum);
         if(this._cardActivity.cardMaxNum != this._cardActivity.curOwnCardNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.8"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < itemNum)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.20"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("cardActivityAct.9"),cardName),function():void
         {
            sendNotification(NoticeConst.CS_EXCHANGE_CARD_ITEM,[cardId,cardName]);
         },null,0,true);
      }
      
      private function onAddCardHandler(param1:MyEvent) : void
      {
         var ob:Object;
         var cardName:String;
         var cardId:int = 0;
         var cardCost:int = 0;
         var bigCardId:int = 0;
         var e:MyEvent = param1;
         var _confirmPOP:Function = function(param1:String, param2:String, param3:int, param4:String = ""):void
         {
            var pop:ConfirmSwitchShowWindow = null;
            var dt:Array = null;
            var _check:Function = null;
            var _confirmCallback:Function = null;
            var popTXT:String = param1;
            var note:String = param2;
            var node:int = param3;
            var onlyName:String = param4;
            _check = function():void
            {
               dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
            };
            _confirmCallback = function():void
            {
               sendNotification(note,[cardId,bigCardId,cardCost]);
            };
            pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         };
         if(this.lastAddNum == 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.10"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         ob = e.obj;
         cardId = int(ob.obj._cardID);
         cardName = ob.obj._cardName.text;
         cardCost = int(ob.obj._cardCost);
         bigCardId = int(ob.bigCardId);
         if(MainData.getInstance().userData.gold_num < cardCost)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.11"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < 1)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("cardActivityAct.19"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_CARD_ACTIVITY))
         {
            sendNotification(NoticeConst.CS_ADD_CARD,[cardId,bigCardId,cardCost]);
            return;
         }
         _confirmPOP(StringUtil.substitute(Globalization.getString("cardActivityAct.12"),cardName,cardCost),NoticeConst.CS_ADD_CARD,CloseNoticeFuncNode.NODE_CARD_ACTIVITY,NoticeConst.CS_ADD_CARD);
      }
      
      private function upDataValue(param1:MyEvent) : void
      {
         var _loc2_:Object = param1.obj;
         this._cardActivity.upData(_loc2_);
         this.changeNumVlaue(this.numValueData,_loc2_.cardId);
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new CardActivityProxy());
         facade.registerCommand(NoticeConst.CS_ADD_CARD,CardActivityCommand);
         facade.registerCommand(NoticeConst.CS_EXCHANGE_CARD_ITEM,CardActivityCommand);
         facade.registerCommand(NoticeConst.CS_ADD_CARD_NUM,CardActivityCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(CardActivityProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ADD_CARD);
         facade.removeCommand(NoticeConst.CS_EXCHANGE_CARD_ITEM);
         facade.removeCommand(NoticeConst.CS_ADD_CARD_NUM);
      }
   }
}

