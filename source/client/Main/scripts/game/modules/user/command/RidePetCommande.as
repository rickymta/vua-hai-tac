package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RidePetCommande extends SimpleCommand
   {
      
      public function RidePetCommande()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroEquipItemProxy = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_RIDE_INFO:
               _loc2_.rideInfo();
         }
      }
   }
}

