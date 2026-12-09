package MVC.controler
{
   import MVC.model.TeamWarDataProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class RequestBattleListDataCommand extends SimpleCommand
   {
      
      public function RequestBattleListDataCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:TeamWarDataProxy = AppFacade.instance.retrieveProxy(TeamWarDataProxy.NAME) as TeamWarDataProxy;
         if(_loc2_)
         {
            _loc2_.requestBattleListData(1);
         }
      }
   }
}

