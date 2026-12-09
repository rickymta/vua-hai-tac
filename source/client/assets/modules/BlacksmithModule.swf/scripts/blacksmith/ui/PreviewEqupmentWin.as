package blacksmith.ui
{
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class PreviewEqupmentWin extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var ui:PreviewEqupment;
      
      public var uiGold:PreviewEqupmentGold;
      
      public function PreviewEqupmentWin()
      {
         super(750,454);
         setTitleImageData(AssetManager.getImgData("equipUp_goldShow"));
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         pane.addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("equipUpgrade.37"),Globalization.getString("equipUpgrade.38")],0,75,20);
         this.tab.x = 12;
         this.tab.y = 20;
         pane.addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         _loc1_.x = -2;
         _loc1_.y = -5;
         this.ui = new PreviewEqupment();
         this.ui.x = -5;
         this.ui.y = 5;
         this.tab.addToTab(this.ui,0);
         this.uiGold = new PreviewEqupmentGold();
         this.uiGold.x = -5;
         this.uiGold.y = 5;
         this.tab.addToTab(this.uiGold,1);
      }
      
      override public function get posHeight() : Number
      {
         return 388;
      }
   }
}

