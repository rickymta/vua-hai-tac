package blacksmith.mc
{
   import flash.events.Event;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.items.Item;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class ItemIcon extends Slot
   {
      
      public static const EVENT_DROPITEM:String = "DropItem";
      
      public static const CLEARINFO:String = "clearInfo";
      
      public var dragable:Boolean;
      
      public var dropable:Boolean;
      
      public var dropItem:Item;
      
      public var item:Item;
      
      public function ItemIcon(param1:UISkin = null)
      {
         super(param1);
         setItem(null,false,true,true,false);
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               if(param2.sourceSp == this)
               {
                  _itemImg && (_itemImg.filters = []);
                  param2.dragOver();
                  return;
               }
               if(param2.data is IBaseSlotItem)
               {
                  this.dropItem = SlotItem(param2.data).item;
                  dispatchEvent(new Event(EVENT_DROPITEM));
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function dragOver() : void
      {
         dispatchEvent(new Event(CLEARINFO));
      }
      
      override public function getData() : Object
      {
         return this.dropItem;
      }
   }
}

