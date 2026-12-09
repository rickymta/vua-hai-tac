package WeekCardModule.command
{
   import WeekCardModule.proxys.WeekCardProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import org.puremvc.as3.patterns.facade.Facade;
   
   public class WeekCardCommand extends SimpleCommand
   {
      
      public function WeekCardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:int = int(param1.getBody());
         switch(param1.getName())
         {
            case NoticeConst.CS_BUY_WEEK_CARD:
               this.getWeekCardProxy().buyWeekCard();
               break;
            case NoticeConst.CS_GET_WEEK_CARD_INFO:
               this.getWeekCardProxy().getWeekCardInfo();
               break;
            case NoticeConst.CS_GET_WEEK_CARD_REWARD:
               this.getWeekCardProxy().getWeekCardReward();
         }
      }
      
      private function getWeekCardProxy() : WeekCardProxy
      {
         return Facade.getInstance().retrieveProxy(WeekCardProxy.NAME) as WeekCardProxy;
      }
   }
}

