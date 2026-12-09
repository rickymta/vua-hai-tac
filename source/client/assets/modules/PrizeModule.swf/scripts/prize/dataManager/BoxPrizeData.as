package prize.dataManager
{
   public class BoxPrizeData
   {
      
      private var _needStar:int;
      
      private var _belly:int;
      
      private var _gold:int;
      
      private var _exp:int;
      
      private var _renown:int;
      
      private var _itemId:Array;
      
      public function BoxPrizeData()
      {
         super();
      }
      
      public function get needStar() : int
      {
         return this._needStar;
      }
      
      public function set needStar(param1:int) : void
      {
         this._needStar = param1;
      }
      
      public function get belly() : int
      {
         return this._belly;
      }
      
      public function set belly(param1:int) : void
      {
         this._belly = param1;
      }
      
      public function get gold() : int
      {
         return this._gold;
      }
      
      public function set gold(param1:int) : void
      {
         this._gold = param1;
      }
      
      public function get exp() : int
      {
         return this._exp;
      }
      
      public function set exp(param1:int) : void
      {
         this._exp = param1;
      }
      
      public function get renown() : int
      {
         return this._renown;
      }
      
      public function set renown(param1:int) : void
      {
         this._renown = param1;
      }
      
      public function get itemId() : Array
      {
         return this._itemId;
      }
      
      public function set itemId(param1:Array) : void
      {
         this._itemId = param1;
      }
   }
}

