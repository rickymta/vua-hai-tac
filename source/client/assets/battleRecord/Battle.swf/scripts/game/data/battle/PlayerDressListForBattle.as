package game.data.battle
{
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   
   public class PlayerDressListForBattle
   {
      
      private var _equips:Object;
      
      private var _counter:uint = 0;
      
      public function PlayerDressListForBattle()
      {
         super();
      }
      
      public function get equips() : Object
      {
         return this._equips;
      }
      
      public function getDressAt(param1:uint) : FashionDress
      {
         return this._equips[param1] as FashionDress;
      }
      
      public function ini(param1:Object) : void
      {
         var _loc2_:game.items.framework.items.Item = null;
         var _loc3_:String = null;
         this._counter = 0;
         this._equips = new Object();
         for(_loc3_ in param1)
         {
            if(Boolean(param1[_loc3_] != null) && Boolean(param1[_loc3_].hasOwnProperty("item_template_id")) && Boolean(param1[_loc3_].hasOwnProperty("item_id")) && Boolean(param1[_loc3_].hasOwnProperty("item_num")))
            {
               ++this._counter;
               _loc2_ = ItemFactory.creatItem(param1[_loc3_],false,false);
               this._equips[uint(_loc3_)] = _loc2_;
            }
         }
      }
      
      public function get counter() : uint
      {
         return this._counter;
      }
   }
}

