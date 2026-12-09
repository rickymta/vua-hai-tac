package ordeal.mvc.module
{
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import ordeal.mvc.control.PertnerOrdealGiftCommand;
   import ordeal.mvc.data.LevelInfo;
   import ordeal.mvc.data.PertnerInfo;
   import ordeal.mvc.proxy.PertnerOrdealGiftProxy;
   import ordeal.mvc.view.PartnerOrdealGiftView;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PertnerOrdealGiftMediator extends PirateMediator
   {
      
      public static const NAME:String = "ordeal.mvc.module.PertnerOrdealGiftMediator";
      
      private var _data:Object;
      
      public function PertnerOrdealGiftMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.View.showHander = this.onShowHandler;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_PERTNERORDEAL_GIFT_INIT,NoticeConst.SC_PERTNERORDEAL_GET_BOSS_GIFT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc3_:int = 0;
         var _loc4_:PertnerInfo = null;
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_PERTNERORDEAL_GIFT_INIT:
               this.View.initState(_loc2_);
               break;
            case NoticeConst.SC_PERTNERORDEAL_GET_BOSS_GIFT:
               _loc3_ = int(_loc2_);
               _loc4_ = LevelInfo.getInstance().pertnerData;
               sendNotification(NoticeConst.SC_PERTNERORDEAL_MAIN_INIT,{
                  "socketData":_loc4_,
                  "isFight":true
               });
               sendNotification(NoticeConst.CS_PERTNERORDEAL_GIFT_INIT,{"level":_loc3_});
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new PertnerOrdealGiftProxy());
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_GIFT_INIT,PertnerOrdealGiftCommand);
         facade.registerCommand(NoticeConst.CS_PERTNERORDEAL_GET_BOSS_GIFT,PertnerOrdealGiftCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_GIFT_INIT);
         facade.removeCommand(NoticeConst.CS_PERTNERORDEAL_GET_BOSS_GIFT);
         facade.removeProxy(PertnerOrdealGiftProxy.NAME);
      }
      
      protected function onShowHandler(param1:Object) : void
      {
         this._data = param1;
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         var _loc1_:int = LevelInfo.getInstance().level;
         this.View.setData(this._data);
         sendNotification(NoticeConst.CS_PERTNERORDEAL_GIFT_INIT,{"level":_loc1_});
      }
      
      private function get View() : PartnerOrdealGiftView
      {
         return getViewComponent() as PartnerOrdealGiftView;
      }
   }
}

