package game.modules.mainUI.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ReceiveBattlePrizeCommand extends SimpleCommand
   {
      
      public function ReceiveBattlePrizeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:ReceiveBattlePrizeProxy = facade.retrieveProxy(ReceiveBattlePrizeProxy.NAME) as ReceiveBattlePrizeProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_RECEIVEBATTLE_PRIZE:
               _loc2_.receiveBattlePrize();
               break;
            case NoticeConst.CS_GIFT_GETVIPSALARY:
               _loc2_.getVipSalary();
               break;
            case NoticeConst.CS_REWARD_GETRETURNPRIZE:
               _loc3_ = param1.getBody();
               _loc2_.getReturnAndPlayingPrize(_loc3_.step,_loc3_.grade,_loc3_.prizeID);
         }
      }
   }
}

