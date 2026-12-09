package mvc.command
{
   import game.mvc.NoticeConst;
   import mvc.proxy.PayRewardProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ReceivePayRewardCommand extends SimpleCommand
   {
      
      public function ReceivePayRewardCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PayRewardProxy = facade.retrieveProxy(PayRewardProxy.NAME) as PayRewardProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_RECEIVEPAYREWARD:
               _loc2_.receivePayReward();
               break;
            case NoticeConst.CS_GIFT_RECEIVEVIPPRIZE:
               _loc2_.receiveCharity(int(param1.getBody()));
         }
      }
   }
}

