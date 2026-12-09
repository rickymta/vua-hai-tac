package peakedness.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import peakedness.mvc.proxy.PeakednessBoxProxy;
   import peakedness.mvc.proxy.PeakednessMainProxy;
   
   public class PeakednessMainCommand extends SimpleCommand
   {
      
      public function PeakednessMainCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PeakednessMainProxy = facade.retrieveProxy(PeakednessMainProxy.NAME) as PeakednessMainProxy;
         var _loc3_:Object = param1.getBody();
         var _loc4_:PeakednessBoxProxy = facade.retrieveProxy(PeakednessBoxProxy.NAME) as PeakednessBoxProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_PEAKEDNESS_BOX_GETSTARREWARD:
               _loc4_.getStarReward(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_BUYCHALLENGETIMES:
               _loc2_.buyChallengeTimes(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_DOBATTLE:
               _loc2_.doBattle(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_GETCHECKPOINTINFO:
               _loc2_.getCheckPointInfo(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_GETCOMMONBATTLEREWARD:
               _loc2_.getCommonBattleReward(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_GETGOLDBATTLEREWARD:
               _loc2_.getGoldBattleReward(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_GETINFO:
               _loc2_.getInfo(_loc3_);
               break;
            case NoticeConst.CS_PEAKEDNESS_MAIN_RESET:
               _loc2_.reset(_loc3_);
         }
      }
   }
}

