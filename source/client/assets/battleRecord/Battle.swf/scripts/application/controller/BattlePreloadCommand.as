package application.controller
{
   import application.model.BattlePreLoadProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public final class BattlePreloadCommand extends SimpleCommand
   {
      
      public function BattlePreloadCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         if(!AppFacade.instance.hasProxy(BattlePreLoadProxy.NAME))
         {
            AppFacade.instance.registerProxy(new BattlePreLoadProxy());
         }
      }
   }
}

