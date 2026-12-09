package manlymodule.mvc.view.components
{
   import flash.events.Event;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import manlymodule.mvc.controller.DataCommonReadyCommand;
   import manlymodule.mvc.controller.StartupCommand;
   import manlymodule.mvc.model.DataProxy;
   import manlymodule.mvc.model.ServiceProxy;
   import manlymodule.mvc.view.AdvancedLayerMediator;
   import manlymodule.mvc.view.AdvancedTwoManlyHeroWindowMediator;
   import manlymodule.mvc.view.ManlyMediator;
   import manlymodule.mvc.view.StrengthenLayerMediator;
   import manlymodule.mvc.view.TrialLayerMediator;
   
   public class ManlyComp extends ModulePart
   {
      
      public static const NAME:String = "manlymodule.mvc.view.components.ManlyComp";
      
      private var _facade:AppFacade;
      
      private var _trialLayer:TrialLayerComp;
      
      private var _strengthenLayer:StrengthenLayerComp;
      
      private var _advancedLayer:AdvancedLayerComp;
      
      private var _advancedTwoManlyLayer:AdvancedTwoManlyHeroComp;
      
      public function ManlyComp()
      {
         super();
         isLive = false;
         this._setup();
      }
      
      public function _setup() : void
      {
         if(stage)
         {
            this._initStage();
         }
         else
         {
            addEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
      }
      
      override public function close() : void
      {
         if(!isLive)
         {
            this._removeMVC();
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         this._disposeDisplayObject();
         super.dispose();
      }
      
      private function _disposeDisplayObject() : void
      {
         this._strengthenLayer.dispose();
         this._advancedLayer.dispose();
      }
      
      private function _removeMVC() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._facade.removeProxy(DataProxy.NAME);
         this._facade.removeMediator(ManlyMediator.NAME);
         this._facade.removeMediator(TrialLayerMediator.NAME);
         this._facade.removeMediator(StrengthenLayerMediator.NAME);
         this._facade.removeMediator(AdvancedLayerMediator.NAME);
         this._facade.removeMediator(AdvancedTwoManlyHeroWindowMediator.NAME);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         this._trialLayer = addChild(new TrialLayerComp()) as TrialLayerComp;
         this._strengthenLayer = new StrengthenLayerComp();
         this._advancedLayer = new AdvancedLayerComp();
         this._advancedTwoManlyLayer = new AdvancedTwoManlyHeroComp();
         this._initMVC();
      }
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._initController();
         this._startup();
      }
      
      private function _initController() : void
      {
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,StartupCommand);
         this._facade.registerCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY,DataCommonReadyCommand);
      }
      
      private function _startup() : void
      {
         this._facade.sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP,this);
         this._facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_STARTUP);
      }
      
      public function get trialLayer() : TrialLayerComp
      {
         return this._trialLayer;
      }
      
      public function get strengthenLayer() : StrengthenLayerComp
      {
         return this._strengthenLayer;
      }
      
      public function get advancedLayer() : AdvancedLayerComp
      {
         return this._advancedLayer;
      }
      
      public function get advancedTwoManlyLayer() : AdvancedTwoManlyHeroComp
      {
         return this._advancedTwoManlyLayer;
      }
   }
}

