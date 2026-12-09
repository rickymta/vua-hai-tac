package modules.activeStatistics
{
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import modules.activeStatistics.command.ActiveStatisticsCommand;
   import modules.activeStatistics.proxy.ActiveStatisticsProxy;
   
   public class ActiveStatisticsModule implements IModule
   {
      
      public function ActiveStatisticsModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(ActiveStatisticsCommand,NoticeConst.CS_ACTIVE_FETCHPRIZE,NoticeConst.CS_ACTIVE_GETACTIVEINFO);
         AppFacade.instance.registerProxy(new ActiveStatisticsProxy());
      }
      
      public function dispose() : void
      {
      }
   }
}

