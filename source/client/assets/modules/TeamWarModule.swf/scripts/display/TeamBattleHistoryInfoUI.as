package display
{
   import display.warInfo.BillboardForTW;
   import display.warInfo.MyBattleHistoryBoardForTW;
   import display.warInfo.WarInfoListItem;
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.list.List;
   import mmo.ui.control.tab.TabPane;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class TeamBattleHistoryInfoUI extends UISprite
   {
      
      public var tapPan:TabPane;
      
      public var myBattleHistory:MyBattleHistoryBoardForTW;
      
      public var billBoard:BillboardForTW;
      
      public var list:List;
      
      public function TeamBattleHistoryInfoUI()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         this.tapPan = new TabPane([Globalization.getString("teamwar.8"),Globalization.getString("teamwar.9"),Globalization.getString("teamwar.10")],0,60);
         this.addChild(this.tapPan);
         var _loc1_:UISkin = UIManager.getUISkin("split_vertical");
         _loc1_.height = 210;
         _loc1_.rotation = 90;
         this.addChild(_loc1_);
         _loc1_.x = 215;
         _loc1_.y = -1;
         this.billBoard = new BillboardForTW();
         this.billBoard.x = 5;
         this.billBoard.y = 5;
         this.tapPan.addToTab(this.billBoard,0);
         var _loc2_:ClassFactory = new ClassFactory(WarInfoListItem);
         this.list = new List(310,20,_loc2_);
         this.list.showScroll(120);
         this.list.x = 5;
         this.list.y = 5;
         this.tapPan.addToTab(this.list,1);
         this.myBattleHistory = new MyBattleHistoryBoardForTW();
         this.myBattleHistory.x = 5;
         this.myBattleHistory.y = 5;
         this.tapPan.addToTab(this.myBattleHistory,2);
      }
      
      private function removeUI() : void
      {
      }
      
      public function reset() : void
      {
         var _loc1_:ClassFactory = null;
         if(this.billBoard)
         {
            this.billBoard.reset();
         }
         if(this.list)
         {
            DisplayHelper.removeFromStage(this.list);
            this.list.dispose();
            _loc1_ = new ClassFactory(WarInfoListItem);
            this.list = new List(310,20,_loc1_);
            this.list.showScroll(120);
            this.list.x = 5;
            this.list.y = 5;
            this.tapPan.addToTab(this.list,1);
         }
         if(this.myBattleHistory)
         {
            this.myBattleHistory.reset();
         }
      }
   }
}

