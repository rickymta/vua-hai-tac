package game.data.bag
{
   import game.data.BindableData;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import game.net.NetConst;
   import mx.events.PropertyChangeEvent;
   
   public dynamic class BagsData extends BindableData
   {
      
      public var tmp_bag_expire_time:Number;
      
      private var _user_bag:BagData = new BagData();
      
      private var _tmp_bag:BagData = new BagData();
      
      private var _mission_bag:BagData = new BagData();
      
      private var _depot_bag:BagData = new BagData();
      
      private var _1723727854currentGridItem:Array;
      
      public function BagsData()
      {
         super();
      }
      
      public function get userBag() : BagData
      {
         return this._user_bag;
      }
      
      private function set user_bag(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            this._user_bag.addGrid(_loc2_,ItemFactory.creatItem(param1[_loc2_]));
         }
      }
      
      public function get temBag() : BagData
      {
         return this._tmp_bag;
      }
      
      private function set tmp_bag(param1:Object) : void
      {
         var _loc2_:* = undefined;
         var _loc3_:game.items.framework.items.Item = null;
         for(_loc2_ in param1)
         {
            _loc3_ = ItemFactory.creatItem(param1[_loc2_]);
            this._tmp_bag.addGrid(_loc2_,_loc3_);
            _loc3_.item_disTime = this.tmp_bag_expire_time;
         }
      }
      
      public function get missionBag() : BagData
      {
         return this._mission_bag;
      }
      
      private function set mission_bag(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            this._mission_bag.addGrid(_loc2_,ItemFactory.creatItem(param1[_loc2_]));
         }
      }
      
      public function get depotBag() : BagData
      {
         return this._depot_bag;
      }
      
      private function set depot_bag(param1:Object) : void
      {
         var _loc2_:* = undefined;
         for(_loc2_ in param1)
         {
            this._depot_bag.addGrid(_loc2_,ItemFactory.creatItem(param1[_loc2_]));
         }
      }
      
      private function set user_bag_grid_start(param1:int) : void
      {
         this._user_bag.firstGridIndex = param1;
      }
      
      private function set user_bag_max_grid(param1:int) : void
      {
         this._user_bag.currentGrids = param1;
      }
      
      private function set user_bag_grid_num(param1:int) : void
      {
         this._user_bag.maxGrids = param1;
      }
      
      private function set tmp_bag_grid_start(param1:int) : void
      {
         this._tmp_bag.firstGridIndex = param1;
      }
      
      private function set tmp_bag_grid_num(param1:int) : void
      {
         this._tmp_bag.currentGrids = this._tmp_bag.maxGrids = param1;
      }
      
      private function set mission_bag_grid_start(param1:int) : void
      {
         this._mission_bag.firstGridIndex = param1;
      }
      
      private function set mission_bag_grid_num(param1:int) : void
      {
         this._mission_bag.currentGrids = this._mission_bag.maxGrids = param1;
      }
      
      private function set depot_bag_grid_start(param1:int) : void
      {
         this._depot_bag.firstGridIndex = param1;
      }
      
      private function set depot_bag_max_grid(param1:int) : void
      {
         this._depot_bag.currentGrids = param1;
      }
      
      private function set depot_bag_grid_num(param1:int) : void
      {
         this._depot_bag.maxGrids = param1;
      }
      
      override protected function parseProtoData(param1:Object) : void
      {
         var _loc2_:String = null;
         this.tmp_bag_expire_time = param1.tmp_bag_expire_time;
         for(_loc2_ in param1)
         {
            this[_loc2_] = param1[_loc2_];
         }
      }
      
      public function setGridItem(param1:int, param2:game.items.framework.items.Item) : void
      {
         var _loc3_:BagData = this.getBagByGridIndex(param1);
         _loc3_.addGrid(param1,param2);
         if(param2)
         {
            param2.item_disTime = this.tmp_bag_expire_time;
         }
         this.currentGridItem = [[param1,param2]];
      }
      
      public function openGrid(param1:int, param2:game.items.framework.items.Item, param3:String = "user") : void
      {
         switch(param3)
         {
            case "user":
               this._user_bag.currentGrids += 1;
               break;
            case "depot":
               this._depot_bag.currentGrids += 1;
         }
         this.setGridItem(param1,param2);
      }
      
      public function setGridItems(param1:Vector.<GridItem>) : void
      {
         var _loc3_:GridItem = null;
         var _loc2_:Array = [];
         for each(_loc3_ in param1)
         {
            this.setGridItem(_loc3_.grid,_loc3_.item);
            _loc2_.push([_loc3_.grid,_loc3_.item]);
         }
         this.currentGridItem = _loc2_;
      }
      
      public function getNumItemByItemTemplate(param1:int) : int
      {
         var _loc3_:int = 0;
         var _loc4_:game.items.framework.items.Item = null;
         var _loc2_:Vector.<game.items.framework.items.Item> = this.userBag.listGridItems();
         for each(_loc4_ in _loc2_)
         {
            if(_loc4_.itemTemplateID == param1)
            {
               _loc3_ += _loc4_.item_num;
            }
         }
         return _loc3_;
      }
      
      public function getGridItem(param1:int) : game.items.framework.items.Item
      {
         return this.getBagByGridIndex(param1).getGridByIndex(param1);
      }
      
      public function swapGrids(param1:int, param2:int) : void
      {
         var _loc3_:game.items.framework.items.Item = this.getGridItem(param1);
         var _loc4_:game.items.framework.items.Item = this.getGridItem(param2);
         this.setGridItem(param2,_loc3_);
         this.setGridItem(param1,_loc4_);
      }
      
      override protected function getRemoteMethod() : String
      {
         return NetConst.CS_BAG_BAGINFO;
      }
      
      public function getBagByGridIndex(param1:int) : BagData
      {
         var _loc2_:Array = [this._user_bag,this._tmp_bag,this._mission_bag,this._depot_bag];
         _loc2_.sortOn("firstGridIndex",Array.NUMERIC);
         if(param1 >= _loc2_[3].firstGridIndex)
         {
            return BagData(_loc2_[3]);
         }
         if(param1 >= _loc2_[2].firstGridIndex)
         {
            return BagData(_loc2_[2]);
         }
         if(param1 >= _loc2_[1].firstGridIndex)
         {
            return BagData(_loc2_[1]);
         }
         return BagData(_loc2_[0]);
      }
      
      override public function get bindalbeProperties() : Array
      {
         return super.bindalbeProperties.concat("currentGridItem");
      }
      
      [Bindable(event="propertyChange")]
      public function get currentGridItem() : Array
      {
         return this._1723727854currentGridItem;
      }
      
      public function set currentGridItem(param1:Array) : void
      {
         var _loc2_:Object = this._1723727854currentGridItem;
         if(_loc2_ !== param1)
         {
            this._1723727854currentGridItem = param1;
            if(this.hasEventListener("propertyChange"))
            {
               this.dispatchEvent(PropertyChangeEvent.createUpdateEvent(this,"currentGridItem",_loc2_,param1));
            }
         }
      }
   }
}

