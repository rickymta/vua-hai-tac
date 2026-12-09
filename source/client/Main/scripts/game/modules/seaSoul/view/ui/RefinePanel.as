package game.modules.seaSoul.view.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import game.modules.seaSoul.view.component.ConsumeItemMc;
   import mmo.ui.control.UISkin;
   
   public class RefinePanel extends Sprite
   {
      
      private var _consumeMcArr:Array = [];
      
      public function RefinePanel()
      {
         super();
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc3_:ConsumeItemMc = null;
         var _loc1_:UISkin = UIManager.getUISkin("seaSoulTextBg");
         this.addChild(_loc1_);
         var _loc2_:int = 0;
         while(_loc2_ < SeaSoulManager.CONSUME_ITEM_MAX)
         {
            _loc3_ = new ConsumeItemMc();
            _loc3_.y = _loc2_ * 53;
            this.addChild(_loc3_);
            this._consumeMcArr.push(_loc3_);
            _loc2_++;
         }
      }
      
      public function updateRefinePanel() : void
      {
         var _loc3_:Object = null;
         var _loc4_:ConsumeItemMc = null;
         var _loc1_:Array = SeaSoulManager.getSeaSoulNeedItem();
         var _loc2_:int = 0;
         for each(_loc3_ in _loc1_)
         {
            _loc4_ = this._consumeMcArr[_loc2_];
            _loc4_.updateData(_loc3_.tempId,_loc3_.num);
            _loc2_++;
         }
      }
   }
}

