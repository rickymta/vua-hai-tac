package Sweepstakes.command
{
   import Sweepstakes.proxy.SweepstakeProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class SweepstakeCommand extends SimpleCommand
   {
      
      public function SweepstakeCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:SweepstakeProxy = facade.retrieveProxy(SweepstakeProxy.NAME) as SweepstakeProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.CS_SWEEPSTAKESGETINFO:
               _loc2_.getInfo();
               break;
            case NoticeConst.CS_WRAP_SWEEPSTAKE:
               _loc2_.sweepWorp(_loc3_);
               break;
            case NoticeConst.CS_WRAP_ALLSWEEPSTAKE:
               _loc2_.allSweep();
               break;
            case NoticeConst.CS_WRAP_SWEEPSTAKEANOTHER:
               _loc2_.antherSweep(_loc3_);
               break;
            case NoticeConst.CS_WRAP_SWEEPSTAKEBENCH:
               _loc2_.benchSweep(_loc3_);
         }
      }
   }
}

