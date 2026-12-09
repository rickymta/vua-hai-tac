package game.modules.user.command
{
   import game.modules.user.mediator.ManlyTwoTransferWindowMediator;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class ManlyTwoHeroWindowCommand extends SimpleCommand
   {
      
      public function ManlyTwoHeroWindowCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ManlyTwoTransferWindowMediator = null;
         if(!AppFacade.instance.hasMediator(ManlyTwoTransferWindowMediator.NAME))
         {
            _loc2_ = new ManlyTwoTransferWindowMediator();
            AppFacade.instance.registerMediator(_loc2_);
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveMediator(ManlyTwoTransferWindowMediator.NAME) as ManlyTwoTransferWindowMediator;
         }
         if(!AppFacade.instance.hasMediator(ManlyTwoTransferWindowMediator.NAME))
         {
            AppFacade.instance.registerMediator(new ManlyTwoTransferWindowMediator());
         }
         _loc2_.ini();
      }
   }
}

