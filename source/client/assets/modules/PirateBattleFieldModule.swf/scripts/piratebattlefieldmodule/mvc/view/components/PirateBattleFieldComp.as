package piratebattlefieldmodule.mvc.view.components
{
   import flash.events.Event;
   import game.core.scene.GameScene;
   import game.modules.groupwar.warinfo.view.components.WarInfoComp;
   import game.modules.groupwar.waroperation.model.vo.TextureNameVO;
   import game.modules.groupwar.waroperation.view.components.WarOperationComp;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModulePart;
   import piratebattlefieldmodule.mvc.model.ServiceProxy;
   import piratebattlefieldmodule.mvc.view.utils.TextureName;
   
   public class PirateBattleFieldComp extends ModulePart
   {
      
      private var _facade:AppFacade;
      
      private var _operationLayer:WarOperationComp;
      
      private var _infoLayer:WarInfoComp;
      
      private var _battleID:int;
      
      public function PirateBattleFieldComp()
      {
         super();
         isLive = false;
      }
      
      private function _setup() : void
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
      
      private function _initMVC() : void
      {
         this._facade = AppFacade.instance;
         this._facade.sendNotification(NoticeConst.HIDE_CHAT_PANEL);
         var _loc1_:ServiceProxy = new ServiceProxy();
         this._facade.registerProxy(_loc1_);
         _loc1_.entered(this._battleID);
      }
      
      private function _initStage(param1:Event = null) : void
      {
         if(param1)
         {
            removeEventListener(Event.ADDED_TO_STAGE,this._initStage);
         }
         var _loc2_:TextureNameVO = new TextureNameVO();
         _loc2_.bgAndPortals = TextureName.BG_PORTALS;
         _loc2_.backRolePrefix = TextureName.BACK_PREFIX;
         _loc2_.frontRolePrefix = TextureName.FRONT_PREFIX;
         _loc2_.flyLeft = TextureName.FLY_LEFT;
         _loc2_.flyRight = TextureName.FLY_RIGHT;
         _loc2_.hit1 = TextureName.HIT_1;
         this._operationLayer = addChild(new WarOperationComp(_loc2_)) as WarOperationComp;
         this._infoLayer = addChild(new WarInfoComp(GameScene.PIRATE_BATTLE_FIELD_MODULE)) as WarInfoComp;
         this._initMVC();
      }
      
      override public function show(param1:Object) : void
      {
         this._battleID = int(param1);
         this._setup();
      }
      
      override public function dispose() : void
      {
         this.kill();
         super.dispose();
      }
      
      public function kill() : void
      {
         this._facade.removeProxy(ServiceProxy.NAME);
         this._operationLayer.kill();
         this._infoLayer.kill();
      }
   }
}

