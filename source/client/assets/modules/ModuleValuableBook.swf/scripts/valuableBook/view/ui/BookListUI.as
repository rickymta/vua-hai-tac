package valuableBook.view.ui
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.modules.mainUI.view.ValuabelBookModule;
   import game.mvc.module.ModuleManager;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.event.ButtonEvent;
   import util.Globalization;
   import valuableBook.bookManager.BookManager;
   
   public class BookListUI extends UISprite
   {
      
      public static const MAX_LIST_NUM:int = 8;
      
      private var _bg:UISkin;
      
      private var _listBg:UISkin;
      
      private var _listTitle:Label;
      
      private var _pageBtn:PageNavigator;
      
      public var listContainer:Sprite;
      
      public var checkBox:CheckBox;
      
      private var _listUIArr:Array = [];
      
      private var _curPage:int = 1;
      
      private var _bookListInfoArr:Array = [];
      
      private var _curListIds:Array = [];
      
      public var selListUI:ListUI;
      
      public var selListId:int = 0;
      
      public var selListIsFinish:Boolean = false;
      
      public var selListHasItem:Boolean = false;
      
      public var selListFun:Function;
      
      private var _lastOpenNodeIndex:int;
      
      public function BookListUI()
      {
         var _loc2_:ListUI = null;
         super();
         this._bg = UIManager.getUISkin("group_bg");
         this._bg.width = 723;
         this._bg.height = 490;
         this.addChild(this._bg);
         this._listBg = UIManager.getUISkin("pane_bg");
         this._listBg.x = 8;
         this._listBg.y = 5;
         this._listBg.width = 284;
         this._listBg.height = 474;
         this.addChild(this._listBg);
         this._listTitle = new Label(Globalization.getString("valueBook.6"),TextFormatLib.format_0xFFB932_14px_center,[FilterLib.glow_0x272727]);
         this._listTitle.y = 6;
         this._listTitle.autoSize = "center";
         this._listTitle.width = 284;
         this.addChild(this._listTitle);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 60;
         this._pageBtn.y = 470 - this._pageBtn.height;
         this.addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
         this.checkBox = new CheckBox(Globalization.getString("valueBook.7"),TextFormatLib.format_0xFFB932_12px);
         this.checkBox.x = this._pageBtn.x + this._pageBtn.width + 16;
         this.checkBox.y = this._pageBtn.y + 3;
         this.checkBox.isCheck = true;
         this.addChild(this.checkBox);
         this.checkBox.addEventListener(ButtonEvent.Button_Update,this.onChangeBoxStatus);
         this.listContainer = new Sprite();
         this.listContainer.x = 24;
         this.listContainer.y = 40;
         this.addChild(this.listContainer);
         var _loc1_:int = 0;
         while(_loc1_ < BookListUI.MAX_LIST_NUM)
         {
            _loc2_ = new ListUI();
            this._listUIArr.push(_loc2_);
            _loc1_++;
         }
      }
      
      private function onChangeBoxStatus(param1:Event) : void
      {
         var _loc2_:ValuabelBookModule = ModuleManager.instance.getContent(ModuleName.module_ValuableBook) as ValuabelBookModule;
         _loc2_.visible = this.checkBox.isCheck ? true : false;
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateBookList(this._bookListInfoArr);
         this.changeSelList();
      }
      
      private function setSelListUI(param1:ListUI) : void
      {
         if(this.selListUI != null)
         {
            this.selListUI.setSelectStatus(false);
         }
         this.selListUI = param1;
         this.selListUI.setSelectStatus(true);
         this.selListId = this.selListUI.funNodeId;
         this.selListIsFinish = this.selListUI.isFinish;
         this.selListHasItem = this.selListUI.hasItem;
      }
      
      public function setBookList(param1:Array) : void
      {
         this._bookListInfoArr = param1;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = Math.ceil(_loc2_ / BookListUI.MAX_LIST_NUM);
         this.getCurNodePage(param1);
         this._pageBtn.init(this._curPage,_loc3_);
         this.updateBookList(param1);
         this.setSelListUI(this._listUIArr[this._lastOpenNodeIndex]);
      }
      
      private function listSelectHandler(param1:MouseEvent) : void
      {
         this.setSelListUI(param1.target as ListUI);
         this.selListFun && this.selListFun(this.selListId,this.selListIsFinish);
      }
      
      private function updateBookList(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:ListUI = null;
         this._curListIds = [];
         while(this.listContainer.numChildren > 0)
         {
            this.listContainer.removeChildAt(0);
         }
         var _loc3_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc4_:int = int(this._pageBtn.totalPage);
         var _loc5_:int = this._curPage < _loc4_ ? int(this._curPage * BookListUI.MAX_LIST_NUM) : _loc3_;
         _loc2_ = (this._curPage - 1) * BookListUI.MAX_LIST_NUM;
         while(_loc2_ < _loc5_)
         {
            if(param1 != null && param1.length != 0)
            {
               _loc6_ = param1[_loc2_];
               _loc7_ = this._listUIArr[_loc2_ % BookListUI.MAX_LIST_NUM];
               _loc7_.y = int(_loc2_ % BookListUI.MAX_LIST_NUM) * 50;
               _loc7_.funNodeId = _loc6_.id;
               _loc7_.setDescText(_loc6_.descText1,_loc6_.descText2,_loc6_.isFinish);
               _loc7_.hasItem = _loc6_.hasItem;
               _loc7_.isFinish = _loc6_.isFinish;
               _loc7_.mouseChildren = false;
               this.listContainer.addChild(_loc7_);
               _loc7_.addEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this._curListIds.push(_loc6_.id);
            }
            _loc2_++;
         }
      }
      
      public function removeListContainer() : void
      {
         var _loc1_:ListUI = null;
         if(this.listContainer)
         {
            while(this.listContainer.numChildren > 0)
            {
               _loc1_ = this.listContainer.getChildAt(0) as ListUI;
               _loc1_.removeEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this.listContainer.removeChild(_loc1_);
            }
         }
      }
      
      private function getCurNodePage(param1:Array) : void
      {
         var _loc2_:int = 0;
         if(param1.length <= 1)
         {
            _loc2_ = 1;
         }
         else
         {
            _loc2_ = BookManager.isOpenAll ? int(param1.length) : int(param1.length - 1);
         }
         this._curPage = Math.ceil(_loc2_ / BookListUI.MAX_LIST_NUM);
         this._lastOpenNodeIndex = (_loc2_ - 1) % BookListUI.MAX_LIST_NUM;
      }
      
      private function changeSelList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this._curListIds.indexOf(this.selListId) == -1)
         {
            _loc1_ = int(this._listUIArr.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._listUIArr[_loc2_].setSelectStatus(false);
               _loc2_++;
            }
         }
         else
         {
            _loc3_ = this._curListIds.indexOf(this.selListId);
            this._listUIArr[_loc3_].setSelectStatus(true);
         }
      }
      
      public function updateSelectState() : void
      {
         this.selListUI.setPrizeTagState(false);
      }
   }
}

