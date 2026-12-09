package view
{
   import flash.events.DataEvent;
   import game.data.formation.FormationData;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import mmo.ui.control.UISprite;
   import util.Globalization;
   import view.components.CopyFormationBrncheTowerFight;
   import view.components.CopyFormationGroupOfTowerFight;
   import view.components.CopyFormationIconListOfTowerFight;
   import view.components.CopyFormationInfoOfTowerFight;
   import view.components.CopyHeroPanelOfTowerFight;
   import view.mc.FormationPanelMCOfTowerFight;
   
   public class CopyFormationPaneOfTowerFight extends UISprite implements IDropable
   {
      
      public var heroPanel:CopyHeroPanelOfTowerFight;
      
      private var formationPanel:FormationPanelMCOfTowerFight;
      
      public var formationGroup:CopyFormationGroupOfTowerFight;
      
      public var formationsIconList:CopyFormationIconListOfTowerFight;
      
      public var formationInfoBoard:CopyFormationInfoOfTowerFight;
      
      public var formationBench:CopyFormationBrncheTowerFight;
      
      public function CopyFormationPaneOfTowerFight()
      {
         super();
         this.heroPanel = new CopyHeroPanelOfTowerFight();
         addChild(this.heroPanel);
         this.formationBench = new CopyFormationBrncheTowerFight();
         this.formationBench.x = 144;
         addChild(this.formationBench);
         this.formationPanel = new FormationPanelMCOfTowerFight();
         this.formationPanel.title.text = Globalization.getString("copy.18");
         this.formationGroup = new CopyFormationGroupOfTowerFight();
         this.formationGroup.x = 12;
         this.formationGroup.y = 26;
         this.formationPanel.addChild(this.formationGroup);
         this.formationsIconList = new CopyFormationIconListOfTowerFight(165,380);
         this.formationsIconList.x = 285.5;
         this.formationsIconList.y = 26;
         this.formationPanel.addChild(this.formationsIconList);
         this.formationInfoBoard = new CopyFormationInfoOfTowerFight();
         this.formationInfoBoard.y = 274;
         this.formationInfoBoard.x = 16;
         this.formationPanel.addChild(this.formationInfoBoard);
         this.formationPanel.x = 230;
         addChild(this.formationPanel);
      }
      
      public function setHeroListData(param1:Array) : void
      {
         this.heroPanel.setData(param1);
      }
      
      public function setFormationListData(param1:Array, param2:int) : void
      {
         this.formationsIconList.setData(param1,param2);
      }
      
      public function setNPCFormationListData(param1:Array, param2:int, param3:Array) : void
      {
         this.formationsIconList.setNPCData(param1,param2,param3);
      }
      
      public function setCurFormationDetailInfo(param1:FormationData) : void
      {
         this.formationInfoBoard.setData(param1);
         this.formationGroup.setData(param1);
      }
      
      public function setCurNPCFormationDetailInfo(param1:Array, param2:Array, param3:FormationData) : void
      {
         this.formationInfoBoard.setData(param3);
         this.formationGroup.setNPCData(param1,param2,param3.heroList);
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
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

