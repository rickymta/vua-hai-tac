package command
{
   import game.mvc.AppFacade;
   import gameData.requestStruck.RequestGetNPCList;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import proxy.TowerFightProxy;
   
   public class Request_refresh_small_level_npc_list_command extends SimpleCommand
   {
      
      public function Request_refresh_small_level_npc_list_command()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestGetNPCList = param1.getBody() as RequestGetNPCList;
         var _loc3_:TowerFightProxy = AppFacade.instance.retrieveProxy(TowerFightProxy.NAME) as TowerFightProxy;
         if(_loc3_)
         {
            _loc3_.requestGetNPCList(_loc2_);
         }
      }
   }
}

