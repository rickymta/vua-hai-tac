package captain.mvc.view
{
   import captain.mvc.mediator.CaptainMediator;
   import game.manager.UIManager;
   import game.modules.SailBoatCabinTabLib;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class CaptainWin extends PopUpWindow
   {
      
      public var vassalPane:VassalsPanel;
      
      public var sailPane:SailingPanel;
      
      private var tabPane:TabPane;
      
      public function CaptainWin()
      {
         super(569,490);
         setTitleImageData(UIManager.getUISkin("title_sail").bitmapData);
         pane.x = 3;
         pane.y = 26;
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.setSize(320,28);
         pane.addChild(_loc1_);
         this.tabPane = new TabPane([Globalization.getString("sail.1"),Globalization.getString("sail.2")],0,68,20);
         this.tabPane.Gap = 0;
         this.tabPane.setTabVisible(1,false);
         this.tabPane.x = 5;
         this.tabPane.y = 27;
         pane.addChild(this.tabPane);
         this.vassalPane = new VassalsPanel();
         this.sailPane = new SailingPanel();
         this.tabPane.addToTab(this.sailPane,0);
         this.tabPane.addToTab(this.vassalPane,1);
         this.initMediator();
      }
      
      public function updateVassalTab() : void
      {
         this.tabPane.setTabVisible(1,true);
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new CaptainMediator(this));
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         if(param1 == 0)
         {
            this.tabPane.selectedIndex = 0;
         }
         switch(param1)
         {
            case SailBoatCabinTabLib.TAB_SAILING:
               this.tabPane.selectedIndex = 0;
               break;
            case SailBoatCabinTabLib.TAB_VASSAL:
               this.tabPane.selectedIndex = 1;
         }
      }
      
      override public function close() : void
      {
         super.close();
         this.vassalPane.clearInfo();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CaptainMediator.NAME);
      }
   }
}

