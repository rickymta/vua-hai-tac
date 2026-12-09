package MVC.view.component.history
{
   import MVC.model.ArenaMainDataProxy;
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import model.history.OneBattleHistoryModel;
   
   public class ArenaBattleHistoryUI extends UISprite
   {
      
      private var list:ScrollPane;
      
      private var panel:UISprite;
      
      protected var sumHight:int;
      
      public function ArenaBattleHistoryUI()
      {
         super();
         this.addUI();
         this.sumHight = 0;
         this.sumHight = 120;
         this.panel = new UISprite();
         this.list.updateMaxHeight(120);
         this.list.addToPane(this.panel);
         this.list.updateUI();
      }
      
      public function update() : void
      {
         var _loc2_:Vector.<OneBattleHistoryModel> = null;
         var _loc3_:uint = 0;
         var _loc4_:uint = 0;
         var _loc5_:ArenaBattleHistoryRenderItemUI = null;
         var _loc1_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc1_)
         {
            this.panel.dispose();
            _loc2_ = _loc1_.arenaModel.arenaHistory.historyList;
            _loc3_ = _loc2_.length;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = new ArenaBattleHistoryRenderItemUI();
               _loc5_.data = _loc2_[_loc4_];
               this.sumHight = _loc4_ * 25;
               _loc5_.y = this.sumHight;
               this.panel.addChildAt(_loc5_,0);
               _loc4_++;
            }
         }
      }
      
      private function addUI() : void
      {
         if(!this.list)
         {
            this.list = new ScrollPane(540,115);
         }
         if(!this.list.parent)
         {
            this.addChild(this.list);
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

