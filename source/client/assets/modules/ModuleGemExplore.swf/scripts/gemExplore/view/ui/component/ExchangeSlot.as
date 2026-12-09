package gemExplore.view.ui.component
{
   import flash.display.Sprite;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class ExchangeSlot extends Sprite
   {
      
      private var _tempId:int;
      
      private var _level:int;
      
      private var _num:int;
      
      private var _needPoint:int;
      
      private var _needGemIdArr:Array;
      
      private var _needGemLevel:int;
      
      private var _needGemCream:int;
      
      private var _slot:Slot;
      
      private var _slotTemp:SlotTemplete;
      
      public function ExchangeSlot()
      {
         super();
         this._slot = new Slot();
         this._slotTemp = new SlotTemplete();
         this.addChild(this._slot);
      }
      
      public function setData(param1:int, param2:int, param3:int, param4:int, param5:Array, param6:int, param7:Number) : void
      {
         this._tempId = param1;
         this._slotTemp.tempID = this._tempId;
         this._slot.setItem(this._slotTemp,false,false,false,false);
         this._level = param2;
         this._num = param3;
         this._needPoint = param4;
         this._needGemIdArr = param5;
         this._needGemLevel = param6;
         this._needGemCream = param7;
      }
      
      public function clear() : void
      {
         this._slot.clearInfo();
      }
      
      public function get tempId() : int
      {
         return this._tempId;
      }
      
      public function get level() : int
      {
         return this._level;
      }
      
      public function get num() : int
      {
         return this._num;
      }
      
      public function get needPoint() : int
      {
         return this._needPoint;
      }
      
      public function get needGemIdArr() : Array
      {
         return this._needGemIdArr;
      }
      
      public function get needGemLevel() : int
      {
         return this._needGemLevel;
      }
      
      public function get needGemCream() : int
      {
         return this._needGemCream;
      }
   }
}

