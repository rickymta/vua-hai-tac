package peakedness.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import peakedness.proxy.PeakednessProxy;
   
   public class PeakednessCommand extends SimpleCommand
   {
      
      public function PeakednessCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PeakednessProxy = facade.retrieveProxy(PeakednessProxy.NAME) as PeakednessProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PEAKEDNESS_GETINFO:
               _loc2_.getInfo(_loc3_);
               break;
            case NoticeConst.CS_EXCHANGESHOP_EXITEM:
               _loc2_.exchangeInfo(_loc3_);
         }
      }
   }
}

