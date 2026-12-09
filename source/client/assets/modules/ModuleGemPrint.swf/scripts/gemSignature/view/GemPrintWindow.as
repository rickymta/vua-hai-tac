package gemSignature.view
{
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import gemSignature.mediator.GemPrintMediator;
   import gemSignature.view.mc.GemListPanel;
   import gemSignature.view.mc.HeroListPanel;
   import gemSignature.view.mc.PrintInfoPanel;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class GemPrintWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var heroList:HeroListPanel;
      
      public var gemListPanel:GemListPanel;
      
      public var signatureInfoPanel:PrintInfoPanel;
      
      public function GemPrintWindow()
      {
         super(730,476);
         this.title = Globalization.getString("gemSignature.1");
         this.initUI();
         AppFacade.instance.registerMediator(new GemPrintMediator(this));
      }
      
      private function initUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.setSize(323,22);
         _loc1_.x = -2;
         _loc1_.y = -5;
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("gemSignature.1")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 4;
         this.tab.y = 16;
         pane.addChild(this.tab);
         this.tab.addEventListener(TabEvent.Tab_IndexChange,this.changeTabHandler);
         this.heroList = new HeroListPanel();
         this.heroList.x = 4;
         this.heroList.y = 24;
         pane.addChild(this.heroList);
         this.gemListPanel = new GemListPanel();
         this.gemListPanel.x = 121;
         this.gemListPanel.y = 24;
         pane.addChild(this.gemListPanel);
         this.signatureInfoPanel = new PrintInfoPanel();
         this.signatureInfoPanel.x = 435;
         this.signatureInfoPanel.y = 24;
         pane.addChild(this.signatureInfoPanel);
      }
      
      private function changeTabHandler(param1:Event) : void
      {
         if(this.tab.selectedIndex != 1)
         {
            this.signatureInfoPanel.visible = true;
         }
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(GemPrintMediator.NAME);
         super.dispose();
      }
   }
}

