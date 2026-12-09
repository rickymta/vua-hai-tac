package gameData.TopList
{
   public class TowerFightTopListData
   {
      
      protected var _list:Vector.<TopListItemData>;
      
      protected var data:Object;
      
      protected var _myItem:TopListItemData;
      
      public function TowerFightTopListData()
      {
         super();
      }
      
      public function addItem(param1:TopListItemData) : void
      {
         if(!this._list)
         {
            this._list = new Vector.<TopListItemData>();
         }
         this._list.push(param1);
      }
      
      public function ini(param1:Object) : void
      {
      }
      
      public function getItemByIndex(param1:uint) : TopListItemData
      {
         return this._list[param1];
      }
      
      public function get list() : Vector.<TopListItemData>
      {
         return this._list;
      }
      
      public function get myItem() : TopListItemData
      {
         return this._myItem;
      }
      
      public function set myItem(param1:TopListItemData) : void
      {
         this._myItem = param1;
      }
   }
}

