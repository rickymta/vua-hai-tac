package mediator
{
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.mediator.Mediator;
   
   public class FightConfigPannelMediatorOfTowerFight extends Mediator
   {
      
      public static const NAME:String = "FightConfigPannelMediator";
      
      public function FightConfigPannelMediatorOfTowerFight()
      {
         super(NAME);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
      }
      
      override public function listNotificationInterests() : Array
      {
         return [TowerFightNotifications.INI_TOWER_NPC_COMPONENT];
      }
   }
}

