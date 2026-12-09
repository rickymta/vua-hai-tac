package everyDaySalary.mvc.controller
{
   import everyDaySalary.mvc.model.EveryDaySalaryProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class EveryDaySalaryCommand extends SimpleCommand
   {
      
      public function EveryDaySalaryCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         var _loc3_:EveryDaySalaryProxy = facade.retrieveProxy(EveryDaySalaryProxy.NAME) as EveryDaySalaryProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_EVERYDAYSALARY_GETINFO:
               _loc3_.getInfo();
               break;
            case NoticeConst.CS_EVERYDAYSALARY_GETSALARY:
               _loc3_.getSalary(_loc2_);
               break;
            case NoticeConst.CS_GET_ACHIEVEMENTS_POINTS + "everyDay":
               _loc3_.getAchievementsPoints();
         }
      }
   }
}

