package game.modules.user.view.preciouseInherite
{
   import flash.display.DisplayObject;
   import flash.events.MouseEvent;
   import game.data.group.HeroDetailData;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   
   public class HeroPageListComponent extends UISprite
   {
      
      private var imgList:Vector.<ImageSelectAbleButton>;
      
      private var container:UIBox;
      
      private var _selectItem:ImageSelectAbleButton;
      
      private var pageIndexer:PageIndexerOfPreciouseInherit;
      
      private var currentPage:int = 0;
      
      private var totalPage:int;
      
      private var dataList:Vector.<HeroDetailData>;
      
      public var selectedChangeCallBack:Function;
      
      public var leftPageCallback:Function;
      
      public var rightPageCallback:Function;
      
      private const PAGE_ITEM_NUM:uint = 10;
      
      public function HeroPageListComponent()
      {
         super();
         this.addUI();
      }
      
      public function setSelectByPostion(param1:uint, param2:uint = 1) : void
      {
         var _loc3_:HeroDetailData = null;
         if(param1 >= 0 && this.dataList.length > param1 && param2 <= this.totalPage)
         {
            _loc3_ = this.dataList[param1];
            this.pageIndexer.refreshPageInfo(this.totalPage,param2);
            this._selectItem = this.imgList[param1];
            this.imgList[param1].selected = true;
            this.currentPage = this.pageIndexer.currentPage - 1;
            this.refreshPageItem();
            if(this.selectedChangeCallBack != null)
            {
               this.selectedChangeCallBack();
            }
         }
      }
      
      public function setSelectByHtid(param1:uint) : void
      {
         var _loc2_:HeroDetailData = null;
         var _loc6_:uint = 0;
         var _loc3_:int = int(this.dataList.length);
         var _loc4_:int = -1;
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_)
         {
            _loc2_ = this.dataList[_loc5_];
            if(_loc2_.htid == param1)
            {
               _loc4_ = _loc5_;
               break;
            }
            _loc5_++;
         }
         if(_loc4_ >= 0 && Boolean(_loc2_))
         {
            this.pageIndexer.refreshPageInfo(this.totalPage,Math.ceil((_loc4_ + 1) / this.PAGE_ITEM_NUM));
            _loc6_ = _loc4_ % this.PAGE_ITEM_NUM;
            this._selectItem = this.imgList[_loc6_];
            this.imgList[_loc6_].selected = true;
            this.currentPage = this.pageIndexer.currentPage - 1;
            this.refreshPageItem();
            if(this.selectedChangeCallBack != null)
            {
               this.selectedChangeCallBack();
            }
         }
      }
      
      public function refresh(param1:Vector.<HeroDetailData> = null) : void
      {
         this.dataList = param1;
         this.totalPage = Math.ceil(param1.length / this.PAGE_ITEM_NUM);
         if(this.totalPage == 0)
         {
            this.totalPage = 1;
         }
         this.refreshPageItem();
         this.pageIndexer.refreshPageInfo(this.totalPage,1);
         this.pageIndexer.leftClickCallBack = this.onLeftClick;
         this.pageIndexer.rightClickCallBack = this.onRightClick;
      }
      
      private function refreshPageItem() : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         var _loc4_:ImageSelectAbleButton = null;
         var _loc5_:uint = 0;
         var _loc1_:Vector.<HeroDetailData> = this.getPageList(this.currentPage * this.PAGE_ITEM_NUM,this.PAGE_ITEM_NUM);
         if(_loc1_)
         {
            _loc2_ = _loc1_.length;
            _loc3_ = 0;
            while(_loc3_ < this.PAGE_ITEM_NUM)
            {
               _loc4_ = this.imgList[_loc3_];
               if(_loc2_ > _loc3_)
               {
                  _loc5_ = uint((_loc1_[_loc3_] as HeroDetailData).htid);
                  _loc4_.tid = _loc5_;
                  _loc4_.visible = true;
                  this.addInterestListeners(_loc4_);
               }
               else
               {
                  _loc4_.visible = false;
                  this.removeInterestListeners(_loc4_);
               }
               _loc3_++;
            }
         }
      }
      
      private function getPageList(param1:uint, param2:uint) : Vector.<HeroDetailData>
      {
         return this.dataList.slice(param1,param1 + param2);
      }
      
      private function addUI() : void
      {
         var _loc2_:ImageSelectAbleButton = null;
         if(!this.container)
         {
            this.container = new UIBox();
         }
         if(!this.container.parent)
         {
            this.addChild(this.container);
         }
         this.container.styleToLine(2);
         this.container.rowSpace = -1;
         this.container.lineSpace = -1;
         this.container.y = 25;
         if(!this.pageIndexer)
         {
            this.pageIndexer = new PageIndexerOfPreciouseInherit();
            this.addChild(this.pageIndexer);
            this.pageIndexer.y = 299;
            this.pageIndexer.x = 2;
         }
         this.imgList = new Vector.<ImageSelectAbleButton>();
         var _loc1_:int = 0;
         while(_loc1_ < this.PAGE_ITEM_NUM)
         {
            _loc2_ = new ImageSelectAbleButton();
            this.container.addChild(_loc2_);
            _loc2_.visible = false;
            this.imgList.push(_loc2_);
            _loc1_++;
         }
      }
      
      protected function addInterestListeners(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.addEventListener(MouseEvent.CLICK,this.onSelect);
         }
      }
      
      protected function removeInterestListeners(param1:DisplayObject) : void
      {
         if(param1)
         {
            param1.removeEventListener(MouseEvent.CLICK,this.onSelect);
         }
      }
      
      private function onLeftClick() : void
      {
         this.currentPage = this.pageIndexer.currentPage - 1;
         this.refreshPageItem();
      }
      
      private function onRightClick() : void
      {
         this.currentPage = this.pageIndexer.currentPage - 1;
         this.refreshPageItem();
      }
      
      protected function onSelect(param1:MouseEvent) : void
      {
         param1.stopPropagation();
         if(this._selectItem)
         {
            if(this._selectItem != param1.currentTarget as ImageSelectAbleButton)
            {
               this._selectItem.reset();
            }
            if((param1.currentTarget as ImageSelectAbleButton).tid == this._selectItem.tid)
            {
               (param1.currentTarget as ImageSelectAbleButton).selected = true;
            }
         }
         this._selectItem = param1.currentTarget as ImageSelectAbleButton;
         if(this.selectedChangeCallBack != null)
         {
            this.selectedChangeCallBack();
         }
      }
      
      public function get selectItem() : ImageSelectAbleButton
      {
         return this._selectItem;
      }
   }
}

