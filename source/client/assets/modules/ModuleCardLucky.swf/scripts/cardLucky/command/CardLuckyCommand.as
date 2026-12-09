package cardLucky.command
{
   import cardLucky.proxy.CardLuckyProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CardLuckyCommand extends SimpleCommand
   {
      
      public function CardLuckyCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:CardLuckyProxy = facade.retrieveProxy(CardLuckyProxy.NAME) as CardLuckyProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_CARDLUCKY_INFO:
               _loc2_.getCardLuckyInfo();
               break;
            case NoticeConst.CS_BET_CARDLUCKY:
               _loc2_.betAssemCard(_loc3_.assemId,_loc3_.assemCards,_loc3_.betNum,_loc3_.isBet);
               break;
            case NoticeConst.CS_WIN_CARDS_CARDLUCKY:
               _loc2_.getWinCards();
         }
      }
   }
}

