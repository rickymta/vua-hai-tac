package game.modules.worldboss
{
   import game.modules.worldboss.command.WorldBossCommand;
   import game.modules.worldboss.proxy.WorldBossProxy;
   import game.modules.worldboss.view.WorldBossCDPane;
   import game.modules.worldboss.view.WorldBossHeadPane;
   import game.modules.worldboss.view.WorldBossRankPane;
   import game.modules.worldboss.view.WorldBossRewardPane;
   import game.modules.worldboss.view.WorldBossStatisticsPane;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   
   public class WorldBossModule implements IModule
   {
      
      public function WorldBossModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(WorldBossCommand,NoticeConst.CS_WORLDBOSS_HITBOSS,NoticeConst.CS_BOSS_INSPIRE,NoticeConst.CS_BOSS_INSPIREBYGOLD,NoticeConst.CS_BOSS_REVIVE,NoticeConst.CS_BOSS_SUBCDTIME,NoticeConst.CS_BOSS_LEAVEBOSS,NoticeConst.CS_BOSS_OVER,NoticeConst.CS_BOSS_CANENTER,NoticeConst.CS_BOSS_CANTERCHECK,NoticeConst.IS_USE_LINEUP);
         AppFacade.instance.registerProxy(new WorldBossProxy());
         ModuleManager.instance.registModule(ModuleName.module_WorldBossCdPane,WorldBossCDPane);
         ModuleManager.instance.registModule(ModuleName.module_WorldBossHeaderPane,WorldBossHeadPane);
         ModuleManager.instance.registModule(ModuleName.module_WorldBossRankPane,WorldBossRankPane);
         ModuleManager.instance.registModule(ModuleName.module_WorldBossReward,WorldBossRewardPane);
         ModuleManager.instance.registModule(ModuleName.module_WorldBossStatistics,WorldBossStatisticsPane);
      }
      
      public function dispose() : void
      {
      }
   }
}

