package prize.view.ui.copyList
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mx.utils.StringUtil;
   import prize.event.PrizeEvent;
   import prize.view.ui.listUnit.CopyListUI;
   import util.Globalization;
   
   public class CopyListMc extends UISprite
   {
      
      public static const MAX_LIST_NUM:int = 13;
      
      private var _copyListBg:UISkin;
      
      private var _copyListTitle:Label;
      
      private var _copyListContainer:Sprite;
      
      private var _pageBtn:PageNavigator;
      
      private var _copyListUIArr:Array = [];
      
      private var _curListIds:Array = [];
      
      private var _curPage:int = 1;
      
      private var _enterCopyIndex:int = 0;
      
      private var _copyListInfoArr:Array = [];
      
      public var selCopyListUI:CopyListUI;
      
      public var selCopyId:int = 0;
      
      public function CopyListMc()
      {
         super();
         this._copyListBg = UIManager.getUISkin("pane_bg");
         this._copyListBg.width = 184;
         this._copyListBg.height = 470;
         this.addChild(this._copyListBg);
         this._copyListTitle = new Label(Globalization.getString("copyPrize.8"),TextFormatLib.format_0xebce82_12px,null,true);
         this._copyListTitle.y = 2;
         this._copyListTitle.autoSize = "center";
         this._copyListTitle.width = 184;
         this.addChild(this._copyListTitle);
         this._copyListContainer = new Sprite();
         this._copyListContainer.x = 16;
         this._copyListContainer.y = 35;
         this.addChild(this._copyListContainer);
         this._pageBtn = new PageNavigator();
         this._pageBtn.x = 184 - this._pageBtn.width >> 1;
         this._pageBtn.y = 436;
         this.addChild(this._pageBtn);
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.updateListData(this._copyListInfoArr);
         this.changeSelList();
      }
      
      private function setSelListUI(param1:CopyListUI) : void
      {
         if(this.selCopyListUI != null)
         {
            this.selCopyListUI.setSelectStatus(false);
         }
         this.selCopyListUI = param1;
         this.selCopyListUI.setSelectStatus(true);
         this.selCopyId = this.selCopyListUI.copyId;
      }
      
      private function listSelectHandler(param1:MouseEvent) : void
      {
         this.setSelListUI(param1.target as CopyListUI);
         this.dispatchEvent(new PrizeEvent(PrizeEvent.SELECT_COPY,this.selCopyId));
      }
      
      public function setCopyListNum(param1:Array) : void
      {
         var _loc4_:CopyListUI = null;
         if(this._copyListUIArr.length == CopyListMc.MAX_LIST_NUM)
         {
            return;
         }
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            if(_loc3_ >= CopyListMc.MAX_LIST_NUM)
            {
               return;
            }
            _loc4_ = this._copyListUIArr[_loc3_] == null ? new CopyListUI() : this._copyListUIArr[_loc3_];
            this._copyListUIArr[_loc3_] = _loc4_;
            _loc3_++;
         }
      }
      
      public function setCopyListInfo(param1:Array, param2:int) : void
      {
         this._copyListInfoArr = param1;
         this.setCopyListNum(param1);
         this.getCurCopyPage(param1,param2);
         this._pageBtn.init(this._curPage,Math.ceil(param1.length / CopyListMc.MAX_LIST_NUM));
         this.updateListData(param1);
         this.setSelListUI(this._copyListUIArr[this._enterCopyIndex]);
      }
      
      private function updateListData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc6_:Object = null;
         var _loc7_:CopyListUI = null;
         this._curListIds.length = 0;
         while(this._copyListContainer.numChildren > 0)
         {
            this._copyListContainer.removeChildAt(0);
         }
         var _loc3_:int = int(param1.length);
         this._curPage = this._pageBtn.currentPage;
         var _loc4_:int = int(this._pageBtn.totalPage);
         var _loc5_:int = this._curPage < _loc4_ ? int(this._curPage * CopyListMc.MAX_LIST_NUM) : _loc3_;
         _loc2_ = (this._curPage - 1) * CopyListMc.MAX_LIST_NUM;
         while(_loc2_ < _loc5_)
         {
            if(param1 != null && param1.length != 0)
            {
               _loc6_ = param1[_loc2_];
               _loc7_ = this._copyListUIArr[_loc2_ % CopyListMc.MAX_LIST_NUM];
               _loc7_.y = int(_loc2_ % CopyListMc.MAX_LIST_NUM) * 30;
               _loc7_.copyId = _loc6_.id;
               _loc7_.copyLevel.text = StringUtil.substitute("[Lv.{0}] {1}",param1[_loc2_].level,param1[_loc2_].name);
               this._copyListContainer.addChild(_loc7_);
               _loc7_.addEventListener(MouseEvent.CLICK,this.listSelectHandler);
               this._curListIds.push(_loc6_.id);
            }
            _loc2_++;
         }
      }
      
      private function getCurCopyPage(param1:Array, param2:int) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         for each(_loc3_ in param1)
         {
            if(_loc3_.id == param2)
            {
               _loc4_ = param1.indexOf(_loc3_);
               this._curPage = Math.ceil((_loc4_ + 1) / CopyListMc.MAX_LIST_NUM);
               this._enterCopyIndex = _loc4_ % CopyListMc.MAX_LIST_NUM;
               break;
            }
         }
      }
      
      private function changeSelList() : void
      {
         var _loc1_:int = 0;
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         if(this._curListIds.indexOf(this.selCopyId) == -1)
         {
            _loc1_ = int(this._copyListUIArr.length);
            _loc2_ = 0;
            while(_loc2_ < _loc1_)
            {
               this._copyListUIArr[_loc2_].setSelectStatus(false);
               _loc2_++;
            }
         }
         else
         {
            _loc3_ = this._curListIds.indexOf(this.selCopyId);
            this._copyListUIArr[_loc3_].setSelectStatus(true);
         }
      }
   }
}

