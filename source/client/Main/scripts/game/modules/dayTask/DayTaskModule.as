package game.modules.dayTask
{
   import game.modules.dayTask.command.DayTaskCommand;
   import game.modules.dayTask.proxy.DayTaskProxy;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   
   public class DayTaskModule implements IModule
   {
      
      public function DayTaskModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(DayTaskCommand,NoticeConst.CS_DAYTASK_ACCEPT,NoticeConst.CS_DAYTASK_FINISH,NoticeConst.CS_DAYTASK_FREE,NoticeConst.CS_DAYTASK_GETREWARD,NoticeConst.CS_DAYTASK_REFRESHTASKFORGOLD,NoticeConst.CS_DAYTASK_UPLEVEL,NoticeConst.CS_DAYTASK_GETINFO,NoticeConst.CS_DAYTASK_NOWFINISH);
         AppFacade.instance.registerProxy(new DayTaskProxy());
      }
      
      public function dispose() : void
      {
      }
   }
}

