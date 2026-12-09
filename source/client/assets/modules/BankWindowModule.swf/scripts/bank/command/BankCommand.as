package bank.command
{
   import bank.proxy.BankProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class BankCommand extends SimpleCommand
   {
      
      public function BankCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:BankProxy = facade.retrieveProxy(BankProxy.NAME) as BankProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_WORLD_BANK_IN:
               _loc2_.inGold(_loc3_.goldNum);
               break;
            case NoticeConst.CS_WORLD_BANK_OUT:
               _loc2_.outGold(_loc3_.goldNum);
         }
      }
   }
}

