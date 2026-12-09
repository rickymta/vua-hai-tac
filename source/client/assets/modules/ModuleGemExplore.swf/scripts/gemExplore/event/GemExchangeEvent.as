package gemExplore.event
{
   import flash.events.Event;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class GemExchangeEvent extends Event
   {
      
      public static const SET_GEM_BEEXCHANGE:String = "SET_GEM_BEEXCHANGE";
      
      private var _slotItem:SlotItem;
      
      private var _dragSlot:Slot;
      
      public function GemExchangeEvent(param1:String, param2:SlotItem, param3:Slot)
      {
         super(param1);
         this._slotItem = param2;
         this._dragSlot = param3;
      }
      
      public function get slotItem() : SlotItem
      {
         return this._slotItem;
      }
      
      public function get dragSlot() : Slot
      {
         return this._dragSlot;
      }
   }
}

