package application.view.battleResult
{
   import game.items.framework.items.Item;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class BattleResultGainEquipList extends UISprite
   {
      
      private var label:Label;
      
      private var labelSkin:UISkin;
      
      private var container:UIBox;
      
      public var list:Vector.<Slot>;
      
      public function BattleResultGainEquipList()
      {
         super();
         this.addUI();
      }
      
      public function addItem(param1:Item) : void
      {
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         _loc2_.num = param1.item_num;
         var _loc3_:Slot = new Slot();
         _loc3_.setItem(_loc2_,false,false,false);
         this.container.addChild(_loc3_);
      }
      
      private function addUI() : void
      {
         if(!this.container)
         {
            this.container = new UIBox();
            this.container.x = 7;
            this.container.y = 25;
            this.container.styleToLine(6);
            this.container.rowSpace = 4;
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
      }
      
      private function removeUI() : void
      {
      }
   }
}

