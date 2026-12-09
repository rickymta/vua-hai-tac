package blackjack.command
{
   import blackjack.proxy.BlackjackProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BlackjackCommand extends SimpleCommand
   {
      
      public function BlackjackCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BlackjackProxy = facade.retrieveProxy(BlackjackProxy.NAME) as BlackjackProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_TWENTYONESCORES_GETUSERINFO:
               _loc2_.getInfo(_loc3_);
               break;
            case NoticeConst.CS_TWENTYONESCORES_SENDCARDS:
               _loc2_.sendCards(_loc3_);
               break;
            case NoticeConst.CS_TWENTYONESCORES_CONTINUESENDCARD:
               _loc2_.continueSendCards(_loc3_);
               break;
            case NoticeConst.CS_TWENTYONESCORES_SENDCARDSAGAIN:
               _loc2_.sendCardsAgain(_loc3_);
               break;
            case NoticeConst.CS_TWENTYONESCORES_FETCHREWARD:
               _loc2_.fetchReward(_loc3_);
               break;
            case NoticeConst.CS_TWENTYONESCORES_REFRESHREWARD:
               _loc2_.refreshReward(_loc3_);
         }
      }
   }
}

