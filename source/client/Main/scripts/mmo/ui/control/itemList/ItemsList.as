package mmo.ui.control.itemList
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.itemList.item.IItemOfItemsList;
   import util.DisplayHelper;
   
   public class ItemsList extends UISprite
   {
      
      protected var _eachLineNumber:uint = 2;
      
      protected var _lineMaxNumber:uint = 6;
      
      protected var box:UIBox;
      
      protected var dataList:Vector.<Object>;
      
      protected var itemList:Vector.<IItemOfItemsList>;
      
      protected var itemClass:Class;
      
      private var hideEmptyItem:Boolean;
      
      protected var disposed:Boolean;
      
      public const EACH_LINE_MIN_NUMBER:int = 2;
      
      public const LINE_MAX_NUMBER:int = 6;
      
      public function ItemsList(param1:Class, param2:Boolean = true)
      {
         super();
         this.itemClass = param1;
         this.hideEmptyItem = param2;
         this.itemList = new Vector.<IItemOfItemsList>();
      }
      
      public function refreshData(param1:Vector.<Object>, param2:ItemsListStyle = null) : void
      {
         if(param2 == null)
         {
            param2 = new ItemsListStyle();
         }
         this.dataList = param1;
         this._eachLineNumber = param2.lineEachNum;
         this._lineMaxNumber = param2.rowMaxNum;
         if(this.box == null)
         {
            this.createBox();
         }
         this.box.lineMaxChildrenNumber = this._eachLineNumber;
         this.createItemsOfList();
         this.refreshItemData();
         this.box.refresh();
      }
      
      protected function createBox() : void
      {
         this.box = new UIBox();
         this.box.lineSpace = -1;
         this.box.rowSpace = -2;
         this.box.styleToLine();
         this.addChild(this.box);
      }
      
      protected function createItemsOfList() : void
      {
         var _loc2_:IItemOfItemsList = null;
         var _loc3_:uint = 0;
         var _loc4_:int = 0;
         var _loc5_:uint = 0;
         var _loc6_:int = 0;
         var _loc1_:uint = this._eachLineNumber * this._lineMaxNumber;
         if(this.itemList.length > _loc1_)
         {
            _loc3_ = this.itemList.length - _loc1_;
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc2_ = this.itemList.pop();
               DisplayHelper.removeFromStage(_loc2_ as DisplayObject);
               if(_loc2_ is UISprite)
               {
                  (_loc2_ as UISprite).dispose();
               }
               if(_loc2_ is MovieClip)
               {
                  (_loc2_ as MovieClip).stop();
               }
               _loc4_++;
            }
         }
         else
         {
            _loc5_ = _loc1_ - this.itemList.length;
            _loc6_ = 0;
            while(_loc6_ < _loc5_)
            {
               _loc2_ = new this.itemClass();
               this.itemList.push(_loc2_);
               this.box.addChild(_loc2_ as DisplayObject);
               _loc6_++;
            }
         }
      }
      
      protected function refreshItemData() : void
      {
         var _loc4_:IItemOfItemsList = null;
         var _loc1_:int = int(this.itemList.length);
         var _loc2_:uint = this.dataList.length;
         var _loc3_:int = 0;
         while(_loc3_ < _loc1_)
         {
            _loc4_ = this.itemList[_loc3_];
            if(_loc3_ < _loc2_)
            {
               _loc4_.itemData = this.dataList[_loc3_];
               !(_loc4_ as DisplayObject).visible && ((_loc4_ as DisplayObject).visible = true);
            }
            else
            {
               if(this.hideEmptyItem)
               {
                  (_loc4_ as DisplayObject).visible && ((_loc4_ as DisplayObject).visible = false);
               }
               else
               {
                  !(_loc4_ as DisplayObject).visible && ((_loc4_ as DisplayObject).visible = true);
               }
               _loc4_.reset();
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         this.disposed = true;
         this.dataList.length = 0;
         this.itemList.length = 0;
         this.itemClass = null;
      }
      
      public function get eachLineNumber() : uint
      {
         return this._eachLineNumber;
      }
   }
}

