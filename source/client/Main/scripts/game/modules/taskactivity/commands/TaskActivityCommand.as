package game.modules.taskactivity.commands
{
   import game.modules.taskactivity.proxys.TaskActivityProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class TaskActivityCommand extends SimpleCommand
   {
      
      public static const NAME:String = "TaskActivityCommand";
      
      public function TaskActivityCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc4_:int = 0;
         _loc2_ = param1.getBody();
         if(!AppFacade.instance.hasProxy(TaskActivityProxy.NAME))
         {
            AppFacade.instance.registerProxy(new TaskActivityProxy());
         }
         var _loc3_:TaskActivityProxy = AppFacade.instance.retrieveProxy(TaskActivityProxy.NAME) as TaskActivityProxy;
         switch(param1.getName())
         {
            case NoticeConst.TASKACTIVITY_GETINFO:
               _loc3_.getInfo(_loc2_);
               break;
            case NoticeConst.TASKACTIVITY_REWARD:
               _loc4_ = int(_loc2_[0]);
               _loc3_.getReward(_loc4_,int(_loc2_[1]));
               break;
            case NoticeConst.TASKACTIVITY_FINISHBYGOLD:
               _loc4_ = int(_loc2_[0]);
               _loc3_.finishByGold(_loc4_,int(_loc2_[1]));
               break;
            default:
               throw new Error("don\'t found [" + param1.getName() + "] function");
         }
      }
   }
}

