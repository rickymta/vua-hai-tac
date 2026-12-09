package gameData.requestStruck
{
   import game.items.framework.items.Item;
   
   public class RequestGetGift
   {
      
      private var _belly:uint;
      
      private var _exp:uint;
      
      private var _energyStone:uint;
      
      private var _elementStone:uint;
      
      private var _demonKernel:uint;
      
      private var _items:Vector.<Item>;
      
      private var _hideLevelInfo:Array;
      
      private var _goldCost:uint;
      
      public function RequestGetGift()
      {
         super();
      }
      
      public function refreshBelly(param1:uint) : void
      {
         this._belly = param1;
      }
      
      public function refreshExp(param1:uint) : void
      {
         this._exp = param1;
      }
      
      public function refreshEnergyStone(param1:uint) : void
      {
         this._energyStone = param1;
      }
      
      public function refreshElementStone(param1:uint) : void
      {
         this._elementStone = param1;
      }
      
      public function refreshDemonKernel(param1:uint) : void
      {
         this._demonKernel = param1;
      }
      
      public function refreshItems(param1:Vector.<Item>) : void
      {
         this._items = param1;
      }
      
      public function refreshHideLevelInfo(param1:Array) : void
      {
         this._hideLevelInfo = param1;
      }
      
      public function refreshGoldCost(param1:uint) : void
      {
         this._goldCost = param1;
      }
      
      public function get belly() : uint
      {
         return this._belly;
      }
      
      public function get exp() : uint
      {
         return this._exp;
      }
      
      public function get energyStone() : uint
      {
         return this._energyStone;
      }
      
      public function get elementStone() : uint
      {
         return this._elementStone;
      }
      
      public function get items() : Vector.<Item>
      {
         return this._items;
      }
      
      public function get hideLevelInfo() : Array
      {
         return this._hideLevelInfo;
      }
      
      public function get demonKernel() : uint
      {
         return this._demonKernel;
      }
      
      public function get goldCost() : uint
      {
         return this._goldCost;
      }
   }
}

