package
{
   import application.model.BattleDataProxy;
   import application.view.BattleOverModuleMediator;
   import battleConfig.BattleConfiger;
   import battleConfig.BattleNotificationsNames;
   import flash.events.Event;
   import game.data.battle.BattleModuleParams;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModule;
   import game.mvc.module.IModulePart;
   import mmo.Config;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import sourceManager.SourceManager;
   
   public class BattleResultModule extends UISprite implements IModule, IModulePart
   {
      
      public function BattleResultModule()
      {
         super();
      }
      
      override public function get isLive() : Boolean
      {
         return false;
      }
      
      public function init() : void
      {
      }
      
      public function show(param1:Object) : void
      {
         if(!(param1 is BattleModuleParams))
         {
            BattleConfiger.getInstance().battlePara = new BattleModuleParams();
            BattleConfiger.getInstance().battlePara.battleString = param1 as String;
            if(param1 == null)
            {
               Config.clientDebug && PopUpCenter.alertWin("战斗数据为空::bug id : 2012-10-12 11:34:34");
            }
         }
         else
         {
            BattleConfiger.getInstance().battlePara = param1 as BattleModuleParams;
         }
         if(this.stage)
         {
            this.startApp();
         }
         else
         {
            this.addEventListener(Event.ADDED_TO_STAGE,this.startApp);
         }
      }
      
      public function close() : void
      {
         this.removeApp();
         AppFacade.instance.sendNotification(NoticeConst.BATTLE_PLAY_RESULT_END);
      }
      
      override public function dispose() : void
      {
         this.removeApp();
         super.dispose();
      }
      
      private function startApp(param1:Event = null) : void
      {
         this.removeEventListener(Event.ADDED_TO_STAGE,this.startApp);
         this.removeApp();
         AppFacade.instance.registerMediator(new BattleOverModuleMediator());
         SourceManager.instance.mainContainer = this;
         if(AppFacade.instance.hasProxy(BattleDataProxy.NAME))
         {
            AppFacade.instance.removeProxy(BattleDataProxy.NAME);
         }
         AppFacade.instance.registerProxy(new BattleDataProxy());
         var _loc2_:BattleDataProxy = AppFacade.instance.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         _loc2_.socketData = BattleConfiger.getInstance().battlePara.battleString;
         _loc2_.battleData = _loc2_.regetBattleData();
         _loc2_.iniGameResultModel();
         AppFacade.instance.sendNotification(BattleNotificationsNames.BATTLE_SHOW_GAME_OVER_UI);
      }
      
      private function removeApp() : void
      {
         SourceManager.instance.mainContainer = null;
         if(AppFacade.instance.hasMediator(BattleOverModuleMediator.NAME))
         {
            AppFacade.instance.removeMediator(BattleOverModuleMediator.NAME);
         }
         if(AppFacade.instance.hasProxy(BattleDataProxy.NAME))
         {
            AppFacade.instance.removeProxy(BattleDataProxy.NAME);
         }
      }
   }
}

