package game.modules
{
   import game.modules.PackPassWordLock.PackPassWordLockModule;
   import game.modules.activity.view.win.guildBattle.GuildMemberWin;
   import game.modules.activity.view.win.prize.GuildDefendPrizeWin;
   import game.modules.activity.view.win.prize.StrongWorldPrizeWin;
   import game.modules.activity.view.win.prize.TeamChallengePrizeWin;
   import game.modules.activity.view.win.prize.WorldTreePrizeWin;
   import game.modules.bag.ui.BagPanel;
   import game.modules.bag.ui.DepotBagPanel;
   import game.modules.dayTask.DayTaskModule;
   import game.modules.dayTask.view.DayTaskWindow;
   import game.modules.donateItem.win.DonateItemBagWin;
   import game.modules.donateItem.win.DonateItemsWin;
   import game.modules.elementLevelUp.view.ElementLevelUpWin;
   import game.modules.gift.GetGiftInfoWin;
   import game.modules.guildClub.view.ConfigFeastTimesWindow;
   import game.modules.guildClub.view.ConfigFeastWindow;
   import game.modules.guildClub.view.DonateWindow;
   import game.modules.guildClub.view.FeastCountdown;
   import game.modules.guildClub.view.FeastTips;
   import game.modules.guildClub.view.guildDefend.GuildDefendCdPane;
   import game.modules.guildClub.view.guildDefend.GuildDefendOverPane;
   import game.modules.guildClub.view.guildDefend.GuildDefendRankPane;
   import game.modules.mainUI.view.BottomCapabilityModule;
   import game.modules.mainUI.view.ChargeReturnWin;
   import game.modules.mainUI.view.LatestActivityModule;
   import game.modules.mainUI.view.NoticeWin;
   import game.modules.mainUI.view.SpecialButtonModule;
   import game.modules.mainUI.view.StrengthenBarModule;
   import game.modules.mainUI.view.TopCapabilityModule;
   import game.modules.mainUI.view.UserStateModule;
   import game.modules.mainUI.view.ValuabelBookModule;
   import game.modules.newworldmine.mvc.view.components.NewWorldMineComp;
   import game.modules.otherUser.OtherUserInfoBox;
   import game.modules.pirateArena.PirateArenaModule;
   import game.modules.pointExchange.view.ShopExchangeWin;
   import game.modules.research.view.ResearchWin;
   import game.modules.seaSoul.view.SeaSoulScene;
   import game.modules.shopBuy.KongBellyShopWin;
   import game.modules.store.view.ShopPanelWindow;
   import game.modules.task.view.NPCDialogWindow;
   import game.modules.task.view.StoryWindow;
   import game.modules.task.view.TaskInfoWin;
   import game.modules.task.view.TrackingWin;
   import game.modules.taskactivity.TaskActivityInitModule;
   import game.modules.town.MapModule;
   import game.modules.user.view.HeroInfoBoard.HeroesInfoMainPanel;
   import game.modules.world.view.CampShipInfoWindow;
   import game.modules.world.view.GroupPortCampWindow;
   import game.modules.world.view.GroupSelectWindow;
   import game.modules.world.view.LookResWindow;
   import game.modules.world.view.OrderWindow;
   import game.modules.world.view.PortCampWindow;
   import game.modules.world.view.PortShipScene;
   import game.modules.world.view.QuarryInfoWindow;
   import game.modules.world.view.WorldMapScene;
   import game.modules.world.view.WorldResourcesScene;
   import game.modules.world.view.WorldResourcesWindow;
   import game.modules.worldboss.WorldBossModule;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.mvc.module.events.ModuleEvent;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class StartUpCommand extends SimpleCommand
   {
      
      public function StartUpCommand()
      {
         super();
      }
      
      public static function moduleLoaded(param1:ModuleEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,param1.data as ModuleParams);
      }
      
      override public function execute(param1:INotification) : void
      {
         ModuleManager.instance.addEventListener(ModuleEvent.moduleLoaded,StartUpCommand.moduleLoaded);
         ModuleManager.instance.registModule(ModuleName.Store_ShopPanelWindow,ShopPanelWindow);
         ModuleManager.instance.registModule(ModuleName.module_backPack,BagPanel);
         ModuleManager.instance.registModule(ModuleName.module_Depot,DepotBagPanel);
         ModuleManager.instance.registModule(ModuleName.module_NPCDialog,NPCDialogWindow);
         ModuleManager.instance.registModule(ModuleName.module_TaskTrack,TrackingWin);
         ModuleManager.instance.registModule(ModuleName.module_TaskWin,TaskInfoWin);
         ModuleManager.instance.registModule(ModuleName.module_StoryWin,StoryWindow);
         ModuleManager.instance.registModule(ModuleName.module_TopButtonModule,TopCapabilityModule);
         ModuleManager.instance.registModule(ModuleName.module_TopReforceBarModule,StrengthenBarModule);
         ModuleManager.instance.registModule(ModuleName.module_TopSpecialButtonModule,SpecialButtonModule);
         ModuleManager.instance.registModule(ModuleName.RECHARGE_MODULE,ChargeReturnWin);
         ModuleManager.instance.registModule(ModuleName.module_BottomButtonModule,BottomCapabilityModule);
         ModuleManager.instance.registModule(ModuleName.module_ValuableBook,ValuabelBookModule);
         ModuleManager.instance.registModule(ModuleName.module_UserStateModule,UserStateModule);
         ModuleManager.instance.registModule(ModuleName.module_worldResourceWindow,WorldResourcesWindow);
         ModuleManager.instance.registModule(ModuleName.module_PortCampWindow,PortCampWindow);
         ModuleManager.instance.registModule(ModuleName.module_QuarryInfoWindow,QuarryInfoWindow);
         ModuleManager.instance.registModule(ModuleName.module_CampShipInfoWindow,CampShipInfoWindow);
         ModuleManager.instance.registModule(ModuleName.module_OrderWindow,OrderWindow);
         ModuleManager.instance.registModule(ModuleName.module_WorldResourcesScene,WorldResourcesScene);
         ModuleManager.instance.registModule(ModuleName.module_WorldPortShipScene,PortShipScene);
         ModuleManager.instance.registModule(ModuleName.module_WorldMapScene,WorldMapScene);
         ModuleManager.instance.registModule(ModuleName.module_GroupPortCampWindow,GroupPortCampWindow);
         ModuleManager.instance.registModule(ModuleName.module_selectCamp,GroupSelectWindow);
         ModuleManager.instance.registModule(ModuleName.module_ConfigFeast,ConfigFeastWindow);
         ModuleManager.instance.registModule(ModuleName.module_ConfigFeastTimes,ConfigFeastTimesWindow);
         ModuleManager.instance.registModule(ModuleName.module_GoldDonate,DonateWindow);
         ModuleManager.instance.registModule(ModuleName.module_FeastCountdown,FeastCountdown);
         ModuleManager.instance.registModule(ModuleName.module_ResearchWin,ResearchWin);
         ModuleManager.instance.registModule(ModuleName.module_dayTaskWin,DayTaskWindow);
         ModuleManager.instance.registModule(ModuleName.module_role_heroesPannel,HeroesInfoMainPanel);
         ModuleManager.instance.registModule(ModuleName.MODULE_OtherUserInfoBox,OtherUserInfoBox);
         ModuleManager.instance.registModule(ModuleName.MODULE_GIFTINFO,GetGiftInfoWin);
         ModuleManager.instance.registModule(ModuleName.module_guildFeastTip,FeastTips);
         ModuleManager.instance.registModule(ModuleName.module_LatestActivity,LatestActivityModule);
         ModuleManager.instance.registModule(ModuleName.MODULE_NOTICE,NoticeWin);
         ModuleManager.instance.registModule(ModuleName.module_lookRes,LookResWindow);
         ModuleManager.instance.registModule(ModuleName.NEW_WORLD_MINE_MODULE,NewWorldMineComp);
         ModuleManager.instance.registModule(ModuleName.KONG_BELLY_SHOP_MODULE,KongBellyShopWin);
         ModuleManager.instance.registModule(ModuleName.SHOP_EXCHANGE_MODULE,ShopExchangeWin);
         ModuleManager.instance.registModule(ModuleName.WORLD_TREE_PRIZE_MODULE,WorldTreePrizeWin);
         ModuleManager.instance.registModule(ModuleName.MODULE_GUILD_BATTLE_MEMEBER,GuildMemberWin);
         ModuleManager.instance.registModule(ModuleName.TEAM_CHALLENGE_PRIZE_MODULE,TeamChallengePrizeWin);
         ModuleManager.instance.registModule(ModuleName.SEA_SOUL_MODULE,SeaSoulScene);
         ModuleManager.instance.registModule(ModuleName.GUILD_DEFEND_PRIZE_MODULE,GuildDefendPrizeWin);
         ModuleManager.instance.registModule(ModuleName.GUILD_DEFEND_CD_MODULE,GuildDefendCdPane);
         ModuleManager.instance.registModule(ModuleName.GUILD_DEFEND_RANK_MODULE,GuildDefendRankPane);
         ModuleManager.instance.registModule(ModuleName.GUILD_DEFEND_OVER_MODULE,GuildDefendOverPane);
         ModuleManager.instance.registModule(ModuleName.DONATE_ITEM_BAG,DonateItemBagWin);
         ModuleManager.instance.registModule(ModuleName.DONATE_ITEMS_PANEL,DonateItemsWin);
         ModuleManager.instance.registModule(ModuleName.ELEMENT_LEVELUP_MODULE,ElementLevelUpWin);
         ModuleManager.instance.registModule(ModuleName.STRONGWORLDPRIZEWIN,StrongWorldPrizeWin);
         this.addModuleGroup();
      }
      
      public function addModuleGroup() : void
      {
         var _loc1_:Array = [];
         _loc1_.push(new DayTaskModule());
         _loc1_.push(new MapModule());
         _loc1_.push(new WorldBossModule());
         _loc1_.push(new PirateArenaModule());
         _loc1_.push(new PackPassWordLockModule());
         _loc1_.push(new TaskActivityInitModule());
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_.length)
         {
            ModuleManager.instance.initModuleGroup(_loc1_[_loc2_] as IModule);
            _loc2_++;
         }
      }
   }
}

