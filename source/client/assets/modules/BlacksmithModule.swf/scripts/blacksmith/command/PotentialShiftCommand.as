package blacksmith.command
{
   import blacksmith.proxy.BlackSmithNetProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class PotentialShiftCommand extends SimpleCommand
   {
      
      public function PotentialShiftCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc2_:BlackSmithNetProxy = facade.retrieveProxy(BlackSmithNetProxy.NAME) as BlackSmithNetProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_SHIFT_GETPOTENTIALITYTRANSFER:
               _loc2_.getPotentityTransferInfo();
               break;
            case NoticeConst.CS_SHIFT_POTENTIALITYTRANSFER:
               _loc3_ = param1.getBody();
               _loc2_.potentialityShift(_loc3_.srcItemID,_loc3_.targetItemID,_loc3_.type);
         }
      }
   }
}

