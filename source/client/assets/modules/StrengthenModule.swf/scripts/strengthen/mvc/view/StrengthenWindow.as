package strengthen.mvc.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.manager.UIManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import strengthen.mvc.mediator.StrengthenModuleMediator;
   import util.Globalization;
   
   public class StrengthenWindow extends PopUpWindow
   {
      
      public var strengthenInfo:StrengthenShowInfoPanel;
      
      public var equipHeritage:HeritagePanel;
      
      public var heroPanel:HeroPanel;
      
      public var equipPanel:EquipPanel;
      
      public var unWearPanel:UnWearWeaponPanel;
      
      public var treasureStrenInfo:StrengthTreasureInfoPanel;
      
      public var treasureBornPane:StrengthenTreasureBornPanel;
      
      public var boatEquipPane:SailBoatEquip;
      
      public var boatStrengthenPane:SailBoatStrengthenPanel;
      
      public var fashionStrengthenPane:StrengthenFashionPanel;
      
      public var fruitStrengthPane:StrengthenFruitPanel;
      
      public var devilStrengthFruitPanel:StrengthenDevilFruitPanel;
      
      public var devilFruitCompositionPanel:DevilFruitComposition;
      
      public var devilFruitFusionPanel:DevilFruitFusion;
      
      public var devilFruitSplitPanel:DevilFruitSplitPanel;
      
      public var devilFruitFusionRecipe:DevilFruitFusionRecipe;
      
      public var partnerDressPanel:StrengthenPartnerDressPanel;
      
      public var tab:TabPane;
      
      private var partnerSp:Sprite;
      
      private var sailBoatSp:Sprite;
      
      public var curPage:Button;
      
      public var nextPage:Button;
      
      public function StrengthenWindow()
      {
         super(655,495);
         isLive = false;
         pane.x = 1;
         setTitleImageData(UIManager.getUISkin("title_strengthen").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.partnerSp = new Sprite();
         this.partnerSp.y = 25;
         this.partnerSp.x = 10;
         pane.addChild(this.partnerSp);
         this.tab = new TabPane([Globalization.huoban,Globalization.getString("Strengthen.99"),Globalization.getString("Strengthen.103"),Globalization.getString("Strengthen.65"),Globalization.getString("Strengthen.126"),Globalization.getString("Strengthen.151"),Globalization.getString("Strengthen.158"),Globalization.getString("finestrength.5"),Globalization.getString("expeditionWorld.94"),Globalization.getString("expeditionWorld.86"),Globalization.getString("Strengthen.172"),Globalization.getString("treasureReborn.1")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 20;
         this.tab.setTabVisible(7,false);
         this.tab.setTabVisible(8,false);
         this.tab.setTabVisible(9,false);
         this.tab.setTabVisible(10,false);
         this.tab.setTabVisible(11,false);
         pane.addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = -2;
         _loc1_.y = -5;
         this.curPage = new Button("",null,23,UIManager.getMultiUISkin("leftBtnFusion"));
         this.curPage.x = 560;
         this.curPage.y = -1;
         this.curPage.visible = false;
         pane.addChild(this.curPage);
         this.curPage.addEventListener(MouseEvent.CLICK,this.curPageHanlder);
         this.nextPage = new Button("",null,23,UIManager.getMultiUISkin("rightBtnFusion"));
         this.nextPage.x = 560;
         this.nextPage.y = -1;
         this.nextPage.visible = true;
         pane.addChild(this.nextPage);
         this.nextPage.addEventListener(MouseEvent.CLICK,this.nextPageHanlder);
         this.initPartnerSp();
         AppFacade.instance.registerMediator(new StrengthenModuleMediator(this));
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
      }
      
      private function curPageHanlder(param1:MouseEvent) : void
      {
         this.curPage.visible = false;
         this.nextPage.visible = true;
         this.tab.setTabVisible(0,true);
         this.tab.setTabVisible(1,true);
         this.tab.setTabVisible(2,true);
         this.tab.setTabVisible(3,true);
         this.tab.setTabVisible(4,true);
         this.tab.setTabVisible(5,true);
         this.tab.setTabVisible(6,true);
         this.tab.setTabVisible(7,false);
         this.tab.setTabVisible(8,false);
         this.tab.setTabVisible(9,false);
         this.tab.setTabVisible(10,false);
         this.tab.setTabVisible(11,false);
      }
      
      private function nextPageHanlder(param1:MouseEvent) : void
      {
         this.curPage.visible = true;
         this.nextPage.visible = false;
         this.tab.setTabVisible(0,false);
         this.tab.setTabVisible(1,false);
         this.tab.setTabVisible(2,false);
         this.tab.setTabVisible(3,false);
         this.tab.setTabVisible(4,false);
         this.tab.setTabVisible(5,false);
         this.tab.setTabVisible(6,false);
         this.tab.setTabVisible(7,true);
         this.tab.setTabVisible(8,true);
         this.tab.setTabVisible(9,true);
         this.tab.setTabVisible(10,true);
         this.tab.setTabVisible(11,true);
      }
      
      private function getModuleNameByIndex(param1:int) : String
      {
         switch(param1)
         {
            case 1:
               return ModuleName.TREASURE_BLACKSMITH;
            case 2:
               return ModuleName.module_SplitEquip;
            default:
               return ModuleName.BLACKSMITH;
         }
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         var _loc2_:String = null;
         this.heroPanel.visible = true;
         this.equipPanel.visible = true;
         this.equipPanel.equipMC.btn_bag.visible = true;
         if(this.tab.selectedIndex == 2)
         {
            this.fashionStrengthenPane.upDataCostMc();
         }
         this.equipPanel.changeTab(this.tab.selectedIndex,MainData.getInstance().userData.vip);
         if(this.tab.selectedIndex == 4)
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_APPLEFRUITFACTORY_GETINFO);
         }
         if(this.tab.selectedIndex == 5)
         {
            this.equipPanel.equipMC.rapidWayBtn.visible = false;
         }
         else if(this.tab.selectedIndex == 6)
         {
            this.equipPanel.visible = false;
         }
         else if(this.tab.selectedIndex == 7)
         {
            this.equipPanel.equipMC.rapidWayBtn.visible = false;
            this.equipPanel.equipMC.transferFruit.visible = false;
            this.equipPanel.equipMC.transferBj.visible = false;
            AppFacade.instance.sendNotification(NoticeConst.CS_GET_FRUIT_STRENTHNUM);
         }
         else if(this.tab.selectedIndex == 8)
         {
            this.equipPanel.visible = false;
            this.equipPanel.equipMC.btn_bag.visible = false;
         }
         else if(this.tab.selectedIndex == 9)
         {
            this.heroPanel.visible = false;
            this.equipPanel.visible = false;
         }
         else if(this.tab.selectedIndex == 10)
         {
            this.partnerDressPanel.upDataCostMc();
            this.equipPanel.equipMC.rapidWayBtn.visible = false;
         }
         else if(this.tab.selectedIndex != 11)
         {
            this.equipPanel.equipMC.rapidWayBtn.visible = true;
            _loc2_ = this.getModuleNameByIndex(this.tab.selectedIndex);
            this.equipPanel.showRapidWayBtn(_loc2_);
         }
      }
      
      override public function close() : void
      {
         this.equipHeritage.clearInfo();
         this.devilStrengthFruitPanel.clearInfo();
         super.close();
         GuideManager.getInstance().nextStep(Step.STRENGTHEN);
      }
      
      override public function get posWidth() : Number
      {
         return 655;
      }
      
      override public function get posHeight() : Number
      {
         return 475;
      }
      
      public function updateTabPane(param1:Boolean) : void
      {
         this.tab.setTabVisible(1,param1);
      }
      
      public function openTransferTab() : void
      {
         this.tab.setTabVisible(1,true);
      }
      
      private function initSailBoatSp() : void
      {
         this.boatStrengthenPane = new SailBoatStrengthenPanel();
         this.sailBoatSp.addChild(this.boatStrengthenPane);
         this.boatStrengthenPane.x = 322;
         this.boatEquipPane = new SailBoatEquip();
         this.boatEquipPane.x = 0;
         this.sailBoatSp.addChild(this.boatEquipPane);
      }
      
      private function initPartnerSp() : void
      {
         this.heroPanel = new HeroPanel();
         this.partnerSp.addChild(this.heroPanel);
         this.equipPanel = new EquipPanel();
         this.equipPanel.x = 118;
         this.partnerSp.addChild(this.equipPanel);
         this.strengthenInfo = new StrengthenShowInfoPanel();
         this.strengthenInfo.x = 428;
         this.strengthenInfo.y = 4;
         this.tab.addToTab(this.strengthenInfo,0);
         this.treasureStrenInfo = new StrengthTreasureInfoPanel();
         this.treasureStrenInfo.x = 428;
         this.treasureStrenInfo.y = 4;
         this.tab.addToTab(this.treasureStrenInfo,1);
         this.treasureBornPane = new StrengthenTreasureBornPanel();
         this.treasureBornPane.x = 428;
         this.treasureBornPane.y = 4;
         this.tab.addToTab(this.treasureBornPane,11);
         this.equipHeritage = new HeritagePanel();
         this.equipHeritage.x = 428;
         this.equipHeritage.y = 4;
         this.tab.addToTab(this.equipHeritage,3);
         this.fashionStrengthenPane = new StrengthenFashionPanel();
         this.fashionStrengthenPane.x = 428;
         this.fashionStrengthenPane.y = 4;
         this.tab.addToTab(this.fashionStrengthenPane,2);
         this.fruitStrengthPane = new StrengthenFruitPanel();
         this.fruitStrengthPane.x = 428;
         this.fruitStrengthPane.y = 4;
         this.tab.addToTab(this.fruitStrengthPane,7);
         this.devilStrengthFruitPanel = new StrengthenDevilFruitPanel();
         this.devilStrengthFruitPanel.x = 428;
         this.devilStrengthFruitPanel.y = 4;
         this.tab.addToTab(this.devilStrengthFruitPanel,5);
         this.devilFruitCompositionPanel = new DevilFruitComposition();
         this.devilFruitCompositionPanel.x = 115;
         this.devilFruitCompositionPanel.y = 4;
         this.tab.addToTab(this.devilFruitCompositionPanel,6);
         this.devilFruitFusionRecipe = new DevilFruitFusionRecipe();
         this.tab.addToTab(this.devilFruitFusionRecipe,9);
         this.devilFruitFusionPanel = new DevilFruitFusion();
         this.devilFruitFusionPanel.x = 115;
         this.devilFruitFusionPanel.y = 4;
         this.tab.addToTab(this.devilFruitFusionPanel,9);
         this.devilFruitSplitPanel = new DevilFruitSplitPanel();
         this.devilFruitSplitPanel.x = 115;
         this.devilFruitSplitPanel.y = 4;
         this.tab.addToTab(this.devilFruitSplitPanel,8);
         this.partnerDressPanel = new StrengthenPartnerDressPanel();
         this.partnerDressPanel.x = 428;
         this.partnerDressPanel.y = 4;
         this.tab.addToTab(this.partnerDressPanel,10);
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         if(param1)
         {
            this.tab.selectedIndex = int(param1);
         }
         else
         {
            this.tab.selectedIndex = 0;
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(StrengthenModuleMediator.NAME);
         super.dispose();
      }
   }
}

