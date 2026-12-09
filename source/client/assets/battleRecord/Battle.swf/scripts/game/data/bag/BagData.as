package game.data.bag
{
   import flash.utils.Dictionary;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   
   public class BagData
   {
      
      private var _gid2ItemMap:Dictionary = new Dictionary();
      
      private var _item2GidMap:Dictionary = new Dictionary();
      
      private var _firstGridIndex:int;
      
      private var _currentGrids:int = -1;
      
      private var _maxGrids:uint;
      
      public function BagData()
      {
         super();
      }
      
      public function get firstGridIndex() : int
      {
         return this._firstGridIndex;
      }
      
      public function set firstGridIndex(param1:int) : void
      {
         this._firstGridIndex = param1;
      }
      
      public function set currentGrids(param1:int) : void
      {
         this._currentGrids = param1;
      }
      
      public function get currentGrids() : int
      {
         return this._currentGrids;
      }
      
      public function set maxGrids(param1:uint) : void
      {
         this._maxGrids = param1;
      }
      
      public function get maxGrids() : uint
      {
         return this._maxGrids;
      }
      
      public function addGrid(param1:int, param2:game.items.framework.items.Item) : void
      {
         if(this._gid2ItemMap[param1] == param2)
         {
            return;
         }
         if(!param2)
         {
            if(this._gid2ItemMap[param1])
            {
               delete this._item2GidMap[this._gid2ItemMap[param1]];
            }
            delete this._gid2ItemMap[param1];
            return;
         }
         var _loc3_:Number = Number(this._item2GidMap[param2]);
         if(!isNaN(_loc3_))
         {
            delete this._gid2ItemMap[_loc3_];
         }
         var _loc4_:game.items.framework.items.Item = this._gid2ItemMap[param1];
         this._gid2ItemMap[param1] = param2;
         this._item2GidMap[param2] = param1;
         if(_loc4_)
         {
            delete this._item2GidMap[_loc4_];
         }
      }
      
      public function getItemGridByTempID(param1:int) : int
      {
         var _loc3_:game.items.framework.items.Item = null;
         var _loc2_:int = this.firstGridIndex;
         while(_loc2_ <= this.currentGrids)
         {
            _loc3_ = this._gid2ItemMap[_loc2_];
            if(Boolean(_loc3_) && _loc3_.itemTemplateID == param1)
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function numItems(param1:int) : int
      {
         var _loc3_:game.items.framework.items.Item = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this._gid2ItemMap)
         {
            if(IBasicInterface(_loc3_.template).id == param1)
            {
               _loc2_ += _loc3_.item_num;
            }
         }
         return _loc2_;
      }
      
      public function numItem(param1:int) : int
      {
         var _loc3_:game.items.framework.items.Item = null;
         var _loc2_:int = 0;
         for each(_loc3_ in this._gid2ItemMap)
         {
            if(_loc3_.item_id == param1)
            {
               _loc2_ += _loc3_.item_num;
            }
         }
         return _loc2_;
      }
      
      public function getGridByIndex(param1:uint) : game.items.framework.items.Item
      {
         return this._gid2ItemMap[param1];
      }
      
      public function getLastGridsNum() : int
      {
         if(this.currentGrids == -1)
         {
            return this.maxGrids - this.listUsedGrids().length;
         }
         return this.currentGrids - this.listUsedGrids().length;
      }
      
      public function getItemGid(param1:game.items.framework.items.Item) : int
      {
         return this._item2GidMap[param1];
      }
      
      public function listGridItems() : Vector.<game.items.framework.items.Item>
      {
         var _loc2_:* = undefined;
         var _loc1_:Vector.<game.items.framework.items.Item> = Vector.<game.items.framework.items.Item>([]);
         for each(_loc2_ in this._gid2ItemMap)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function listUsedGrids() : Array
      {
         var _loc2_:* = undefined;
         var _loc1_:Array = [];
         for(_loc2_ in this._gid2ItemMap)
         {
            _loc1_.push(_loc2_);
         }
         return _loc1_;
      }
      
      public function getFirstCanUseGrid() : int
      {
         var _loc1_:int = this.firstGridIndex + this.maxGrids;
         var _loc2_:uint = uint(this.firstGridIndex);
         while(_loc2_ < _loc1_)
         {
            if(!this._gid2ItemMap[_loc2_])
            {
               return _loc2_;
            }
            _loc2_++;
         }
         return -1;
      }
      
      public function clear() : void
      {
         var _loc1_:String = null;
         for(_loc1_ in this._gid2ItemMap)
         {
            ItemManager.getInstance().unregItemInstance(this._gid2ItemMap[_loc1_].item_id);
            delete this._item2GidMap[this._gid2ItemMap[_loc1_]];
            delete this._gid2ItemMap[_loc1_];
         }
      }
      
      public function sortOn(param1:String, param2:uint) : Vector.<game.items.framework.items.Item>
      {
         var sortFun:Function = null;
         var propertyName:String = param1;
         var type:uint = param2;
         sortFun = function(param1:game.items.framework.items.Item, param2:game.items.framework.items.Item):int
         {
            var _loc3_:Boolean = false;
            var _loc4_:Number = NaN;
            var _loc5_:Number = NaN;
            if(param1.hasOwnProperty(propertyName))
            {
               _loc4_ = Number(param1[propertyName]);
               _loc5_ = Number(param2[propertyName]);
            }
            else
            {
               if(!Object(param1.template).hasOwnProperty(propertyName))
               {
                  throw new Error("没有属性:" + propertyName);
               }
               _loc4_ = Number(param1.template[propertyName]);
               _loc5_ = Number(param2.template[propertyName]);
            }
            if(_loc4_ > _loc5_)
            {
               return type ? -1 : 1;
            }
            if(_loc4_ < _loc5_)
            {
               return type ? 1 : -1;
            }
            return 0;
         };
         var vc:Vector.<game.items.framework.items.Item> = this.listGridItems();
         vc.sort(sortFun);
         return vc;
      }
      
      public function getItemsByCondition(param1:Function) : Array
      {
         var _loc3_:* = undefined;
         var _loc2_:Array = [];
         for(_loc3_ in this._item2GidMap)
         {
            if(param1(_loc3_))
            {
               _loc2_.push(_loc3_);
            }
         }
         return _loc2_;
      }
      
      public function checkBagIsFull(param1:Array) : Boolean
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc6_:int = 0;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc10_:Object = null;
         var _loc11_:IBasicInterface = null;
         for each(_loc4_ in this._gid2ItemMap)
         {
            _loc2_ = int(param1.length);
            _loc3_++;
            if(_loc2_ == 0)
            {
               break;
            }
            _loc8_ = 0;
            while(_loc8_ < _loc2_)
            {
               _loc9_ = param1[_loc8_];
               if(_loc9_.itemTempId == _loc4_.itemTemplateID)
               {
                  if(_loc4_.item_num + _loc9_.num <= _loc4_.maxStacking)
                  {
                     param1.splice(_loc8_,1);
                  }
                  break;
               }
               _loc8_++;
            }
         }
         if(param1.length == 0)
         {
            return false;
         }
         _loc2_ = int(param1.length);
         var _loc5_:int = 0;
         if(this.currentGrids == -1)
         {
            _loc6_ = this.maxGrids - _loc3_;
         }
         else
         {
            _loc6_ = this.currentGrids - _loc3_;
         }
         var _loc7_:int = 0;
         while(_loc7_ < _loc2_)
         {
            _loc10_ = param1[_loc7_];
            _loc11_ = ItemManager.getInstance().getItemTemplate(String(_loc10_.itemTempId));
            _loc5_ += Math.ceil(_loc10_.num / _loc11_.maxStacking);
            _loc7_++;
         }
         if(_loc6_ >= _loc5_)
         {
            return false;
         }
         return true;
      }
   }
}

