package partnerTrialRank.mvc.mediator
{
   import game.data.PirateMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import org.puremvc.as3.interfaces.INotification;
   import partnerTrialRank.mvc.command.RankCommand;
   import partnerTrialRank.mvc.proxy.DataProxy;
   import partnerTrialRank.mvc.view.PartnerTrialRankView;
   
   public class PartnerTrialRankMediator extends PirateMediator
   {
      
      public static const NAME:String = "partnerTrialRank.mvc.mediator.PartnerTrialRankMediator";
      
      private var view:PartnerTrialRankView;
      
      public function PartnerTrialRankMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.view = param1 as PartnerTrialRankView;
         this.view.showHandler = this.showHandler;
         this.view.closeHandler = this.closeHandler;
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.CS_PARTNERTRIAL_GET_RANKINFO,RankCommand);
      }
      
      override public function onRemove() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.CS_PARTNERTRIAL_GET_RANKINFO);
      }
      
      override protected function dataSource() : Array
      {
         return [];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PERTNERORDEAL_MAIN_INIT:
               this.checkOver();
               break;
            case NoticeConst.SC_PARTNERTRIAL_GET_RANKINFO:
               this.updatePartnerTrialRankInfo();
               break;
            case NoticeConst.STAGE_RESIZE:
               this.resizePosition();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PARTNERTRIAL_GET_RANKINFO,NoticeConst.SC_PERTNERORDEAL_MAIN_INIT,NoticeConst.STAGE_RESIZE];
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.checkOver);
      }
      
      private function checkOver() : void
      {
         sendNotification(NoticeConst.CS_PARTNERTRIAL_GET_RANKINFO);
         this.resizePosition();
      }
      
      private function closeHandler() : void
      {
      }
      
      private function updatePartnerTrialRankInfo() : void
      {
         var _loc1_:DataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this.view.rank_pane.updateRankList(_loc1_.rankList);
         this.view.rank_pane.updateSelfRank(_loc1_.selfRank);
      }
      
      private function resizePosition() : void
      {
         this.view.x = Core.stgW - this.view.posWidth;
         this.view.y = Core.stgH - 560;
      }
   }
}

