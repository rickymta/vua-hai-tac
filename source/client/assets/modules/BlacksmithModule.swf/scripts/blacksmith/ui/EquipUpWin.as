package blacksmith.ui
{
   import blacksmith.mediator.EquipUpgradeMediator;
   import flash.events.Event;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class EquipUpWin extends PopUpWindow
   {
      
      public var ui:EquipUpUI;
      
      public var glodUI:EquipUpGoldUI;
      
      public var tab:TabPane;
      
      public function EquipUpWin()
      {
         super(644,454);
         setTitleImageData(AssetManager.getImgData("equipUp_makeTitle"));
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("equipUpgrade.35"),Globalization.getString("equipUpgrade.36")],0,75,20);
         this.tab.x = 12;
         this.tab.y = 20;
         pane.addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = -2;
         _loc1_.y = -5;
         this.ui = new EquipUpUI();
         this.ui.x = -10;
         this.ui.y = 2;
         this.tab.addToTab(this.ui,0);
         this.glodUI = new EquipUpGoldUI();
         this.glodUI.x = -10;
         this.glodUI.y = 2;
         this.tab.addToTab(this.glodUI,1);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         if(!AppFacade.instance.retrieveMediator(EquipUpgradeMediator.NAME))
         {
            AppFacade.instance.registerMediator(new EquipUpgradeMediator(this));
         }
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex == 0)
         {
            super.setSize(644,454);
         }
         else
         {
            super.setSize(644,454);
         }
      }
      
      override public function close() : void
      {
         super.close();
         AppFacade.instance.removeMediator(EquipUpgradeMediator.NAME);
      }
      
      override public function get posHeight() : Number
      {
         return 434;
      }
   }
}

