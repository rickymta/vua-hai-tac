package collections.mediator
{
   import collections.proxy.CollectionProxy;
   import collections.view.CollectionsWindow;
   import game.data.PirateMediator;
   import game.data.collections.CollectionModel;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CollectionsMediator extends PirateMediator
   {
      
      public static const NAME:String = "CollectionsMediator";
      
      private var _ui:CollectionsWindow;
      
      public function CollectionsMediator(viewComponent:Object = null)
      {
         super(NAME,viewComponent);
         this._ui = viewComponent as CollectionsWindow;
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new CollectionProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(CollectionProxy.NAME);
      }
      
      override public function handleNotification(notification:INotification) : void
      {
         var data:Object = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_GET_PIRATE_COLLECTION_INFO:
               this._ui.setData(data as CollectionModel);
            case NoticeConst.SC_ACTIVATE_PIRATE_COLLECTION:
               this._ui.updateActivation(int(data));
               break;
            case NoticeConst.SC_GET_PIRATE_REFRESH_UPGRADE_INFO:
               this._ui.refreshTeamAttributes();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_PIRATE_COLLECTION_INFO,NoticeConst.SC_ACTIVATE_PIRATE_COLLECTION,NoticeConst.SC_GET_PIRATE_REFRESH_UPGRADE_INFO];
      }
   }
}

