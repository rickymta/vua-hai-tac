package WeekCardModule.views
{
   import WeekCardModule.proxys.vo.RewardVO;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class RewardComp extends UISprite
   {
      
      private var _bg:UISkin = UIManager.getUISkin("text_bg_4");
      
      private var _slotItemsAry:Array = new Array();
      
      private var _itemNum:int = 4;
      
      public function RewardComp()
      {
         super();
         this.initialize();
      }
      
      private function initialize() : void
      {
         addChild(this._bg);
      }
      
      public function showRewards(param1:Vector.<RewardVO>) : void
      {
         var _loc2_:Slot = null;
         var _loc3_:SlotTemplete = null;
         this._itemNum = param1.length;
         var _loc4_:int = 0;
         while(_loc4_ < this._itemNum)
         {
            _loc2_ = new Slot();
            _loc3_ = new SlotTemplete();
            _loc3_.tempID = param1[_loc4_].id;
            _loc3_.num = param1[_loc4_].num;
            _loc2_.setItem(_loc3_,false,false,false,false);
            _loc2_.x = _loc4_ * _loc2_.width;
            _loc2_.y = 2;
            addChild(_loc2_);
            _loc4_++;
         }
         this._bg.setSize(_loc2_.width * this._itemNum,_loc2_.height + 4);
      }
   }
}

