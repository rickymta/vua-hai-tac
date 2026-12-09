package pushtowerfight.mediator
{
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.model.ServiceProxy;
   import pushtowerfight.view.RankList;
   
   public class PushRankListMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "PushRankListMediator";
      
      private var _dataProxy:DataProxy;
      
      private var _serverProxy:ServiceProxy;
      
      private var _type:int = 0;
      
      public function PushRankListMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().addEventListener(RankList.DATAEVENT,this.pageNavigateHandler);
         this.getView().freshBtn.addEventListener(MouseEvent.CLICK,this.freshHandler);
      }
      
      private function freshHandler(param1:MouseEvent) : void
      {
         this._type = 0;
         this._dataProxy.dataVO.topCurrentPage[0] = 1;
         this._dataProxy.dataVO.topCurrentPage[1] = 1;
         this._serverProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._serverProxy.rank(1,1);
         this._serverProxy.rank(2,1);
         this.getView().setBtn();
      }
      
      private function pageNavigateHandler(param1:BaseEvent) : void
      {
         this._type = param1.data.type;
         var _loc2_:int = 1;
         if(param1.data.type == 0)
         {
            _loc2_ = 2;
         }
         this._serverProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this._serverProxy.rank(_loc2_,param1.data.page);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.PUSH_TOWER_TOP];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.PUSH_TOWER_TOP:
               this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
               this.getView().showView(this._dataProxy.dataVO,this._type);
         }
      }
      
      public function getView() : RankList
      {
         return this.viewComponent as RankList;
      }
   }
}

