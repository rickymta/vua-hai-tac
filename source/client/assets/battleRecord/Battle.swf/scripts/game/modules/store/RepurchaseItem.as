package game.modules.store
{
   import game.items.framework.items.Item;
   import util.time.TimeManager;
   
   public class RepurchaseItem
   {
      
      private var _item:Item;
      
      private var _sellTime:Number;
      
      public function RepurchaseItem(param1:Item, param2:Number)
      {
         super();
         this._item = param1;
         var _loc3_:Date = TimeManager.setTimezoneOffset(param2 * 1000);
         this._sellTime = _loc3_.time / 1000;
      }
      
      public function get item() : Item
      {
         return this._item;
      }
      
      public function get sellTime() : Number
      {
         return this._sellTime;
      }
   }
}

