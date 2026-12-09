package view
{
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class MonsterInfoWinOfTowerFight extends PopUpWindow
   {
      
      public static const NAME:String = "MonsterInfoWinOfTowerFight";
      
      public var tabBar:TabPane;
      
      public var infoPane:MonsterInfoPaneOfTowerFight;
      
      public var formationPane:CopyFormationPaneOfTowerFight;
      
      public var raidersPane:RaidersPaneOfTowerFight;
      
      public var npcChoose:NPCChoosePannelOfTowerFight;
      
      public function MonsterInfoWinOfTowerFight()
      {
         super(673,480);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 320;
         _loc1_.y = 3;
         _loc1_.x = -2;
         pane.addChild(_loc1_);
         isLive = false;
         this.initUI();
         closeEffect = false;
         this.autoSwap = false;
      }
      
      private function initUI() : void
      {
         this.tabBar = new TabPane([Globalization.getString("copy.72"),Globalization.getString("copy.0"),Globalization.getString("copy.73")],0,66,20,198);
         this.tabBar.y = 20;
         this.tabBar.setTabVisible(1,true);
         this.tabBar.setTabVisible(2,true);
         pane.addChild(this.tabBar);
         this.infoPane = new MonsterInfoPaneOfTowerFight();
         this.infoPane.y = 8;
         this.infoPane.x = 35;
         this.tabBar.addToTab(this.infoPane,0);
         this.formationPane = new CopyFormationPaneOfTowerFight();
         this.formationPane.y = 8;
         this.formationPane.x = 5;
         this.tabBar.addToTab(this.formationPane,1);
         this.raidersPane = new RaidersPaneOfTowerFight();
         this.raidersPane.y = 8;
         this.raidersPane.x = 35;
         this.tabBar.addToTab(this.raidersPane,2);
         this.tabBar.selectedIndex = 1;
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

