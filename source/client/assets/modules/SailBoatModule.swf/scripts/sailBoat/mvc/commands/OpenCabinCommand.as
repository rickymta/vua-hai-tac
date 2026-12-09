package sailBoat.mvc.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import sailBoat.mvc.proxy.CabinProxy;
   
   public class OpenCabinCommand extends SimpleCommand
   {
      
      public function OpenCabinCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_OPEN_SAILBOAT_CABIN:
               (facade.retrieveProxy(CabinProxy.NAME) as CabinProxy).openCabin(int(param1.getBody()));
               break;
            case NoticeConst.CS_REFIT_SAILBOAT:
               (facade.retrieveProxy(CabinProxy.NAME) as CabinProxy).refitCabin();
         }
      }
   }
}

