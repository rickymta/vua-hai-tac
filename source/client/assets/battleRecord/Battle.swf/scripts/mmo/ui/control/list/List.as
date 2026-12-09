package mmo.ui.control.list
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.ItemRender;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.event.ListEvent;
   
   public class List extends UISprite
   {
      
      protected var datas:Array;
      
      protected var itemRenderArr:Array;
      
      protected var itemFactory:ClassFactory;
      
      protected var sumHight:int;
      
      protected var rowWidth:int;
      
      protected var rowHeight:int;
      
      protected var _selectedImg:UISkin;
      
      protected var _fouceImg:UISkin;
      
      protected var _selectedIndex:int = -1;
      
      private var panel:UISprite;
      
      private var scrollPanel:ScrollPane;
      
      private var _showScroll:Boolean;
      
      protected var hgap:int;
      
      public var canFouces:Boolean = true;
      
      public var canSelected:Boolean = true;
      
      private var bgSkin:UISkin;
      
      public function List(param1:int, param2:int = 22, param3:ClassFactory = null, param4:int = 0)
      {
         super();
         this.rowWidth = param1;
         this.rowHeight = param2;
         this.hgap = param4;
         this.itemRenderArr = [];
         this.datas = [];
         this.itemFactory = param3;
         this.itemFactory || (this.itemFactory = new ClassFactory(ItemRender));
         this.panel = new UISprite();
         this.addChild(this.panel);
         this.setselectedImg(UIManager.getUISkin("list_select"));
         this.setfoucedImg(UIManager.getUISkin("list_select"));
      }
      
      public function bind(param1:Array, param2:ClassFactory = null) : void
      {
         param2 && (this.itemFactory = param2);
         this.clearAll();
         this.addItems(param1);
      }
      
      public function setselectedImg(param1:UISkin) : void
      {
         if(Boolean(this._selectedImg) && Boolean(this._selectedImg.parent))
         {
            this._selectedImg.parent.removeChild(this._selectedImg);
         }
         this._selectedImg = param1;
         this._selectedImg.setSize(this.rowWidth,this.rowHeight);
      }
      
      public function setfoucedImg(param1:UISkin) : void
      {
         if(Boolean(this._fouceImg) && Boolean(this._fouceImg.parent))
         {
            this._fouceImg.parent.removeChild(this._fouceImg);
         }
         this._fouceImg = param1;
         this._fouceImg.setSize(this.rowWidth,this.rowHeight);
      }
      
      public function showScroll(param1:int) : void
      {
         if(this._showScroll)
         {
            this.scrollPanel.updateMaxHeight(param1);
         }
         else
         {
            this.scrollPanel = new ScrollPane(this.rowWidth,param1);
            this.addChild(this.scrollPanel);
            this.scrollPanel.addToPane(this.panel);
         }
         this._showScroll = true;
      }
      
      public function showBg(param1:UISkin, param2:int, param3:int) : void
      {
         if(this.bgSkin)
         {
            this.removeChild(this.bgSkin);
         }
         this.bgSkin = param1;
         this.addChildAt(param1,0);
         this.bgSkin.setSize(param2,param3);
      }
      
      public function addItem(param1:Object) : void
      {
         this.addData(param1);
         this._showScroll && this.scrollPanel.updateUI();
      }
      
      private function addData(param1:Object, param2:Boolean = false) : void
      {
         var _loc5_:UISkin = null;
         var _loc3_:ItemRender = this.itemFactory.newInstance() as ItemRender;
         this.panel.addChildAt(_loc3_,0);
         _loc3_.setData(param1,this.itemRenderArr);
         _loc3_.setSize(this.rowWidth,this.rowHeight);
         if(param2)
         {
            _loc5_ = UIManager.getUISkin("ChangeGoodsHaveIcon");
            _loc3_.addChild(_loc5_);
         }
         var _loc4_:int = int(this.datas.length);
         this.addItemAndResetSumPosition(_loc3_,_loc4_,_loc4_);
         _loc3_.addEventListener(MouseEvent.ROLL_OUT,this.onRollOut);
         _loc3_.addEventListener(MouseEvent.ROLL_OVER,this.onRollOver);
         _loc3_.addEventListener(MouseEvent.CLICK,this.onClick);
         this.itemRenderArr.push(_loc3_);
         this.datas.push(param1);
      }
      
      protected function removeItemAndResetSumPosition(param1:ItemRender, param2:int, param3:int) : void
      {
         this.sumHight -= this.rowHeight + this.hgap;
      }
      
      protected function addItemAndResetSumPosition(param1:ItemRender, param2:int, param3:int) : void
      {
         param1.y = this.sumHight;
         this.sumHight += this.rowHeight + this.hgap;
      }
      
      public function addItems(param1:Array, param2:Array = null) : void
      {
         var _loc4_:int = 0;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc3_:int = int(param1.length);
         if(param2 != null)
         {
            _loc4_ = 0;
            while(_loc4_ < _loc3_)
            {
               _loc5_ = false;
               if(param1[_loc4_].index == 6 || param1[_loc4_].index == 7 || param1[_loc4_].index == 5)
               {
                  if(param2.indexOf(param1[_loc4_].judeId) != -1)
                  {
                     _loc5_ = true;
                  }
               }
               else if(param2.indexOf(param1[_loc4_].goodsId) != -1)
               {
                  _loc5_ = true;
               }
               this.addData(param1[_loc4_],_loc5_);
               _loc4_++;
            }
         }
         else
         {
            _loc6_ = 0;
            while(_loc6_ < _loc3_)
            {
               this.addData(param1[_loc6_]);
               _loc6_++;
            }
         }
         this._showScroll && this.scrollPanel.updateUI();
      }
      
      public function updateItem(param1:int, param2:Object) : void
      {
         var _loc3_:ItemRender = this.itemRenderArr[param1] as ItemRender;
         if(_loc3_)
         {
            _loc3_.setData(param2,this.itemRenderArr);
         }
      }
      
      public function removeItemAt(param1:int) : void
      {
         var _loc2_:ItemRender = this.itemRenderArr[param1];
         if(!_loc2_)
         {
            return;
         }
         this.itemRenderArr.splice(param1,1);
         this.datas.splice(param1,1);
         this.removeItemAndResetSumPosition(_loc2_,this.datas.length,param1);
         this._selectedIndex = -1;
         this._selectedImg.parent && this._selectedImg.parent.removeChild(this._selectedImg);
         this._fouceImg.parent && this._fouceImg.parent.removeChild(this._fouceImg);
         this.panel.removeChild(_loc2_);
         _loc2_.dispose();
         _loc2_ = null;
         this.updateList();
         this._showScroll && this.scrollPanel.updateUI();
      }
      
      public function removeItem(param1:Object) : void
      {
         var _loc2_:int = this.datas.indexOf(param1);
         this.removeItemAt(_loc2_);
      }
      
      public function clearAll() : void
      {
         var _loc1_:UISprite = null;
         this.sumHight = 0;
         this._fouceImg.parent && this._fouceImg.parent.removeChild(this._fouceImg);
         this._selectedImg.parent && this._selectedImg.parent.removeChild(this._selectedImg);
         this._selectedIndex = -1;
         for each(_loc1_ in this.itemRenderArr)
         {
            this.panel.removeChild(_loc1_);
            _loc1_.dispose();
         }
         this.itemRenderArr.length = 0;
         this.datas.length = 0;
      }
      
      public function sortItem(param1:int, param2:String) : void
      {
         this.datas.sortOn(param2,param1);
         var _loc3_:int = int(this.datas.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this.updateItem(_loc4_,this.datas[_loc4_]);
            _loc4_++;
         }
      }
      
      protected function updateList() : void
      {
         var _loc3_:ItemRender = null;
         var _loc1_:int = int(this.itemRenderArr.length);
         var _loc2_:int = 0;
         while(_loc2_ < _loc1_)
         {
            _loc3_ = this.itemRenderArr[_loc2_] as ItemRender;
            _loc3_.y = _loc2_ * (this.rowHeight + this.hgap);
            _loc2_++;
         }
      }
      
      protected function onRollOut(param1:MouseEvent) : void
      {
         ItemRender(param1.currentTarget).handler_focusOut();
         this._fouceImg.parent && this._fouceImg.parent.removeChild(this._fouceImg);
      }
      
      protected function onRollOver(param1:MouseEvent) : void
      {
         var _loc2_:ItemRender = ItemRender(param1.currentTarget);
         if(!this.canFouces)
         {
            return;
         }
         _loc2_.handler_focusIn(this._fouceImg);
      }
      
      public function get selectedIndex() : int
      {
         return this._selectedIndex;
      }
      
      public function set selectedIndex(param1:int) : void
      {
         var _loc2_:ItemRender = this.itemRenderArr[param1] as ItemRender;
         if(!_loc2_ || !this.canSelected)
         {
            return;
         }
         _loc2_.handler_selected(this._selectedImg);
         this._selectedIndex = param1;
         dispatchEvent(new ListEvent(ListEvent.selected_Change,this.selectedData));
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         var _loc2_:ItemRender = ItemRender(param1.currentTarget);
         var _loc3_:int = this.itemRenderArr.indexOf(_loc2_);
         this.selectedIndex = _loc3_;
         this.dispatchEvent(new ListEvent(ListEvent.clickItem,this.datas[_loc3_]));
      }
      
      public function set selectedData(param1:Object) : void
      {
         this.selectedIndex = this.datas.indexOf(param1);
      }
      
      public function get selectedData() : Object
      {
         return this.datas[this.selectedIndex];
      }
      
      public function get dataSource() : Array
      {
         return this.datas;
      }
      
      public function itemCount() : int
      {
         return this.datas.length;
      }
      
      public function getdataForIndex(param1:int) : Object
      {
         return this.datas[param1];
      }
      
      override public function dispose() : void
      {
         this.clearAll();
         this._selectedImg.dispose();
         this._fouceImg.dispose();
         super.dispose();
      }
   }
}

