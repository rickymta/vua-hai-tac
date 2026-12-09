package game.modules.store.events
{
   import flash.events.Event;
   import mmo.ui.control.slot.IBaseSlotItem;
   
   public class StoreEvent extends Event
   {
      
      public static const REPURCHASE:String = "repurchase";
      
      public static const STORE_BUY:String = "storeBuy";
      
      public static const REPURCHASE_INFO:String = "repurchaseInfo";
      
      private var _slotItem:IBaseSlotItem;
      
      private var _number:int;
      
      public function StoreEvent(param1:String, param2:IBaseSlotItem = null, param3:int = 0)
      {
         super(param1,false,false);
         this._slotItem = param2;
         this._number = param3;
      }
      
      public function get slotItem() : IBaseSlotItem
      {
         return this._slotItem;
      }
      
      public function get number() : int
      {
         return this._number;
      }
      
      override public function clone() : Event
      {
         return new StoreEvent(type,this.slotItem,this.number);
      }
      
      override public function toString() : String
      {
         return formatToString("StoreEvent","slotItem","number");
      }
   }
}

