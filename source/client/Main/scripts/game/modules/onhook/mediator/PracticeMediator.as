package game.modules.onhook.mediator
{
   import game.data.PirateMediator;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.modules.onhook.proxy.PracticeProxy;
   import org.puremvc.as3.interfaces.INotification;
   
   public class PracticeMediator extends PirateMediator
   {
      
      public static const NAME:String = "PracticeMediator";
      
      public function PracticeMediator(param1:String = null, param2:Object = null)
      {
         super(NAME,param2);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:PracticeProxy = null;
         switch(param1.getName())
         {
            case OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step14):
               _loc2_ = facade.retrieveProxy(PracticeProxy.NAME) as PracticeProxy;
               _loc2_.createTimer(0);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [OpenSwitchEnum.getNoticeName(OpenSwitchEnum.step14)];
      }
   }
}

