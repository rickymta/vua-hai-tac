package kingPeak.command
{
   import game.mvc.NoticeConst;
   import kingPeak.proxy.KingPeakMainSenceProxy;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class KingPeakMainSenceCommand extends SimpleCommand
   {
      
      public function KingPeakMainSenceCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:KingPeakMainSenceProxy = this.facade.retrieveProxy(KingPeakMainSenceProxy.NAME) as KingPeakMainSenceProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_GET_ELEMENTSYSTEM_INFO:
               _loc3_.getElementSysInfo();
         }
      }
   }
}

