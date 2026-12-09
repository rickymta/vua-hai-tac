package formation.view
{
   import flash.events.MouseEvent;
   import formation.mediator.FormationBlackSmithMediator;
   import formation.view.formationRefresh.FormationRefreshPanel;
   import game.data.formation.FormationsOwnData;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   import util.openModule;
   
   public class FormationBlackSmithWindow extends PopUpWindow
   {
      
      public var formationRefreshPanel:FormationRefreshPanel;
      
      private var btn_upStep:Button;
      
      public function FormationBlackSmithWindow()
      {
         super(640,518);
         setTitleImageData(AssetManager.getImgData("formation_title_smith"));
         this.isLive = false;
         this.formationRefreshPanel = new FormationRefreshPanel();
         pane.addChild(this.formationRefreshPanel);
         this.btn_upStep = new Button(Globalization.getString("formation.37"),null,80,UIManager.getMultiUISkin("btn_topMenu"));
         this.btn_upStep.setTextOffset(0,-2);
         this.btn_upStep.x = 512;
         this.btn_upStep.y = 31;
         pane.addChild(this.btn_upStep);
         this.btn_upStep.addEventListener(MouseEvent.CLICK,this.openStepClick);
         AppFacade.instance.registerMediator(new FormationBlackSmithMediator(this));
      }
      
      private function openStepClick(param1:MouseEvent) : void
      {
         openModule(ModuleName.FormationUpdateQualityWin);
      }
      
      public function setData(param1:FormationsOwnData) : void
      {
         this.formationRefreshPanel.setRefreshData(param1);
      }
      
      override public function get posHeight() : Number
      {
         return 518;
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(FormationBlackSmithMediator.NAME);
         AppFacade.instance.sendNotification(NoticeConst.REFRESH_ALL_HERO_PROPERTY);
      }
   }
}

