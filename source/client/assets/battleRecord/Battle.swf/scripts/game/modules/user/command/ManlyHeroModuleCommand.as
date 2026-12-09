package game.modules.user.command
{
   import game.modules.user.mediator.ManlyWindowMediator;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ManlyHeroModuleCommand extends SimpleCommand
   {
      
      public function ManlyHeroModuleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ManlyWindowMediator = null;
         if(!AppFacade.instance.hasMediator(ManlyWindowMediator.NAME))
         {
            _loc2_ = new ManlyWindowMediator();
            AppFacade.instance.registerMediator(_loc2_);
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveMediator(ManlyWindowMediator.NAME) as ManlyWindowMediator;
         }
         if(!AppFacade.instance.hasMediator(ManlyWindowMediator.NAME))
         {
            AppFacade.instance.registerMediator(new ManlyWindowMediator());
         }
         _loc2_.ini();
      }
   }
}

