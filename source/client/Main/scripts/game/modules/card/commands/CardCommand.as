package game.modules.card.commands
{
   import game.modules.card.proxys.CardProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CardCommand extends SimpleCommand
   {
      
      public static const NAME:String = "CardCommand";
      
      public function CardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:Array = null;
         if(!AppFacade.instance.hasProxy(CardProxy.NAME))
         {
            AppFacade.instance.registerProxy(new CardProxy());
         }
         var _loc2_:CardProxy = facade.retrieveProxy(CardProxy.NAME) as CardProxy;
         _loc3_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CARD_PERPARE_USER:
               _loc2_.perpare();
               break;
            case NoticeConst.CARD_MATCHING:
               _loc2_.matching();
               break;
            case NoticeConst.CARD_WAGER:
               _loc4_ = _loc3_ as Array;
               _loc2_.sendBet(int(_loc4_[0]),int(_loc4_[1]));
               break;
            case NoticeConst.CARD_FREEZECDEND:
               _loc2_.freezeCDEnd();
               break;
            case NoticeConst.CARD_GETPROCESSINFO:
               _loc2_.getProcessInfo();
               break;
            case NoticeConst.CARD_COMPETEPRICE:
               _loc2_.competePrice(int(_loc3_));
               break;
            case NoticeConst.CARD_COMPETE_OK:
               _loc2_.competeOK();
               break;
            case NoticeConst.CARD_BILL2POKER:
               _loc2_.bill2poker(int(_loc3_[0]),int(_loc3_[1]));
               break;
            case NoticeConst.CARD_BILL2GAME:
               _loc2_.bill2game(int(_loc3_[0]),int(_loc3_[1]));
               break;
            case NoticeConst.CS_CARD_CANCELMATCH:
               _loc2_.cancelMatch();
               break;
            case NoticeConst.CARD_GETTODAYFREEREWARD:
               _loc2_.getTodayFreeReward();
               break;
            default:
               throw new Error("don\'t found [" + param1.getName()) + "] function";
         }
      }
   }
}

