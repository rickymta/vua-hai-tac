package game.modules.user.command
{
   import game.modules.user.model.HeroEquipItemProxy;
   import game.modules.user.model.RequestSendGiftADT;
   import game.mvc.AppFacade;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SendItemToHeroCommand extends SimpleCommand
   {
      
      public function SendItemToHeroCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:HeroEquipItemProxy = null;
         var _loc2_:RequestSendGiftADT = param1.getBody() as RequestSendGiftADT;
         if(_loc2_)
         {
            _loc3_ = AppFacade.instance.retrieveProxy(HeroEquipItemProxy.NAME) as HeroEquipItemProxy;
            _loc3_.addGoodWillByItem(_loc2_);
         }
      }
   }
}

