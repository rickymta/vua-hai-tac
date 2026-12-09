package collections.mediator
{
   import collections.view.upgrade.UpgradePopup;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class UpgradeMediator extends PirateMediator
   {
      
      public static const NAME:String = "UpgradeMediator";
      
      private var _ui:UpgradePopup;
      
      public function UpgradeMediator(viewComponent:Object = null)
      {
         super(NAME,viewComponent);
         this._ui = viewComponent as UpgradePopup;
      }
      
      override public function handleNotification(notification:INotification) : void
      {
         var data:Object = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.SC_GET_PIRATE_REFRESH_UPGRADE_INFO:
               this._ui.refresh(data);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_PIRATE_REFRESH_UPGRADE_INFO];
      }
   }
}

