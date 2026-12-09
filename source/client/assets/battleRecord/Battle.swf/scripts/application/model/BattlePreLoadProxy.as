package application.model
{
   import battleConfig.BattleNotificationsNames;
   import controler.BattleRecordPreloader;
   import controler.Preloader;
   import flash.events.Event;
   import org.puremvc.as3.interfaces.IProxy;
   import org.puremvc.as3.patterns.proxy.Proxy;
   import sourceManager.SourceManager;
   import util.DisplayHelper;
   
   public class BattlePreLoadProxy extends Proxy implements IProxy
   {
      
      public static const NAME:String = "application.model.BattlePreLoadProxy";
      
      private var _preLoader:Preloader;
      
      private var _recordLoader:BattleRecordPreloader;
      
      public function BattlePreLoadProxy()
      {
         super(NAME);
      }
      
      override public function onRegister() : void
      {
         this.loadConfiger();
      }
      
      override public function onRemove() : void
      {
         this.dispose();
      }
      
      public function dispose() : void
      {
         this._preLoader && this._preLoader.dispose();
      }
      
      private function loadConfiger() : void
      {
         if(SourceManager.record)
         {
            this._recordLoader = new BattleRecordPreloader();
            this._recordLoader.addEventListener(BattleRecordPreloader.SOURCE_LOAD_COMPLETE,this.onRecordLoadComplete);
            SourceManager.instance.mainContainer.addChild(this._recordLoader);
            this._recordLoader.startLoad();
         }
         else
         {
            this._preLoader = new Preloader();
            this._preLoader.addEventListener(Preloader.SOURCE_LOAD_COMPLETE,this.onGameInLoadComplete);
            this._preLoader.startLoad();
         }
      }
      
      protected function onRecordLoadComplete(param1:Event) : void
      {
         this._recordLoader.removeEventListener(Preloader.SOURCE_LOAD_COMPLETE,this.onRecordLoadComplete);
         var _loc2_:BattleDataProxy = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         _loc2_.battleData = _loc2_.regetBattleData();
         this.sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,_loc2_.regetBattleData());
         this.sendNotification(BattleNotificationsNames.BATTLE_PRELOAD_COMPLETE);
      }
      
      protected function onGameInLoadComplete(param1:Event) : void
      {
         this._preLoader.removeEventListener(Preloader.SOURCE_LOAD_COMPLETE,this.onGameInLoadComplete);
         var _loc2_:BattleDataProxy = facade.retrieveProxy(BattleDataProxy.NAME) as BattleDataProxy;
         if(Boolean(_loc2_) && Boolean(_loc2_.socketData))
         {
            _loc2_.battleData = _loc2_.regetBattleData();
            sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_BATTTEL,_loc2_.regetBattleData());
         }
         else
         {
            sendNotification(BattleNotificationsNames.BATTLE_JUMP_TO_CONFIG_BATTTEL);
         }
         sendNotification(BattleNotificationsNames.BATTLE_PRELOAD_COMPLETE);
         DisplayHelper.removeFromStage(this._recordLoader);
      }
   }
}

