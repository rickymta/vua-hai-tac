package util
{
   import flash.events.MouseEvent;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   
   public class PageControlerTemplete
   {
      
      private var _left:Button;
      
      private var _right:Button;
      
      private var _pageInfoLabel:Label;
      
      private var _all:Array;
      
      private var _eachPageNum:uint;
      
      private var currentPageIndex:int;
      
      private var totalPage:uint;
      
      private var callBack:Function;
      
      public function PageControlerTemplete()
      {
         super();
      }
      
      public function ini(param1:Button, param2:Button, param3:Label, param4:Array, param5:uint, param6:Function) : void
      {
         param1.enabled = true;
         param2.enabled = true;
         this._left = param1;
         this._right = param2;
         this._pageInfoLabel = param3;
         this._all = param4;
         this._eachPageNum = param5;
         this.totalPage = Math.ceil(this._all.length / this._eachPageNum);
         this.currentPageIndex = 0;
         this.callBack = param6;
         this.refreshCurrentPageButton();
         this.refreshCurrentPageItem();
         this._left.enabled = false;
         this.addListeners();
      }
      
      protected function addListeners() : void
      {
         this._left.addEventListener(MouseEvent.CLICK,this.onLeftBtnClick);
         this._right.addEventListener(MouseEvent.CLICK,this.onRightBtnClick);
      }
      
      protected function removeListeners() : void
      {
         this._left.removeEventListener(MouseEvent.CLICK,this.onLeftBtnClick);
         this._right.removeEventListener(MouseEvent.CLICK,this.onRightBtnClick);
      }
      
      public function dispose() : void
      {
         this._left = null;
         this._right = null;
         this._pageInfoLabel = null;
         this._all = null;
         this._eachPageNum = 5;
         this.totalPage = Math.ceil(this._all.length / this._eachPageNum);
         this.currentPageIndex = 0;
         this.callBack = this.callBack;
         this.removeListeners();
      }
      
      private function onLeftBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.currentPageIndex;
         --this.currentPageIndex;
         this.refreshCurrentPageButton();
         if(_loc2_ != this.currentPageIndex)
         {
            this.refreshCurrentPageItem();
         }
      }
      
      private function onRightBtnClick(param1:MouseEvent) : void
      {
         var _loc2_:int = this.currentPageIndex;
         ++this.currentPageIndex;
         this.refreshCurrentPageButton();
         if(_loc2_ != this.currentPageIndex)
         {
            this.refreshCurrentPageItem();
         }
      }
      
      private function refreshCurrentPageButton() : void
      {
         if(this.currentPageIndex <= 0)
         {
            this.currentPageIndex = 0;
         }
         if(this.currentPageIndex >= this.totalPage)
         {
            this.currentPageIndex = this.totalPage - 1;
         }
         if(this.currentPageIndex == 0)
         {
            if(this._left.enabled)
            {
               this._left.enabled = false;
            }
         }
         else if(!this._left.enabled)
         {
            this._left.enabled = true;
         }
         if(this.currentPageIndex >= this.totalPage - 1)
         {
            this.currentPageIndex = this.totalPage - 1;
            this._right.enabled = false;
         }
         else if(this.currentPageIndex >= 0 && this.totalPage > 1 && !this._right.enabled)
         {
            this._right.enabled = true;
         }
      }
      
      public function refreshCurrentPageItem() : void
      {
         var _loc1_:uint = this.currentPageIndex * this._eachPageNum;
         var _loc2_:Array = this._all.slice(_loc1_,_loc1_ + this._eachPageNum);
         if(this.callBack != null)
         {
            this.callBack(_loc2_);
         }
      }
   }
}

