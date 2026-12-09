package gemExplore.view.ui.component
{
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import gemExplore.event.GemExchangeEvent;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class BeExchangeSlot extends Slot
   {
      
      public var hasItem:Boolean;
      
      public var item:Item;
      
      public function BeExchangeSlot()
      {
         super(UIManager.getUISkin("baoshiSlot"));
         this.hasItem = false;
         this.visible = false;
      }
      
      public function resetSlot() : void
      {
         super.clearInfo();
         var _loc1_:SlotTemplete = new SlotTemplete();
         this.setItem(_loc1_,false,false,true,true);
         this.hasItem = false;
         this.item = null;
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:Slot = null;
         var _loc6_:DragSprite = null;
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               if(param2.data is SlotItem)
               {
                  _loc4_ = param2.data as SlotItem;
                  _loc5_ = param2.sourceSp as Slot;
                  _loc6_ = DragManager.dragTarget;
                  this.dispatchEvent(new GemExchangeEvent(GemExchangeEvent.SET_GEM_BEEXCHANGE,_loc4_,_loc5_));
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dragOver() : void
      {
         this.resetSlot();
      }
   }
}

