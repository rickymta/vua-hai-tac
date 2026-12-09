package game.compose
{
   public class ItemComposeManager
   {
      
      private static var _map:*;
      
      public function ItemComposeManager()
      {
         super();
      }
      
      public static function initGemComposeData(param1:XML) : void
      {
         var _loc2_:XML = null;
         _map = {};
         for each(_loc2_ in param1.children())
         {
            _map[_loc2_.@sourceID] = new ItemCompose(_loc2_);
         }
      }
      
      public static function getGemComposeInfo(param1:int) : IItemCompose
      {
         return _map[param1];
      }
      
      public static function getGemComposeInfoByComposeID(param1:int) : IItemCompose
      {
         var _loc2_:IItemCompose = null;
         for each(_loc2_ in _map)
         {
            if(_loc2_.composeID == param1)
            {
               return _loc2_;
            }
         }
         return null;
      }
   }
}

import game.compose.IItemCompose;

class ItemCompose implements IItemCompose
{
   
   private var _composeID:int;
   
   private var _needBely:int;
   
   private var _needGold:int;
   
   private var _num:int;
   
   private var _sourceID:int;
   
   private var _targetID:int;
   
   public function ItemCompose(param1:XML)
   {
      super();
      this._composeID = param1.@composeID;
      this._needBely = param1.@needBely;
      this._needGold = param1.@needGold;
      this._num = param1.@num;
      this._sourceID = param1.@sourceID;
      this._targetID = param1.@targetID;
   }
   
   public function get composeID() : int
   {
      return this._composeID;
   }
   
   public function get needBely() : int
   {
      return this._needBely;
   }
   
   public function get needGold() : int
   {
      return this._needGold;
   }
   
   public function get num() : int
   {
      return this._num;
   }
   
   public function get sourceID() : int
   {
      return this._sourceID;
   }
   
   public function get targetID() : int
   {
      return this._targetID;
   }
}
