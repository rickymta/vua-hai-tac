package recharge.mediator
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   import recharge.RechargeWindow;
   
   public class ChargingMediator extends Mediator
   {
      
      public static const NAME:String = "ChargingMediator";
      
      private var _view:RechargeWindow;
      
      public function ChargingMediator(param1:RechargeWindow)
      {
         super(NAME);
         this._view = param1;
      }
      
      public function showHandler(param1:*) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHARITY_GETCHARITYINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_CHARITY_GETCHARITYINFO:
               this._view.update();
         }
      }
   }
}

