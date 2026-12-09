package mmo.ui.control.slot
{
   public class SlotTemplete implements IBaseSlotItem
   {
      
      private var _gid:int = 0;
      
      private var _tempID:int = -1;
      
      private var _type:String;
      
      private var _storeID:int = -1;
      
      private var _num:int;
      
      public function SlotTemplete()
      {
         super();
      }
      
      public function get gid() : int
      {
         return this._gid;
      }
      
      public function set gid(param1:int) : void
      {
         this._gid = param1;
      }
      
      public function get tempID() : int
      {
         return this._tempID;
      }
      
      public function set tempID(param1:int) : void
      {
         this._tempID = param1;
      }
      
      public function get dragSourceType() : String
      {
         return this._type;
      }
      
      public function set dragSourceType(param1:String) : void
      {
         this._type = param1;
      }
      
      public function get storeID() : int
      {
         return this._storeID;
      }
      
      public function set storeID(param1:int) : void
      {
         this._storeID = param1;
      }
      
      public function get num() : int
      {
         return this._num;
      }
      
      public function set num(param1:int) : void
      {
         this._num = param1;
      }
   }
}

