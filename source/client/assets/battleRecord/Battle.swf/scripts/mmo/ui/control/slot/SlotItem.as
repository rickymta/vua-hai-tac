package mmo.ui.control.slot
{
   import game.items.framework.items.Item;
   
   public class SlotItem implements IBaseSlotItem
   {
      
      private var _gid:int = 0;
      
      private var _item:Item;
      
      private var _type:String;
      
      private var _num:int;
      
      public function SlotItem()
      {
         super();
      }
      
      public function get num() : int
      {
         return this._num;
      }
      
      public function set num(param1:int) : void
      {
         this._num = param1;
      }
      
      public function get dragSourceType() : String
      {
         return this._type;
      }
      
      public function set dragSourceType(param1:String) : void
      {
         this._type = param1;
      }
      
      public function get item() : Item
      {
         return this._item;
      }
      
      public function set item(param1:Item) : void
      {
         this._item = param1;
      }
      
      public function get gid() : int
      {
         return this._gid;
      }
      
      public function set gid(param1:int) : void
      {
         this._gid = param1;
      }
   }
}

