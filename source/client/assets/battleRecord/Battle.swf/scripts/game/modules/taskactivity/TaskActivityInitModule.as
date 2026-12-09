package game.modules.taskactivity
{
   import game.modules.taskactivity.commands.TaskActivityCommand;
   import game.modules.taskactivity.proxys.TaskActivityProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   public class TaskActivityInitModule implements IModule
   {
      
      public function TaskActivityInitModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerCommand(NoticeConst.TASKACTIVITY_GETINFO,TaskActivityCommand);
         AppFacade.instance.registerCommand(NoticeConst.TASKACTIVITY_REWARD,TaskActivityCommand);
         AppFacade.instance.registerCommand(NoticeConst.TASKACTIVITY_FINISHBYGOLD,TaskActivityCommand);
         AppFacade.instance.registerProxy(new TaskActivityProxy());
      }
      
      public function dispose() : void
      {
         AppFacade.instance.removeCommand(NoticeConst.TASKACTIVITY_GETINFO);
         AppFacade.instance.removeCommand(NoticeConst.TASKACTIVITY_REWARD);
         AppFacade.instance.removeCommand(NoticeConst.TASKACTIVITY_FINISHBYGOLD);
         AppFacade.instance.removeProxy(TaskActivityProxy.NAME);
      }
   }
}

