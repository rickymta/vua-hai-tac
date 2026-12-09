package ordeal.mvc.module
{
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.events.ModuleEvent;
   import mmo.Core;
   import mmo.ui.control.PopUpCenter;
   import ordeal.mvc.control.PertnerOrdealMainCommand;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.proxy.PertnerOrdealMainProxy;
   import ordeal.mvc.view.PartnerOrdealHelpView;
   import ordeal.mvc.view.PartnerOrdealMainView;
   import ordeal.mvc.view.PartnerOrdealShopView;
   import org.puremvc.as3.interfaces.INotification;
   import util.openModule;
   
   public class PertnerOrdealMainMediator extends PirateMediator
   {
      
      public static const NAME:String = "ordeal.mvc.module.PertnerOrdealMainMediator";
      
      public function PertnerOrdealMainMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.View.addEventListener(ModuleEvent.modulePart_Show,this.onShowHandler);
      }
      
      protected function onShowHandler(param1:ModuleEvent) : void
      {
         this.View.removeEventListener(ModuleEvent.modulePart_Show,this.onShowHandler);
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this.initEvent();
         LevelInfo.getInstance().rewardList();
         openModule(ModuleName.PARTNER_TRIAL_RANK_WINDOW,false,null,false,false);
         sendNotification(NoticeConst.CS_PERTNERORDEAL_MAIN_INIT,{"isFight":false});
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PERTNERORDEAL_MAIN_INIT,NoticeConst.SC_PERTNERORDEAL_LEVEL_INIT,NoticeConst.SC_PERTNERORDEAL_RESET_LEVEL,NoticeConst.SC_PERTNERORDEAL_GETDAILYGIFT,NoticeConst.STAGE_RESIZE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:PertnerInfo = null;
         var _loc4_:Number = NaN;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PERTNERORDEAL_MAIN_INIT:
               this.View.setData(_loc2_);
               break;
            case NoticeConst.SC_PERTNERORDEAL_LEVEL_INIT:
               this.View.setLevelData(_loc2_);
               break;
            case NoticeConst.SC_PERTNERORDEAL_RESET_LEVEL:
               break;
            case NoticeConst.SC_PERTNERORDEAL_GETDAILYGIFT:
               _loc3_ = LevelInfo.getInstance().pertnerData;
               sendNotification(NoticeConst.SC_PERTNERORDEAL_MAIN_INIT,{
                  "socketData":_loc3_,
                  "isFight":true
               });
               break;
            case NoticeConst.STAGE_RESIZE:
               _loc4_ = Number(Core.stgW);
               this.View.setResize(_loc4_);
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PertnerOrdealMainProxy());
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_MAIN_INIT,PertnerOrdealMainCommand);
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_LEVEL_INIT,PertnerOrdealMainCommand);
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_RESET_LEVEL,PertnerOrdealMainCommand);
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_GETDAILYGIFT,PertnerOrdealMainCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PertnerOrdealMainProxy.NAME);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_MAIN_INIT);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_LEVEL_INIT);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_RESET_LEVEL);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_GETDAILYGIFT);
      }
      
      private function initEvent() : void
      {
         this.View.shopBtn.addEventListener(MouseEvent.CLICK,this.onShopHandler);
         this.View.bagBtn.addEventListener(MouseEvent.CLICK,this.onBagHandler);
         this.View.helpBtn.addEventListener(MouseEvent.CLICK,this.onHelpHandler);
         this.View.partnerBtn.addEventListener(MouseEvent.CLICK,this.onPartnerHandler);
      }
      
      protected function onPartnerHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,null,true,true));
      }
      
      protected function onHelpHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(PartnerOrdealHelpView.NAME,new PartnerOrdealHelpView(),true,true);
      }
      
      protected function onBagHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,true,true));
      }
      
      protected function onShopHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(PartnerOrdealShopView.NAME,new PartnerOrdealShopView(),true,true);
      }
      
      private function onFormationHandler(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.PEAKEDNESS_FORMATION_MODULE,ModuleParams.act_Open,null,true,true));
      }
      
      private function get View() : PartnerOrdealMainView
      {
         return getViewComponent() as PartnerOrdealMainView;
      }
   }
}

