package game.modules.pirateArena
{
   import game.modules.pirateArena.command.pirateArenaCommand;
   import game.modules.pirateArena.proxy.PirateArenaProxy;
   import game.modules.pirateArena.view.IntegralSettlementUI;
   import game.modules.pirateArena.view.PirateArenaWin;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   
   public class PirateArenaModule implements IModule
   {
      
      public function PirateArenaModule()
      {
         super();
      }
      
      public function init() : void
      {
         AppFacade.instance.registerMultiCommand(pirateArenaCommand,NoticeConst.CS_FIGHTINGRANK_INIT,NoticeConst.SEND_BULLFIGHTARENACHANGEFORMATION);
         AppFacade.instance.registerProxy(new PirateArenaProxy());
         ModuleManager.instance.registModule(ModuleName.MODULE_PIRATE_ARENA_WIN,PirateArenaWin);
         ModuleManager.instance.registModule(ModuleName.MODULE_INTEGRALSETTLEMENT,IntegralSettlementUI);
      }
      
      public function dispose() : void
      {
      }
   }
}

