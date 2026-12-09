package copy.view
{
   import copy.mediator.MonsterInfoWinMediator;
   import flash.events.Event;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class MonsterInfoWin extends PopUpWindow
   {
      
      private var tabBar:TabPane;
      
      public var infoPane:MonsterInfoPane;
      
      public var formationPane:CopyFormationPane;
      
      public var raidersPane:RaidersPane;
      
      public function MonsterInfoWin()
      {
         super(618,460);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 3;
         _loc1_.x = -2;
         pane.addChild(_loc1_);
         isLive = true;
         this.initUI();
         closeEffect = false;
         AppFacade.instance.registerMediator(new MonsterInfoWinMediator(this));
      }
      
      private function initUI() : void
      {
         this.tabBar = new TabPane([Globalization.getString("copy.72"),Globalization.getString("copy.0"),Globalization.getString("copy.73")],0,66,20,198);
         this.tabBar.y = 20;
         this.tabBar.setTabVisible(1,false);
         this.tabBar.setTabVisible(2,false);
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeData_Handler);
         pane.addChild(this.tabBar);
         this.infoPane = new MonsterInfoPane();
         this.infoPane.y = 8;
         this.infoPane.x = 5;
         this.tabBar.addToTab(this.infoPane,0);
         this.formationPane = new CopyFormationPane();
         this.formationPane.y = 8;
         this.formationPane.x = 5;
         this.tabBar.addToTab(this.formationPane,1);
         this.raidersPane = new RaidersPane();
         this.raidersPane.y = 8;
         this.raidersPane.x = 5;
         this.tabBar.addToTab(this.raidersPane,2);
      }
      
      public function setTabEnable(param1:Boolean) : void
      {
         this.tabBar.setTabActive(1,param1);
         this.tabBar.setTabActive(2,param1);
      }
      
      public function openSwithEnum4() : void
      {
         this.tabBar.setTabVisible(1,true);
         this.tabBar.setTabVisible(2,true);
      }
      
      private function changeData_Handler(param1:Event) : void
      {
         var _loc2_:uint = uint(this.tabBar.selectedIndex);
         if(_loc2_ == 1)
         {
            this.width = 670;
            this.formationPane.mySubstitutionIcon.showWin();
         }
         else
         {
            this.width = 618;
         }
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.tabBar.selectedIndex = 0;
      }
      
      override public function close() : void
      {
         this.infoPane.clearWinNoticeMC();
         super.close();
      }
   }
}

