package kingPeakRank.mvc.view
{
   import flash.events.Event;
   import game.data.serviceChallenge.PeakFightState;
   import game.manager.UIManager;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import kingPeakRank.mvc.view.contribPrize.ContribPane;
   import kingPeakRank.mvc.view.contribPrize.PopularPane;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import util.Globalization;
   
   public class ContribPrizeWin extends PopUpWindow
   {
      
      public static const NAME:String = "kingPeakRank.mvc.view.ContributionPrizeWin";
      
      public static const CONTRIB_WIDTH:int = 652;
      
      public static const POPULAR_WIDTH:int = 330;
      
      public static const HEIGHT:int = 544;
      
      public var prizeTab:TabPane;
      
      public var selectBg:UISkin;
      
      public var contribPane:ContribPane;
      
      public var dayPopularPane:PopularPane;
      
      public var totalPopularPane:PopularPane;
      
      public function ContribPrizeWin()
      {
         super(CONTRIB_WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("contribPrizeTitle").bitmapData,-15);
         var _loc1_:UISkin = UIManager.getUISkin("tab_bg");
         _loc1_.width = 325;
         _loc1_.y = 6;
         pane.addChild(_loc1_);
         var _loc2_:Array = [Globalization.getString("peakFightRank.48"),Globalization.getString("peakFightRank.49"),Globalization.getString("peakFightRank.50")];
         this.prizeTab = new TabPane(_loc2_,0,100);
         this.prizeTab.x = 10;
         this.prizeTab.y = 23;
         pane.addChild(this.prizeTab);
         this.contribPane = new ContribPane();
         this.prizeTab.addToTab(this.contribPane,0);
         this.dayPopularPane = new PopularPane();
         this.prizeTab.addToTab(this.dayPopularPane,1);
         this.totalPopularPane = new PopularPane();
         this.prizeTab.addToTab(this.totalPopularPane,2);
         this.prizeTab.addEventListener(TabEvent.Tab_IndexChange,this.onTabChange);
         this.showHander = this.showHandler;
      }
      
      private function onTabChange(param1:Event = null) : void
      {
         var _loc2_:int = int(this.prizeTab.selectedIndex);
         switch(_loc2_)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               this.updateDayContrib();
               break;
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               this.updateDayPopular(_loc2_);
               break;
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               this.updateTotalPopular(_loc2_);
         }
      }
      
      private function updateDayContrib() : void
      {
         this.contribPane.update();
         setSize(CONTRIB_WIDTH,HEIGHT);
         PopUpCenter.center(this);
      }
      
      private function updateDayPopular(param1:int) : void
      {
         var _loc2_:XML = PeakFightState.getXML();
         var _loc3_:Array = _loc2_.@popular_athlete_day.split("|");
         this.dayPopularPane.update(param1,_loc3_);
         setSize(POPULAR_WIDTH,HEIGHT);
         PopUpCenter.center(this);
      }
      
      private function updateTotalPopular(param1:int) : void
      {
         var _loc2_:XML = PeakFightState.getXML();
         var _loc3_:Array = _loc2_.@popular_athlete_total.split("|");
         this.totalPopularPane.update(param1,_loc3_);
         setSize(POPULAR_WIDTH,HEIGHT);
         PopUpCenter.center(this);
      }
      
      private function showHandler(param1:Object) : void
      {
         this.onTabChange();
      }
      
      private function get isContribIndex() : Boolean
      {
         return this.prizeTab.selectedIndex == KingPeakRankUtil.TAB_DAY_CONTRIBUTION;
      }
      
      override public function get posWidth() : Number
      {
         return this.isContribIndex ? CONTRIB_WIDTH : POPULAR_WIDTH;
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

