package recharge.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import recharge.proxy.SecondRechargeProxy;
   
   public class SecondRechargeCommand extends SimpleCommand
   {
      
      public function SecondRechargeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SecondRechargeProxy = facade.retrieveProxy(SecondRechargeProxy.NAME) as SecondRechargeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_RECHARGE_AWARD:
               _loc2_.receivePayReward();
               break;
            case NoticeConst.CS_IS_SECRECHARGE_PAY:
               _loc2_.isPay();
         }
      }
   }
}

