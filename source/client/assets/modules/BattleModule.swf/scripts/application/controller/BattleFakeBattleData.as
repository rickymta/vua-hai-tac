package application.controller
{
   import application.model.BattleDataProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BattleFakeBattleData extends SimpleCommand
   {
      
      public function BattleFakeBattleData()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         (AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy).fakeData();
      }
   }
}

