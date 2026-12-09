package fire.mediator
{
   import fire.command.FireworksCommand;
   import fire.manager.FireworkManager;
   import fire.proxy.FireworksProxy;
   import fire.view.FireworkWindow;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class FireworksMediator extends PirateMediator
   {
      
      public static const NAME:String = "fire.mediator.FireworksMediator";
      
      private var _fireworksWin:FireworkWindow;
      
      public function FireworksMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._fireworksWin = param1 as FireworkWindow;
         this._fireworksWin.showHander = this.showHandler;
         this._fireworksWin.exchangeDetailWin.confirmExchange = this.exchangeHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         sendNotification(NoticeConst.CS_EXCHANGE_FIREWORKS_INFO);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData];
      }
      
      private function exchangeHandler(param1:int, param2:int, param3:int, param4:int, param5:Point) : void
      {
         var ticketPer:int;
         var goldPer:int;
         var ticketsCost:int;
         var userGold:Number;
         var costGold:int = 0;
         var ticketBuyNum:int = 0;
         var surplusTicket:int = 0;
         var goldBuyNum:int = 0;
         var diffTicket:int = 0;
         var itemName:String = null;
         var id:int = param1;
         var exchangeTempId:int = param2;
         var exchangeNum:int = param3;
         var myTicktes:int = param4;
         var point:Point = param5;
         var proxy:FireworksProxy = facade.retrieveProxy(FireworksProxy.NAME) as FireworksProxy;
         if(proxy.exchangeNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("horseFireworks.16"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         ticketPer = FireworkManager.getExchangeTicketsById(exchangeTempId);
         goldPer = FireworkManager.getExchangeGoldById(exchangeTempId);
         ticketsCost = exchangeNum * ticketPer;
         costGold = 0;
         userGold = Number(MainData.getInstance().userData.gold_num);
         if(myTicktes < ticketsCost)
         {
            ticketBuyNum = Math.floor(myTicktes / ticketPer);
            surplusTicket = myTicktes % ticketPer;
            if(surplusTicket > 0)
            {
               diffTicket = ticketPer - surplusTicket;
               costGold += diffTicket * FireworkManager.getTicketPerGold();
               goldBuyNum = exchangeNum - ticketBuyNum - 1;
            }
            else
            {
               goldBuyNum = exchangeNum - ticketBuyNum;
            }
            costGold += goldBuyNum * goldPer;
            if(userGold == 0 || userGold < costGold)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("horseFireworks.11"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(MainData.getInstance().bagData.userBag.checkBagIsFull([{
            "itemTempId":exchangeTempId,
            "num":exchangeNum
         }]))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.40"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         if(costGold > 0)
         {
            itemName = MessageReceive.getItemColorName(exchangeTempId);
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("horseFireworks.12"),costGold,exchangeNum,itemName),function():void
            {
               sendNotification(NoticeConst.CS_EXCHANGE_FIREWORKS,{
                  "id":id,
                  "tempId":exchangeTempId,
                  "num":exchangeNum,
                  "costGold":costGold,
                  "point":point
               });
            },null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_EXCHANGE_FIREWORKS,{
               "id":id,
               "tempId":exchangeTempId,
               "num":exchangeNum,
               "costGold":costGold,
               "point":point
            });
         }
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(FireworksProxy.NAME))
         {
            facade.registerProxy(new FireworksProxy());
         }
         facade.registerCommand(NoticeConst.CS_EXCHANGE_FIREWORKS,FireworksCommand);
         facade.registerCommand(NoticeConst.CS_EXCHANGE_FIREWORKS_INFO,FireworksCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_EXCHANGE_FIREWORKS);
         facade.removeCommand(NoticeConst.CS_EXCHANGE_FIREWORKS_INFO);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:FireworksProxy = facade.retrieveProxy(FireworksProxy.NAME) as FireworksProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_EXCHANGE_FIREWORKS:
            case NoticeConst.SC_EXCHANGE_FIREWORKS_INFO:
               this._fireworksWin.updateTickets(_loc2_.exchangeNum);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_EXCHANGE_FIREWORKS_INFO,NoticeConst.SC_EXCHANGE_FIREWORKS];
      }
   }
}

