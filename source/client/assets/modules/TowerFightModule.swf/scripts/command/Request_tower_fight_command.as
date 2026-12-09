package command
{
   import game.mvc.AppFacade;
   import gameData.requestStruck.RequestFightADT;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import proxy.TowerFightProxy;
   
   public class Request_tower_fight_command extends SimpleCommand
   {
      
      public function Request_tower_fight_command()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestFightADT = param1.getBody() as RequestFightADT;
         var _loc3_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         if(_loc3_)
         {
            _loc3_.requestTowerFight(_loc2_);
         }
      }
   }
}

