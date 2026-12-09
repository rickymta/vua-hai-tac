package cardLucky.mediator
{
   import cardLucky.command.CardLuckyCommand;
   import cardLucky.proxy.CardLuckyProxy;
   import cardLucky.view.CardLuckyWindow;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CardLuckyMediator extends PirateMediator
   {
      
      public static const NAME:String = "cardLucky.mediator.CardLuckyMediator";
      
      private var _cardLuckyWin:CardLuckyWindow;
      
      public function CardLuckyMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._cardLuckyWin = param1 as CardLuckyWindow;
         this._cardLuckyWin.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_GET_CARDLUCKY_INFO);
      }
      
      override public function onRegister() : void
      {
         if(!facade.retrieveProxy(CardLuckyProxy.NAME))
         {
            facade.registerProxy(new CardLuckyProxy());
         }
         facade.registerCommand(NoticeConst.CS_GET_CARDLUCKY_INFO,CardLuckyCommand);
         facade.registerCommand(NoticeConst.CS_BET_CARDLUCKY,CardLuckyCommand);
         facade.registerCommand(NoticeConst.CS_WIN_CARDS_CARDLUCKY,CardLuckyCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_GET_CARDLUCKY_INFO);
         facade.removeCommand(NoticeConst.CS_BET_CARDLUCKY);
         facade.removeCommand(NoticeConst.CS_WIN_CARDS_CARDLUCKY);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:CardLuckyProxy = facade.retrieveProxy(CardLuckyProxy.NAME) as CardLuckyProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_CARDLUCKY_INFO:
               this._cardLuckyWin.setCardInfo(CardLuckyProxy.curCardSuitId,_loc2_.alreadyAssemArr,_loc2_.winUsersArr,_loc2_.winCardArr);
               this._cardLuckyWin.setWinCard(_loc2_.winCardArr);
               break;
            case NoticeConst.SC_BET_CARDLUCKY:
               this._cardLuckyWin.updateAssemById(_loc3_.assemId,_loc3_.assemCards,_loc3_.betNum);
               break;
            case NoticeConst.SC_WIN_CARDS_CARDLUCKY:
               this._cardLuckyWin.setWinCard(_loc2_.winCardArr,_loc3_);
               break;
            case NoticeConst.SC_WIN_USERS_CARDLUCKY:
               this._cardLuckyWin.updateWinUsers(_loc2_.winUsersArr);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_CARDLUCKY_INFO,NoticeConst.SC_BET_CARDLUCKY,NoticeConst.SC_WIN_USERS_CARDLUCKY,NoticeConst.SC_WIN_CARDS_CARDLUCKY];
      }
   }
}

