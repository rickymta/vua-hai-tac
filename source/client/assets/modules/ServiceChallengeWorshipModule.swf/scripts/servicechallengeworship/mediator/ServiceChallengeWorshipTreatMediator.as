package servicechallengeworship.mediator
{
   import game.data.PirateMediator;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import servicechallengeworship.view.ServiceChallengeWorshipTreat;
   
   public class ServiceChallengeWorshipTreatMediator extends PirateMediator
   {
      
      public static const NAME:String = "ServiceChallengeWorshipTreatMediator";
      
      private var _ui:ServiceChallengeWorshipTreat;
      
      private var datas:Array;
      
      public function ServiceChallengeWorshipTreatMediator(param1:String = null, param2:Object = null)
      {
         var xml:XML = null;
         var mediatorName:String = param1;
         var viewComponent:Object = param2;
         this.datas = [];
         super(mediatorName,viewComponent);
         this._ui = viewComponent as ServiceChallengeWorshipTreat;
         xml = XmlManager.worship.worship.(@id == 1)[0];
         xml.@color = "#FFFFFF";
         xml = XmlManager.worship.worship.(@id == 2)[0];
         xml.@color = "#00a8ff";
         xml = XmlManager.worship.worship.(@id == 3)[0];
         xml.@color = "#e400ff";
         this._ui.showHander = this.showHander;
         this._ui.list.addItems([{"type":1},{"type":2},{"type":3}]);
      }
      
      private function showHander(param1:* = null) : void
      {
         sendNotification(NoticeConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Array = null;
         var _loc3_:* = undefined;
         var _loc4_:* = undefined;
         switch(param1.getName())
         {
            case NoticeConst.SC_SERVICEOLYMPIC_GETWORSHIPUSERS:
               this.datas.length = 0;
               _loc2_ = [];
               for each(_loc3_ in param1.getBody())
               {
                  _loc2_.push(_loc3_);
               }
               _loc2_.length = 8;
               for each(_loc4_ in _loc2_)
               {
                  this.datas.unshift({
                     "type":_loc4_.worship_type,
                     "name":_loc4_.uname,
                     "uid":_loc4_.uid,
                     "lv":_loc4_.lv
                  });
               }
               this._ui.topList.clearAll();
               this._ui.topList.addItems(this.datas);
               break;
            case NoticeConst.SC_SERVICEOLYMPIC_WORSHIP:
               sendNotification(NoticeConst.CS_SERVICEOLYMPIC_GETWORSHIPUSERS);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_SERVICEOLYMPIC_GETWORSHIPUSERS,NoticeConst.SC_SERVICEOLYMPIC_WORSHIP];
      }
   }
}

