package prize.view
{
   import game.manager.UIManager;
   import game.modules.getPrize.GetPrizeWindow;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import prize.event.PrizeEvent;
   import prize.mediator.PrizeMediator;
   import prize.proxy.PrizeProxy;
   import prize.view.ui.copyList.CopyListMc;
   import prize.view.ui.prizeList.PrizeListMc;
   
   public class PrizeWindow extends PopUpWindow
   {
      
      private var _copyListMc:CopyListMc;
      
      private var _prizeListMc:PrizeListMc;
      
      public var getRewardWindow:GetPrizeWindow;
      
      public function PrizeWindow()
      {
         super(776,524);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_copyPrize").bitmapData);
         this._copyListMc = new CopyListMc();
         this._copyListMc.x = 4;
         pane.addChild(this._copyListMc);
         this._prizeListMc = new PrizeListMc();
         this._prizeListMc.x = 194;
         pane.addChild(this._prizeListMc);
         this.init();
         AppFacade.instance.registerMediator(new PrizeMediator(this));
      }
      
      private function init() : void
      {
         this.getRewardWindow = new GetPrizeWindow();
         this._copyListMc.addEventListener(PrizeEvent.SELECT_COPY,this.selCopyHandler);
         this._prizeListMc.addEventListener(PrizeEvent.SELECT_BOX,this.clickBoxHandler);
      }
      
      public function setCopys(param1:Array, param2:int) : void
      {
         this._copyListMc.setCopyListInfo(param1,param2);
      }
      
      public function setPrizeInfo(param1:Object) : void
      {
         this._prizeListMc.setStarRate(param1.curStar,param1.maxStar);
         this._prizeListMc.setCopyBox(param1.boxInfo,param1.boxScore,param1.boxIsGetPrize,param1.curStar);
         this._prizeListMc.setCopyProgress(param1.rate,param1.copyCompleteStar);
         this._prizeListMc.setAppraiseInfo(param1.appraiseInfo,param1.appraiseResult);
         this._prizeListMc.setChallengeInfo(param1.challengeInfo,param1.chanllengeResult);
         this._prizeListMc.setSpecialInfo(param1.specialInfo,param1.specialResult);
      }
      
      public function setGetPrizeBox(param1:int) : void
      {
         this._prizeListMc.setGetBoxStatus(param1);
      }
      
      private function selCopyHandler(param1:PrizeEvent) : void
      {
         this.dispatchEvent(new PrizeEvent(PrizeEvent.SELECT_COPY,param1.selectId));
      }
      
      private function clickBoxHandler(param1:PrizeEvent) : void
      {
         this.dispatchEvent(new PrizeEvent(PrizeEvent.SELECT_BOX,param1.selectId));
      }
      
      override public function get posHeight() : Number
      {
         return 524;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         var _loc1_:PrizeProxy = AppFacade.instance.retrieveProxy(PrizeProxy.NAME) as PrizeProxy;
         _loc1_.clearCopyInfoMap();
         AppFacade.instance.removeMediator(PrizeMediator.NAME);
      }
   }
}

