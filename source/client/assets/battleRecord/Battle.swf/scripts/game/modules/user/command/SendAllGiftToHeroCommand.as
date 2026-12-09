package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.user.model.RequestSendAllGiftADT;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SendAllGiftToHeroCommand extends SimpleCommand
   {
      
      public function SendAllGiftToHeroCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:HeroEquipItemProxy = null;
         var _loc2_:RequestSendAllGiftADT = param1.getBody() as RequestSendAllGiftADT;
         if(_loc2_)
         {
            _loc3_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
            _loc3_.sendAllGiftToHero(_loc2_);
         }
      }
   }
}

