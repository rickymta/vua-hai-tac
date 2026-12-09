package warena.MVC.view.component.history
{
   import game.mvc.AppFacade;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import warena.MVC.model.ArenaMainDataProxy;
   import warena.model.history.OneBattleHistoryModel;
   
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
         var _loc1_:Vector.<OneBattleHistoryModel> = null;
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:ArenaBattleHistoryRenderItemUI = null;
         var _loc5_:ArenaMainDataProxy = AppFacade.instance.retrieveProxy(ArenaMainDataProxy.NAME) as ArenaMainDataProxy;
         if(_loc5_)
         {
            this.panel.dispose();
            _loc1_ = _loc5_.arenaModel.arenaHistory.historyList;
            _loc2_ = _loc1_.length;
            _loc3_ = 0;
            while(_loc3_ < _loc2_)
            {
               _loc4_ = new ArenaBattleHistoryRenderItemUI();
               _loc4_.data = _loc1_[_loc3_];
               this.sumHight = _loc3_ * 25;
               _loc4_.y = this.sumHight;
               this.panel.addChildAt(_loc4_,0);
               _loc3_++;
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

