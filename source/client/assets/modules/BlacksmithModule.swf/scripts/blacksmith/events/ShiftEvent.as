package blacksmith.events
{
   import flash.events.Event;
   
   public class ShiftEvent extends Event
   {
      
      public static const SHIFT_POTENTIALITY:String = "shift_Potentiality";
      
      private var _srcItemID:int;
      
      private var _targetItemID:int;
      
      private var _shiftType:int;
      
      public function ShiftEvent(param1:String, param2:int, param3:int, param4:int, param5:Boolean = false, param6:Boolean = false)
      {
         super(param1,param5,param6);
         this._srcItemID = param2;
         this._targetItemID = param3;
         this._shiftType = param4;
      }
      
      override public function clone() : Event
      {
         return new ShiftEvent(type,this._srcItemID,this._targetItemID,this._shiftType,bubbles,cancelable);
      }
      
      override public function toString() : String
      {
         return formatToString("ShiftEvent","srcItemID","targetItemID","shiftType");
      }
      
      public function get shiftType() : int
      {
         return this._shiftType;
      }
      
      public function get targetItemID() : int
      {
         return this._targetItemID;
      }
      
      public function get srcItemID() : int
      {
         return this._srcItemID;
      }
   }
}

