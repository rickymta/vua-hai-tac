package kingPeakRank.mvc.command
{
   import game.mvc.NoticeConst;
   import kingPeakRank.mvc.proxy.RankDataProxy;
   import kingPeakRank.mvc.proxy.RankNetProxy;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import util.Globalization;
   
   public class RankCommand extends SimpleCommand
   {
      
      public function RankCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_KINGPEAKRANK_GET_DAYCONTRIBUTION:
               this.getEveryDaySendPopularTop(int(_loc2_));
               break;
            case NoticeConst.CS_KINGPEAKRANK_GET_DAYPOPULARITY:
               this.getEveryDayReceivePopularTop();
               break;
            case NoticeConst.CS_KINGPEAKRANK_GET_TOTALPOPULARITY:
               this.getTotalReceivePopularTop();
               break;
            case NoticeConst.KINGPEAKRANK_REFRESH_RANK:
               this.refreshRank(_loc2_.index,_loc2_.page);
         }
      }
      
      private function getEveryDaySendPopularTop(param1:int) : void
      {
         var _loc2_:RankNetProxy = facade.retrieveProxy(RankNetProxy.NAME) as RankNetProxy;
         _loc2_.getEveryDaySendPopularTop(param1);
      }
      
      private function getEveryDayReceivePopularTop() : void
      {
         var _loc1_:RankNetProxy = facade.retrieveProxy(RankNetProxy.NAME) as RankNetProxy;
         _loc1_.getEveryDayReceivePopularTop();
      }
      
      private function getTotalReceivePopularTop() : void
      {
         var _loc1_:RankNetProxy = facade.retrieveProxy(RankNetProxy.NAME) as RankNetProxy;
         _loc1_.getTotalReceivePopularTop();
      }
      
      private function refreshRank(param1:int, param2:int) : void
      {
         var _loc3_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         var _loc4_:int = _loc3_.getRefreshCountDown(param1);
         if(_loc4_ > 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("peakFightRank.63"),
               "textFormat":TextFormatLib.format_0xff0000_14px
            });
            return;
         }
         _loc3_.setRefreshDesTime(param1);
         switch(param1)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               this.getEveryDaySendPopularTop(param2);
               break;
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               this.getEveryDayReceivePopularTop();
               break;
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               this.getTotalReceivePopularTop();
         }
      }
   }
}

