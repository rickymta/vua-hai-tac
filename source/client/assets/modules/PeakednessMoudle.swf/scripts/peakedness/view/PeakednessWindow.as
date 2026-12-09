package peakedness.view
{
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import peakedness.mediator.PeakednessMediator;
   import util.Globalization;
   
   public class PeakednessWindow extends PopUpWindow
   {
      
      public var tab:TabPane;
      
      public var rechargeWin:RechargeWindow;
      
      public var popularDegreeWin:PopularDegreeWindow;
      
      public var worldpeakfriend:WorldpeakfriendWindow;
      
      public function PeakednessWindow()
      {
         super(592,522);
         setTitleImageData(UIManager.getUISkin("changeTitleJack").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.x = 10;
         _loc1_.y = 35;
         _loc1_.width = 60;
         addChild(_loc1_);
         this.tab = new TabPane([Globalization.getString("peakednessModule.7"),Globalization.getString("peakednessModule.8"),Globalization.getString("peakednessModule.9")],0,75,20);
         this.tab.Gap = 0;
         this.tab.x = 12;
         this.tab.y = 60;
         addChild(this.tab);
         _loc1_.setSize(310,this.tab.height);
         this.rechargeWin = new RechargeWindow();
         this.rechargeWin.x = 4;
         this.rechargeWin.y = 4;
         this.tab.addToTab(this.rechargeWin,0);
         this.popularDegreeWin = new PopularDegreeWindow();
         this.popularDegreeWin.x = 4;
         this.popularDegreeWin.y = 4;
         this.tab.addToTab(this.popularDegreeWin,1);
         this.worldpeakfriend = new WorldpeakfriendWindow();
         this.worldpeakfriend.x = 4;
         this.worldpeakfriend.y = 4;
         this.tab.addToTab(this.worldpeakfriend,2);
         AppFacade.instance.registerMediator(new PeakednessMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PeakednessMediator.NAME);
      }
      
      override public function get height() : Number
      {
         return 450;
      }
   }
}

