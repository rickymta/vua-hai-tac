package sailBoat.mvc.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import sailBoat.mvc.proxy.CabinProxy;
   
   public class BaseCabinCommand extends SimpleCommand
   {
      
      public function BaseCabinCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_CABIN_UPGRADE:
               (facade.retrieveProxy(CabinProxy.NAME) as CabinProxy).upgradeCabin(int(param1.getBody()));
         }
      }
   }
}

