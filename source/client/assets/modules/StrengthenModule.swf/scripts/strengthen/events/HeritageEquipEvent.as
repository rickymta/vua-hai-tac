package strengthen.events
{
   import flash.events.Event;
   import mmo.ui.control.slot.SlotItem;
   
   public class HeritageEquipEvent extends Event
   {
      
      public static const SET_HERITAGE_QUEIP:String = "setHeritageEquip";
      
      public var slotItem:SlotItem;
      
      public function HeritageEquipEvent(param1:*, param2:SlotItem, param3:Boolean = false, param4:Boolean = false)
      {
         super(param1,param3,param4);
         this.slotItem = param2;
      }
   }
}

