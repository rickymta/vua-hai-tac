package equipment.event
{
   import flash.events.Event;
   
   public class EquipmentEvent extends Event
   {
      
      public static const SMELTING:String = "smelting";
      
      public static const PRODUCT:String = "product";
      
      public static const ARTISON_EXPIRE:String = "artisonExpire";
      
      public static const CLEAR_CDTIME:String = "clearCdTime";
      
      public static const OPEN_ARTISON:String = "openArtison";
      
      public static const OPEN_BAG:String = "openBag";
      
      public static const PLAY_COMPLETE:String = "playComplete";
      
      public static const SLOT_PLAY_COMPLETE:String = "slotPlayComplete";
      
      public static const QUICK_PRODUCT:String = "QUICK_PRODUCT";
      
      private var _smeltType:int;
      
      private var _smeltPos:int;
      
      public function EquipmentEvent(param1:String, param2:int, param3:int)
      {
         super(param1);
         this._smeltType = param2;
         this._smeltPos = param3;
      }
      
      public function get smeltType() : int
      {
         return this._smeltType;
      }
      
      public function get smeltPos() : int
      {
         return this._smeltPos;
      }
      
      override public function clone() : Event
      {
         return new EquipmentEvent(type,this.smeltType,this.smeltPos);
      }
      
      override public function toString() : String
      {
         return formatToString("EquipmentEvent","smeltType","smeltItem");
      }
   }
}

