package view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.core.scene.GameScene;
   import game.manager.AssetManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.IModulePart;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import util.openModule;
   
   public class TowerFightStage extends UISprite implements IModulePart
   {
      
      public var ui:TowerFightStageUI;
      
      private var ripple:MovieClip;
      
      public function TowerFightStage()
      {
         super();
         this.ripple = AssetManager.getMc("towefightBg");
         addChild(this.ripple);
         this.ui = new TowerFightStageUI();
         addChild(this.ui);
         this.ui.btnLeave.addEventListener(MouseEvent.CLICK,this.onLevel);
         this.ui.partner.addEventListener(MouseEvent.CLICK,this.partnerClick);
         this.ui.formation.addEventListener(MouseEvent.CLICK,this.formationClick);
         this.ui.helpBtn.addEventListener(MouseEvent.CLICK,this.helpClick);
         this.ui.tavernBtn.addEventListener(MouseEvent.CLICK,this.onTavernClick);
      }
      
      private function onTavernClick(param1:MouseEvent) : void
      {
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_TavernModule,ModuleParams.act_Open));
      }
      
      public function show(param1:Object) : void
      {
      }
      
      private function helpClick(param1:MouseEvent) : void
      {
         var _loc2_:HelpTowerWin = new HelpTowerWin();
         PopUpCenter.addPopUp(HelpTowerWin.NAME,_loc2_,true,true);
      }
      
      private function formationClick(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = new ModuleParams(ModuleName.module_Formation,ModuleParams.act_Open);
         _loc2_.isCenter = true;
         if(PopUpCenter.containsWin(ModuleName.module_Formation))
         {
            _loc2_.action = ModuleParams.act_Close;
         }
         AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
      }
      
      private function partnerClick(param1:MouseEvent) : void
      {
         openModule(ModuleName.module_role_heroesPannel);
      }
      
      private function onLevel(param1:MouseEvent) : void
      {
         this.dispose();
         AppFacade.instance.sendNotification(TowerFightNotifications.QUIT_TOWER);
         GameScene.closeScene(GameScene.TOWER_FIGHT_STAGE);
      }
      
      override public function dispose() : void
      {
         if(this.ripple)
         {
            this.ripple.stop();
            this.ripple = null;
         }
         if(this.ui)
         {
            if(this.ui.bigLevel.redTower)
            {
               this.ui.bigLevel.redTower.stop();
               this.ui.bigLevel.redTower = null;
            }
            if(this.ui.bigLevel.hunderTower)
            {
               this.ui.bigLevel.hunderTower.stop();
               this.ui.bigLevel.hunderTower = null;
            }
            if(this.ui.bigLevel.monsterTower)
            {
               this.ui.bigLevel.monsterTower.stop();
               this.ui.bigLevel.monsterTower = null;
            }
            if(this.ui.hideLevelMc)
            {
               this.ui.hideLevelMc.stop();
               this.ui.hideLevelMc = null;
            }
            if(this.ui.passLevel1Effect)
            {
               this.ui.passLevel1Effect.stop();
               this.ui.passLevel1Effect = null;
            }
            if(this.ui.passLevel2Effect)
            {
               this.ui.passLevel2Effect.stop();
               this.ui.passLevel2Effect = null;
            }
            if(this.ui.passLevel3Effect)
            {
               this.ui.passLevel3Effect.stop();
               this.ui.passLevel3Effect = null;
            }
            if(this.ui.passLevel4Effect)
            {
               this.ui.passLevel4Effect.stop();
               this.ui.passLevel4Effect = null;
            }
            if(this.ui.oneTower)
            {
               this.ui.oneTower.stop();
               this.ui.oneTower = null;
            }
            if(this.ui.twoTower)
            {
               this.ui.twoTower.stop();
               this.ui.twoTower = null;
            }
            if(this.ui.threeTower)
            {
               this.ui.threeTower.stop();
               this.ui.threeTower = null;
            }
            if(this.ui.fourTower)
            {
               this.ui.fourTower.stop();
               this.ui.fourTower = null;
            }
            this.ui.btnLeave.removeEventListener(MouseEvent.CLICK,this.onLevel);
            this.ui.partner.removeEventListener(MouseEvent.CLICK,this.partnerClick);
            this.ui.formation.removeEventListener(MouseEvent.CLICK,this.formationClick);
            this.ui.helpBtn.removeEventListener(MouseEvent.CLICK,this.helpClick);
            this.ui.tavernBtn.removeEventListener(MouseEvent.CLICK,this.onTavernClick);
            this.ui = null;
         }
         super.dispose();
      }
      
      public function close() : void
      {
      }
   }
}

