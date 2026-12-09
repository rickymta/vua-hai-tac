package bloodwar.mediator
{
   import bloodwar.proxy.BloodWarProxy;
   import bloodwar.view.BloodWarExitWindow;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class BloodWarExitMediator extends PirateMediator
   {
      
      public static var NAME:String = "BloodWarExitMediator";
      
      private var _ui:BloodWarExitWindow;
      
      public function BloodWarExitMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
         this._ui = param2 as BloodWarExitWindow;
         this._ui.showHander = this.showHander;
         this._ui.myCloseBtn.addEventListener(MouseEvent.CLICK,this.onExit);
      }
      
      protected function onExit(param1:MouseEvent) : void
      {
         sendNotification(NoticeConst.CLOSE_BLOOD_WAR);
      }
      
      private function showHander(param1:Object) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         _loc2_.windowMustOpen = true;
         this._ui.tipLabel.text = StringUtil.substitute(Globalization.getString("bloodwar.56"),param1[0]);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.RE_BLOOD_WAR_INIT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:BloodWarProxy = this.facade.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         switch(param1.getName())
         {
            case NoticeConst.RE_BLOOD_WAR_INIT:
         }
      }
      
      override public function onRemove() : void
      {
         this._ui = null;
         super.onRemove();
      }
   }
}

