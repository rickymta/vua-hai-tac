package MVC.controler
{
   import MVC.model.TeamWarDataProxy;
   import game.mvc.AppFacade;
   import netRequestStruck.RequestOneBattleStruck;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RequestOneBattleDataCommand extends SimpleCommand
   {
      
      public function RequestOneBattleDataCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:RequestOneBattleStruck = null;
         var _loc3_:TeamWarDataProxy = null;
         switch(param1.getName())
         {
            case NOTIFACATION_NAMES.GET_ONE_BATTLE_DATA:
               _loc2_ = param1.getBody() as RequestOneBattleStruck;
               _loc3_ = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
               if(Boolean(_loc3_) && Boolean(_loc2_) && _loc2_.toArray().length == 2)
               {
                  _loc3_.requestBattleData(_loc2_.battleid,_loc2_.stageid);
               }
         }
      }
   }
}

