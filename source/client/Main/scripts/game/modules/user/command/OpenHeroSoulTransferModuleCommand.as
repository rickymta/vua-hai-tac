package game.modules.user.command
{
   import game.modules.user.mediator.HeroSoulTransferMediator;
   import game.modules.user.mediator.HeroSoulTransferWindowMediator;
   import game.modules.user.model.SoulTransferProxy;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class OpenHeroSoulTransferModuleCommand extends SimpleCommand
   {
      
      public function OpenHeroSoulTransferModuleCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:HeroSoulTransferMediator = null;
         var _loc3_:SoulTransferProxy = null;
         if(!AppFacade.instance.hasMediator(HeroSoulTransferMediator.NAME))
         {
            _loc2_ = new HeroSoulTransferMediator();
            AppFacade.instance.registerMediator(_loc2_);
         }
         else
         {
            _loc2_ = AppFacade.instance.retrieveMediator(HeroSoulTransferMediator.NAME) as HeroSoulTransferMediator;
         }
         if(!AppFacade.instance.hasMediator(HeroSoulTransferWindowMediator.NAME))
         {
            AppFacade.instance.registerMediator(new HeroSoulTransferWindowMediator());
         }
         if(!AppFacade.instance.hasProxy(SoulTransferProxy.NAME))
         {
            _loc3_ = new SoulTransferProxy();
            AppFacade.instance.registerProxy(_loc3_);
         }
         else
         {
            _loc3_ = AppFacade.instance.retrieveProxy(SoulTransferProxy.NAME) as SoulTransferProxy;
         }
         _loc2_.ini();
      }
   }
}

