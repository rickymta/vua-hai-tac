package peakedness.mvc.command
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import peakedness.mvc.proxy.PeakednessFormationProxy;
   
   public class PeakednessFormationCommand extends SimpleCommand
   {
      
      public function PeakednessFormationCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:PeakednessFormationProxy = facade.retrieveProxy(PeakednessFormationProxy.NAME) as PeakednessFormationProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_PEAKEDNESS_FORMATION_GETINFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_PEAKEDNESS_FORMATION_SETFORMATION:
               _loc2_.setFormation(_loc3_);
         }
      }
   }
}

