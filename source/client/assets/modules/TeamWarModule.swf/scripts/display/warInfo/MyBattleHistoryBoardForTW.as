package display.warInfo
{
   import manager.SourceManagerOfTW;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.List;
   import modelOfTW.OneBattleHistoryOfTW;
   import util.DisplayHelper;
   
   public class MyBattleHistoryBoardForTW extends UISprite
   {
      
      public var title:Label;
      
      public var backSkin:UISkin;
      
      public var list:List;
      
      public function MyBattleHistoryBoardForTW()
      {
         super();
         var _loc1_:ClassFactory = new ClassFactory(MyBattleListItem);
         this.list = new List(210,20,_loc1_);
         this.list.showScroll(120);
         this.addChild(this.list);
      }
      
      public function addItem(param1:OneBattleHistoryOfTW) : void
      {
         var _loc2_:uint = uint(SourceManagerOfTW.instance.battledata.hid);
         if(_loc2_ == param1.team1Leaderid || _loc2_ == param1.team2Leaderid)
         {
            _loc2_ == param1.team1Leaderid && (param1.isExchanged = true);
            _loc2_ == param1.team2Leaderid && (param1.isExchanged = false);
            this.list && this.list.addItem({"msg":param1});
         }
      }
      
      public function reset() : void
      {
         var _loc1_:ClassFactory = null;
         if(this.list)
         {
            DisplayHelper.removeFromStage(this.list);
            this.list.dispose();
            _loc1_ = new ClassFactory(MyBattleListItem);
            this.list = new List(210,20,_loc1_);
            this.list.showScroll(120);
            this.addChild(this.list);
         }
      }
   }
}

