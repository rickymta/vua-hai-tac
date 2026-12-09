package pushtowerfight.view.formation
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
   
   public class CopyFormationPaneOfTowerFight extends UISprite implements IDropable
   {
      
      public var heroPanel:CopyHeroPanelOfTowerFight;
      
      private var formationPanel:FormationPanelMCOfTowerFight;
      
      public var formationGroup:CopyFormationGroupOfTowerFight;
      
      public var formationInfoBoard:CopyFormationInfoOfTowerFight;
      
      public function CopyFormationPaneOfTowerFight()
      {
         super();
         this.heroPanel = new CopyHeroPanelOfTowerFight();
         addChild(this.heroPanel);
         this.formationPanel = new FormationPanelMCOfTowerFight();
         this.formationPanel.title.text = Globalization.getString("copy.18");
         this.formationPanel.x = 160;
         addChild(this.formationPanel);
      }
      
      public function setHeroListData(param1:Array) : void
      {
         this.heroPanel.setData(param1);
      }
      
      public function setFormationListData(param1:Array, param2:int) : void
      {
      }
      
      public function setNPCFormationListData(param1:Array, param2:int, param3:Array) : void
      {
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

