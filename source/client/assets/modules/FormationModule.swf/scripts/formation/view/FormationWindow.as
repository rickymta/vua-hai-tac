package formation.view
{
   import flash.events.DataEvent;
   import formation.mediator.FormationWindowMediator;
   import formation.view.component.BenchPanel;
   import formation.view.component.FormationGroup;
   import formation.view.component.FormationIconList;
   import formation.view.component.FormationInfo;
   import formation.view.component.HeroPanel;
   import formation.view.mc.FormationPanelMC;
   import game.data.formation.FormationData;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FormationWindow extends PopUpWindow implements IDropable
   {
      
      public static const NAME:String = "FormationWindow";
      
      public var heroPanel:HeroPanel;
      
      public var benchPanel:BenchPanel;
      
      private var formationPanel:FormationPanelMC;
      
      public var formationGroup:FormationGroup;
      
      public var formationsIconList:FormationIconList;
      
      public var formationInfoBoard:FormationInfo;
      
      public function FormationWindow()
      {
         super(682,450);
         setTitleImageData(UIManager.getUISkin("title_formation").bitmapData);
         pane.x = 15;
         pane.y += 10;
         this.heroPanel = new HeroPanel();
         pane.addChild(this.heroPanel);
         this.benchPanel = new BenchPanel();
         this.benchPanel.x = 144;
         pane.addChild(this.benchPanel);
         this.formationPanel = new FormationPanelMC();
         this.formationPanel.title.text = Globalization.getString("copy.18");
         this.formationGroup = new FormationGroup();
         this.formationGroup.x = 12;
         this.formationGroup.y = 26;
         this.formationPanel.addChild(this.formationGroup);
         this.formationsIconList = new FormationIconList();
         this.formationsIconList.x = 285.5;
         this.formationsIconList.y = 26;
         this.formationPanel.addChild(this.formationsIconList);
         this.formationInfoBoard = new FormationInfo();
         this.formationInfoBoard.y = 274;
         this.formationInfoBoard.x = 16;
         this.formationPanel.addChild(this.formationInfoBoard);
         pane.addChild(this.formationPanel);
         this.formationPanel.x = 228;
         this.initMediator();
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new FormationWindowMediator(this));
      }
      
      public function setHeroListData(param1:Array) : void
      {
         this.heroPanel.setData(param1);
      }
      
      public function setFormationListData(param1:Array) : void
      {
         this.formationsIconList.setData(param1);
      }
      
      public function setCurFormationDetailInfo(param1:FormationData) : void
      {
         this.formationInfoBoard.setData(param1);
         this.formationGroup.setData(param1);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:Object = param2.sourceSp.getData();
         switch(param1)
         {
            case DragManager.DROP:
               if(_loc4_.type == DragSourceTypeLib.FORMATION_HERO_LAYOUT)
               {
                  this.heroPanel.dispatchEvent(new DataEvent("underHeroFormation",false,false,HeroData(_loc4_.hero).hid.toString()));
               }
               if(_loc4_.type == DragSourceTypeLib.FORMATION_BENCH)
               {
                  this.heroPanel.dispatchEvent(new DataEvent("underBenchHeroFormation",false,false,HeroData(_loc4_.hero).hid.toString()));
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(FormationWindowMediator.NAME);
      }
   }
}

