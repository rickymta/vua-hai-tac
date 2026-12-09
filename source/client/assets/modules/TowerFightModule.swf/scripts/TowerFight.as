package
{
   import command.TowerFightIniCommand;
   import game.mvc.AppFacade;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   import mediator.BigLevelMediator;
   import mediator.FightConfigPannelMediatorOfTowerFight;
   import mediator.SmallTowerMediator;
   import mediator.TopListMediator;
   import mediator.TowerFightChoosePannelMediator;
   import mediator.TowerFightMainMediator;
   import mmo.Core;
   import mmo.ui.control.UISprite;
   import proxy.TowerFightProxy;
   import view.TowerFightStage;
   import view.mc.HeroInfoMCOfTowerFight;
   
   public class TowerFight extends UISprite implements IModule, IModulePart
   {
      
      private var ui:TowerFightStage;
      
      public function TowerFight()
      {
         super();
         this.isLive = false;
         HeroInfoMCOfTowerFight.setBase(Core.mainView);
         this.ui = new TowerFightStage();
         addChild(this.ui);
         AppFacade.instance.registerCommand(TowerFightNotifications.REQUEST_ENTER_TOWER,TowerFightIniCommand);
         AppFacade.instance.sendNotification(TowerFightNotifications.REQUEST_ENTER_TOWER,this);
      }
      
      public function init() : void
      {
      }
      
      override public function dispose() : void
      {
         HeroInfoMCOfTowerFight.hide();
         HeroInfoMCOfTowerFight.setBase(null);
         AppFacade.instance.removeCommand(TowerFightNotifications.REQUEST_ENTER_TOWER);
         AppFacade.instance.removeCommand(TowerFightNotifications.REQUEST_REFRESH_SMALL_LEVEL_NPC_LIST);
         AppFacade.instance.removeCommand(TowerFightNotifications.TOWER_FIGHT_ATTACK);
         AppFacade.instance.removeCommand(TowerFightNotifications.TOWER_FIGHT_SHOW_GET_REWARD_RESULT_WINDOW);
         AppFacade.instance.removeProxy(TowerFightProxy.NAME);
         AppFacade.instance.removeMediator(TowerFightMainMediator.NAME);
         AppFacade.instance.removeMediator(TowerFightChoosePannelMediator.NAME);
         AppFacade.instance.removeMediator(SmallTowerMediator.NAME);
         AppFacade.instance.removeMediator(FightConfigPannelMediatorOfTowerFight.NAME);
         AppFacade.instance.removeMediator(BigLevelMediator.NAME);
         AppFacade.instance.removeMediator(TopListMediator.NAME);
         this.ui = null;
         super.dispose();
      }
      
      public function show(param1:Object) : void
      {
      }
      
      public function close() : void
      {
      }
      
      override public function get isLive() : Boolean
      {
         return false;
      }
   }
}

