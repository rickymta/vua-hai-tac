package attackongeneralsteammodule.mvc.view
{
   import attackongeneralsteammodule.mvc.controller.AttackGetPrizeCommand;
   import attackongeneralsteammodule.mvc.model.AttackGetPrizeProxy;
   import attackongeneralsteammodule.mvc.view.components.ConscribeHeroSence;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class ConscribeHeroSenceMediator extends PirateMediator
   {
      
      public static const NAME:String = "ConscribeHeroSenceMediator";
      
      public function ConscribeHeroSenceMediator(param1:Object = null)
      {
         super(NAME,param1);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_ATTACKGETHERO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.SC_ATTACKGETHERO:
               this.getView().setBtnState();
         }
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new AttackGetPrizeProxy());
         facade.registerCommand(NoticeConst.CS_ATTACKGETHERO,AttackGetPrizeCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(AttackGetPrizeProxy.NAME);
         facade.removeCommand(NoticeConst.CS_ATTACKGETHERO);
      }
      
      public function getView() : ConscribeHeroSence
      {
         return this.viewComponent as ConscribeHeroSence;
      }
   }
}

