package consumptiontotalmodule.mvc.view
{
   import consumptiontotalmodule.mvc.model.DataProxy;
   import consumptiontotalmodule.mvc.model.ServiceProxy;
   import consumptiontotalmodule.mvc.view.components.ConsumptionTotalWindow;
   import consumptiontotalmodule.mvc.view.components.InfoComp;
   import consumptiontotalmodule.mvc.view.components.RewardComp;
   import flash.events.Event;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ConsumptionTotalWindowMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "ConsumptionTotalCompBaseMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function ConsumptionTotalWindowMediator(param1:ConsumptionTotalWindow)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.win.addEventListener(this.win.EVENT_CLOSE,this._close);
         var _loc1_:InfoComp = new InfoComp();
         facade.registerMediator(new InfoCompMediator(_loc1_));
         this.win.info = _loc1_;
         var _loc2_:RewardComp = new RewardComp();
         facade.registerMediator(new RewardCompMediator(_loc2_));
         this.win.reward = _loc2_;
         this.win.showWaitData();
         checkDataAvialable(this._dataProxy.getDataSource);
         sendNotification(NoticeConst.CONSUMPTION_TOTAL_VO_XML_GET);
         sendNotification(NoticeConst.CONSUMPTION_TOTAL_VO_INFO_GET);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CONSUMPTION_TOTAL_VO_INIT_READY,NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_GET,NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_READY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.CONSUMPTION_TOTAL_VO_INIT_READY:
               this.win.hideWaitData();
               break;
            case NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_GET:
               this.win.showWaitData();
               break;
            case NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_READY:
               this.win.hideWaitData();
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData];
      }
      
      private function _close(param1:Event) : void
      {
         this._serviceProxy.removeSocketCallback();
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      public function get win() : ConsumptionTotalWindow
      {
         return viewComponent as ConsumptionTotalWindow;
      }
   }
}

