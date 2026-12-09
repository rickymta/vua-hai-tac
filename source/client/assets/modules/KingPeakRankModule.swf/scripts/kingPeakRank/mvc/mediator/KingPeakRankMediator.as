package kingPeakRank.mvc.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import kingPeakRank.mvc.command.RankCommand;
   import kingPeakRank.mvc.event.KingPeakRankEvent;
   import kingPeakRank.mvc.proxy.RankDataProxy;
   import kingPeakRank.mvc.proxy.data.RankListVO;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import kingPeakRank.mvc.view.ContribPrizeWin;
   import kingPeakRank.mvc.view.KingPeakRankWin;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.event.TabEvent;
   import org.puremvc.as3.interfaces.INotification;
   import util.openModule;
   
   public class KingPeakRankMediator extends PirateMediator
   {
      
      public static const NAME:String = "kingPeakRank.mvc.mediator.KingPeakRankMediator";
      
      private var view:KingPeakRankWin;
      
      private var _refresh_T:Timer;
      
      private var _refreshSecond:int = 0;
      
      private var _award_T:Timer;
      
      private var _awardSecond:int = 0;
      
      public function KingPeakRankMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as KingPeakRankWin;
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
         this.view.rank_tab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         this.view.rankList.addEventListener(KingPeakRankEvent.DAY_CONTRIBUTION_LIST_CHANGE_PAGE,this.onDayContributionChangePage);
         this.view.btn_refresh.addEventListener(MouseEvent.CLICK,this.onRefreshBtnClick);
         this.view.btn_exchangeShop.addEventListener(MouseEvent.CLICK,this.onExchangeShopBtnClick);
         this.view.btn_rewardPreview.addEventListener(MouseEvent.CLICK,this.onRewardPreviewBtnClick);
         this._refresh_T = new Timer(1000);
         this._refresh_T.addEventListener(TimerEvent.TIMER,this.refreshTimer_Handler);
         this._award_T = new Timer(1000);
         this._award_T.addEventListener(TimerEvent.TIMER,this.awardTimer_Handler);
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(RankCommand,NoticeConst.CS_KINGPEAKRANK_GET_DAYCONTRIBUTION,NoticeConst.CS_KINGPEAKRANK_GET_DAYPOPULARITY,NoticeConst.CS_KINGPEAKRANK_GET_TOTALPOPULARITY,NoticeConst.KINGPEAKRANK_REFRESH_RANK);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_KINGPEAKRANK_GET_DAYCONTRIBUTION,NoticeConst.CS_KINGPEAKRANK_GET_DAYPOPULARITY,NoticeConst.CS_KINGPEAKRANK_GET_TOTALPOPULARITY,NoticeConst.KINGPEAKRANK_REFRESH_RANK);
      }
      
      override protected function dataSource() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:Boolean = false;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_KINGPEAKRANK_GET_DAYCONTRIBUTION:
               _loc3_ = false;
               if(_loc2_ == 1)
               {
                  _loc3_ = true;
               }
               this.updateDayContribution(_loc3_);
               this.updateRefreshCountdown();
               break;
            case NoticeConst.SC_KINGPEAKRANK_GET_DAYPOPULARITY:
               this.updateDayPlayerPopularity();
               this.updateRefreshCountdown();
               break;
            case NoticeConst.SC_KINGPEAKRANK_GET_TOTALPOPULARITY:
               this.updateTotalPopularity();
               this.updateRefreshCountdown();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_KINGPEAKRANK_GET_DAYCONTRIBUTION,NoticeConst.SC_KINGPEAKRANK_GET_DAYPOPULARITY,NoticeConst.SC_KINGPEAKRANK_GET_TOTALPOPULARITY];
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         this.onTabChange();
         this.updateRefreshCountdown();
      }
      
      private function closeHandler() : void
      {
         this._refresh_T.reset();
         this._award_T.reset();
      }
      
      private function onRefreshBtnClick(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         sendNotification(NoticeConst.KINGPEAKRANK_REFRESH_RANK,{
            "index":this.view.rank_tab.selectedIndex,
            "page":this.view.rankList.pageBtn.currentPage
         });
      }
      
      private function onExchangeShopBtnClick(param1:MouseEvent = null) : void
      {
         param1 && param1.stopImmediatePropagation();
         openModule(ModuleName.PEAKEDNESSWINDOW);
      }
      
      private function onRewardPreviewBtnClick(param1:MouseEvent = null) : void
      {
         param1.stopImmediatePropagation();
         this.openRewardPreviewWin();
      }
      
      private function openRewardPreviewWin() : void
      {
         var _loc1_:ContribPrizeWin = new ContribPrizeWin();
         PopUpCenter.addPopUp(ContribPrizeWin.NAME,_loc1_,true,true);
      }
      
      private function onDayContributionChangePage(param1:KingPeakRankEvent) : void
      {
         var _loc2_:int = int(param1.param);
         this.getDayContributionList(_loc2_);
      }
      
      private function getDayContributionList(param1:int) : void
      {
         sendNotification(NoticeConst.CS_KINGPEAKRANK_GET_DAYCONTRIBUTION,param1);
      }
      
      private function onTabChange(param1:Event = null) : void
      {
         var _loc2_:int = int(this.view.rank_tab.selectedIndex);
         switch(_loc2_)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               this.getDayContributionList(1);
               break;
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               this.updateDayPlayerPopularity();
               break;
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               this.updateTotalPopularity();
         }
      }
      
      private function updateDayContribution(param1:Boolean = false) : void
      {
         var _loc2_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         var _loc3_:RankListVO = _loc2_.dayContributeData;
         this.view.updateContribution(KingPeakRankUtil.TAB_DAY_CONTRIBUTION,_loc3_,param1);
         this.updateAwardCountdown();
      }
      
      private function updateDayPlayerPopularity() : void
      {
         var _loc1_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         var _loc2_:RankListVO = _loc1_.dayPopularData;
         if(!_loc2_)
         {
            sendNotification(NoticeConst.CS_KINGPEAKRANK_GET_DAYPOPULARITY);
            return;
         }
         this.view.updatePopularity(KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY,_loc2_);
         this.updateAwardCountdown();
      }
      
      private function updateTotalPopularity() : void
      {
         var _loc1_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         var _loc2_:RankListVO = _loc1_.totalPopularData;
         if(!_loc2_)
         {
            sendNotification(NoticeConst.CS_KINGPEAKRANK_GET_TOTALPOPULARITY);
            return;
         }
         this.view.updatePopularity(KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY,_loc2_);
         this.updateAwardCountdown();
      }
      
      private function updateRefreshCountdown() : void
      {
         var _loc1_:int = int(this.view.rank_tab.selectedIndex);
         var _loc2_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         this._refreshSecond = _loc2_.getRefreshCountDown(_loc1_);
         this.refreshTimer_Handler();
         if(this._refreshSecond > 0)
         {
            this._refresh_T.start();
         }
      }
      
      private function refreshTimer_Handler(param1:TimerEvent = null) : void
      {
         if(this._refreshSecond < 0)
         {
            this._refresh_T.reset();
            return;
         }
         this.view.updateRefreshCD(this._refreshSecond);
         --this._refreshSecond;
      }
      
      private function updateAwardCountdown() : void
      {
         var _loc1_:int = int(this.view.rank_tab.selectedIndex);
         var _loc2_:RankDataProxy = facade.retrieveProxy(RankDataProxy.NAME) as RankDataProxy;
         this._awardSecond = _loc2_.getAwardCountDown(_loc1_);
         this.awardTimer_Handler();
         if(this._awardSecond > 0)
         {
            this._award_T.start();
         }
      }
      
      private function awardTimer_Handler(param1:TimerEvent = null) : void
      {
         if(this._awardSecond < 0)
         {
            this._award_T.reset();
            this.updateAwardCountdown();
            return;
         }
         this.view.updateAwardCD(this._awardSecond);
         --this._awardSecond;
      }
   }
}

