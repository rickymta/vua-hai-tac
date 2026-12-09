package copy.view
{
   import copy.components.CopyFormationGroup;
   import copy.components.CopyFormationIconList;
   import copy.components.CopyFormationInfo;
   import copy.components.CopyHeroPanel;
   import copy.view.mc.FormationPanelMC;
   import copy.view.mc.MySubstitutionIcon;
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.formation.FormationData;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.modules.helpWindow.FormationHelpWindow;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import util.Globalization;
   
   public class CopyFormationPane extends UISprite implements IDropable
   {
      
      public var heroPanel:CopyHeroPanel;
      
      public var mySubstitutionIcon:MySubstitutionIcon;
      
      private var formationPanel:FormationPanelMC;
      
      public var formationGroup:CopyFormationGroup;
      
      public var formationsIconList:CopyFormationIconList;
      
      public var formationInfoBoard:CopyFormationInfo;
      
      public function CopyFormationPane()
      {
         super();
         this.heroPanel = new CopyHeroPanel();
         addChild(this.heroPanel);
         this.mySubstitutionIcon = new MySubstitutionIcon();
         this.mySubstitutionIcon.x = this.heroPanel.x + this.heroPanel.width + 3;
         this.mySubstitutionIcon.y = this.heroPanel.y;
         addChild(this.mySubstitutionIcon);
         var _loc1_:Button = new Button(Globalization.getString("Globalization.60"),null,60,UIManager.getMultiUISkin("btn_topMenu"));
         _loc1_.x = this.mySubstitutionIcon.x + 10;
         _loc1_.y = this.mySubstitutionIcon.y + 100;
         _loc1_.addEventListener(MouseEvent.CLICK,this.onBtnClick);
         addChild(_loc1_);
         this.formationPanel = new FormationPanelMC();
         this.formationPanel.title.text = Globalization.getString("copy.18");
         this.formationGroup = new CopyFormationGroup();
         this.formationGroup.x = 12;
         this.formationGroup.y = 26;
         this.formationPanel.addChild(this.formationGroup);
         this.formationsIconList = new CopyFormationIconList(165,380);
         this.formationsIconList.x = 285.5;
         this.formationsIconList.y = 26;
         this.formationPanel.addChild(this.formationsIconList);
         this.formationInfoBoard = new CopyFormationInfo();
         this.formationInfoBoard.y = 274;
         this.formationInfoBoard.x = 16;
         this.formationPanel.addChild(this.formationInfoBoard);
         this.formationPanel.x = 160 + 65;
         addChild(this.formationPanel);
      }
      
      private function onBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:FormationHelpWindow = new FormationHelpWindow();
         PopUpCenter.addPopUp(FormationHelpWindow.NAME,_loc2_,true,true);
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

