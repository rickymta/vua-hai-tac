package game.data.bag
{
   import game.items.framework.items.Item;
   
   public class GridItem
   {
      
      private var _grid:int;
      
      private var _item:Item;
      
      public function GridItem(param1:int, param2:Item)
      {
         super();
         this._grid = param1;
         this._item = param2;
      }
      
      public function get item() : Item
      {
         return this._item;
      }
      
      public function get grid() : int
      {
         return this._grid;
      }
   }
}

