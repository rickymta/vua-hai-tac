package mmo.ui.control.itemList
{
   import mmo.ui.control.itemList.item.IItemSelectable;
   
   public class SelectableItemList extends ItemsList
   {
      
      private var _currentSelectItem:IItemSelectable;
      
      public var selectedChangeCallBack:Function;
      
      public function SelectableItemList(param1:Class, param2:Boolean = true)
      {
         super(param1,param2);
      }
      
      override protected function createItemsOfList() : void
      {
         var _loc3_:IItemSelectable = null;
         super.createItemsOfList();
         var _loc1_:int = int(this.itemList.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.itemList[_loc2_] as IItemSelectable;
            _loc3_.selectedChangeCallbackFunction = this.onSelectChange;
            _loc2_++;
         }
      }
      
      private function onSelectChange(param1:IItemSelectable) : void
      {
         if(this._currentSelectItem != param1)
         {
            this.setItemSelected(param1);
         }
         else if(this._currentSelectItem)
         {
            this._currentSelectItem.selected = true;
         }
      }
      
      protected function setItemSelected(param1:IItemSelectable) : void
      {
         if(this._currentSelectItem)
         {
            this._currentSelectItem.selected = false;
         }
         this._currentSelectItem = param1;
         param1.selected = true;
         if(this.selectedChangeCallBack != null)
         {
            this.selectedChangeCallBack(this._currentSelectItem.itemData);
         }
      }
      
      public function setSeletedByPosition(param1:uint) : void
      {
         var _loc2_:IItemSelectable = null;
         if(param1 < this.box.numChildren)
         {
            _loc2_ = this.box.getChildAt(param1) as IItemSelectable;
            this.setItemSelected(_loc2_);
         }
      }
      
      public function setSeletedByHeroid(param1:uint) : void
      {
         var _loc4_:IItemSelectable = null;
         var _loc2_:uint = uint(this.box.numChildren);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this.box.getChildAt(_loc3_) as IItemSelectable;
            if(_loc4_.itemData == param1)
            {
               this.setItemSelected(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function getPostionItemid(param1:uint) : int
      {
         var _loc3_:IItemSelectable = null;
         var _loc2_:uint = uint(this.box.numChildren);
         if(param1 < _loc2_)
         {
            _loc3_ = this.box.getChildAt(param1) as IItemSelectable;
            if(_loc3_)
            {
               return _loc3_.itemData as int;
            }
         }
         return -1;
      }
   }
}

