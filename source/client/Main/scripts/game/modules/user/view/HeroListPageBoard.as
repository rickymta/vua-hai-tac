package game.modules.user.view
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.manager.UrlManager;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.EmployHeadButton;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.employeesList.ImageSelectAbleButton;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISprite;
   
   public final class HeroListPageBoard extends UISprite
   {
      
      private var _eachLineNumber:uint = 2;
      
      private var _lineMaxNumber:uint = 6;
      
      private var _box:UIBox;
      
      private var _pageDataList:Vector.<uint>;
      
      private var _currentSelectItem:EmployHeadButton;
      
      public var selectedChangeCallBack:Function;
      
      public const EACH_LINE_MIN_NUMBER:int = 2;
      
      public const LINE_MAX_NUMBER:int = 6;
      
      public function HeroListPageBoard(param1:Function)
      {
         super();
         this.selectedChangeCallBack = param1;
         this._box = new UIBox();
         this._box.lineMaxChildrenNumber = this._eachLineNumber;
         this._box.lineSpace = -1;
         this._box.rowSpace = -2;
         this._box.styleToLine();
         this._box.x = 7;
         this._box.y = 23;
         this.addChild(this._box);
      }
      
      protected function setItemSelected(param1:EmployHeadButton) : void
      {
         if(this._currentSelectItem)
         {
            this._currentSelectItem.selected = false;
         }
         this._currentSelectItem = param1;
         param1.selected = true;
         if(this.selectedChangeCallBack != null)
         {
            this.selectedChangeCallBack(param1.tid);
         }
      }
      
      public function setSeletedByPosition(param1:uint) : void
      {
         var _loc2_:EmployHeadButton = null;
         if(param1 < this._box.numChildren)
         {
            _loc2_ = this._box.getChildAt(param1) as EmployHeadButton;
            this.setItemSelected(_loc2_);
         }
      }
      
      public function setSeletedByHeroid(param1:uint) : void
      {
         var _loc4_:EmployHeadButton = null;
         var _loc2_:uint = uint(this._box.numChildren);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._box.getChildAt(_loc3_) as EmployHeadButton;
            if(_loc4_.tid == param1)
            {
               this.setItemSelected(_loc4_);
            }
            _loc3_++;
         }
      }
      
      public function getPostionItemid(param1:uint) : int
      {
         var _loc3_:EmployHeadButton = null;
         var _loc2_:uint = uint(this._box.numChildren);
         if(param1 < _loc2_)
         {
            _loc3_ = this._box.getChildAt(param1) as EmployHeadButton;
            if(_loc3_)
            {
               return _loc3_.tid;
            }
         }
         return -1;
      }
      
      public function refreshData(param1:Vector.<uint>, param2:int = 2, param3:uint = 6) : void
      {
         var _loc7_:EmployHeadButton = null;
         if(param2 > this.EACH_LINE_MIN_NUMBER)
         {
            this._eachLineNumber = param2;
         }
         if(param3 > this.LINE_MAX_NUMBER)
         {
            this._lineMaxNumber = param3;
         }
         this._pageDataList = param1;
         while(this._box.numChildren > 0)
         {
            this._box.removeChildAt(0);
         }
         var _loc4_:int = this._eachLineNumber * this._lineMaxNumber;
         var _loc5_:int = int(param1.length);
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_)
         {
            _loc7_ = new EmployHeadButton();
            _loc7_.imageURLgetter = this.getHeroHeadImgURL;
            this._box.addChild(_loc7_);
            if(_loc6_ < _loc5_)
            {
               _loc7_.selectedChangeCallBack = this.onItemSelectChange;
               _loc7_.tid = this._pageDataList[_loc6_];
            }
            else
            {
               _loc7_.visible = false;
               _loc7_.removeImage();
               _loc7_.selectedChangeCallBack = null;
            }
            _loc6_++;
         }
         this._currentSelectItem = null;
      }
      
      protected function onItemSelectChange(param1:ImageSelectAbleButton) : void
      {
         if(this._currentSelectItem != param1)
         {
            this.setItemSelected(param1 as EmployHeadButton);
         }
         else if(this._currentSelectItem)
         {
            this._currentSelectItem.selected = true;
         }
      }
      
      private function getHeroHeadImgURL(param1:uint) : String
      {
         var _loc4_:uint = 0;
         var _loc2_:HeroDetailData = MainData.getInstance().groupData.indexHeroByid(param1);
         var _loc3_:String = "";
         if(_loc2_)
         {
            _loc4_ = uint(_loc2_.htid);
            _loc3_ = HeroDataUtil.indexHeroSmallHeadImgBytid(_loc4_);
            _loc3_ = UrlManager.getHeroUrl(_loc3_);
         }
         return _loc3_;
      }
      
      public function get eachLineNumber() : uint
      {
         return this._eachLineNumber;
      }
      
      public function get currentSelectItem() : ImageSelectAbleButton
      {
         return this._currentSelectItem;
      }
   }
}

