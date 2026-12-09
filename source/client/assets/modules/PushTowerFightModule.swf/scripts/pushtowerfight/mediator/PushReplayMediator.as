package pushtowerfight.mediator
{
   import game.data.PirateMediator;
   import org.puremvc.as3.interfaces.IMediator;
   import pushtowerfight.model.DataProxy;
   import pushtowerfight.view.ReplayWindow;
   
   public class PushReplayMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "PushReplayMediator";
      
      private var _dataProxy:DataProxy;
      
      public function PushReplayMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
      }
      
      public function show(param1:Object) : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this.getView().setData(this._dataProxy.dataVO);
      }
      
      public function getView() : ReplayWindow
      {
         return this.viewComponent as ReplayWindow;
      }
   }
}

