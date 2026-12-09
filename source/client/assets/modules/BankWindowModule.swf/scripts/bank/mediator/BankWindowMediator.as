package bank.mediator
{
   import bank.command.BankCommand;
   import bank.proxy.BankProxy;
   import bank.view.BankWindow;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class BankWindowMediator extends PirateMediator
   {
      
      public static const NAME:String = "bank.mediator.BankWindowMediator";
      
      public function BankWindowMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.bankWin().showHander = this.showHandler;
      }
      
      public function bankWin() : BankWindow
      {
         return this.viewComponent as BankWindow;
      }
      
      private function showHandler(param1:Object = null) : void
      {
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_WORLD_BANK_IN,BankCommand);
         facade.registerCommand(NoticeConst.CS_WORLD_BANK_OUT,BankCommand);
         facade.registerProxy(new BankProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(BankProxy.NAME);
         facade.removeCommand(NoticeConst.CS_WORLD_BANK_IN);
         facade.removeCommand(NoticeConst.CS_WORLD_BANK_OUT);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_WORLD_BANK_IN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_WORLD_BANK_IN:
         }
      }
      
      private function initComp(param1:Object) : void
      {
      }
   }
}

