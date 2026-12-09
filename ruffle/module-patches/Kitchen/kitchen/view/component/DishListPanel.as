package kitchen.view.component
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.events.PageNavigatorEvent;
   import kitchen.event.DishEvent;
   import kitchen.view.mc.DishItem;
   import kitchen.view.mc.DishListUI;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   
   public class DishListPanel extends UISprite
   {
      
      private var _dishListUI:DishListUI;
      
      private var _dishList:Array = [];
      
      private var _userCookLevel:int = 0;
      
      private var _normalCookStatus:Boolean = true;
      
      private var _goldCookStatus:int = 0;
      
      private var _curPage:int = 1;
      
      public var dishItemArr:Array = [];
      
      public function DishListPanel()
      {
         var _loc2_:DishItem = null;
         super();
         this._dishListUI = new DishListUI();
         this.addChild(this._dishListUI);
         var _loc1_:int = 0;
         while(_loc1_ < DishListUI.MAX_PAGE_NUM)
         {
            _loc2_ = new DishItem();
            this.dishItemArr.push(_loc2_);
            _loc1_++;
         }
         this._dishListUI.pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshDishListData(this._dishList,this._userCookLevel,this._normalCookStatus,this._goldCookStatus);
      }
      
      public function setDishList(param1:Array, param2:int, param3:Boolean, param4:int, param5:Boolean) : void
      {
         this._dishList = param1;
         this._userCookLevel = param2;
         this._normalCookStatus = param3;
         this._goldCookStatus = param4;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc7_ < param1.length)
         {
            if(param1[_loc7_] != null && int(param1[_loc7_].level) <= param2)
            {
               _loc6_ = _loc7_ + 1;
            }
            _loc7_++;
         }
         this._curPage = Math.max(1,Math.ceil(_loc6_ / 9));
         this._dishListUI.pageBtn.init(this._curPage,Math.ceil(param1.length / 9));
         this.freshDishListData(param1,param2,param3,param4);
      }
      
      private function freshDishListData(param1:Array, param2:int, param3:Boolean, param4:int) : void
      {
         var _loc9_:DishItem = null;
         this.removeSpriteChild();
         this._curPage = this._dishListUI.pageBtn.currentPage;
         var _loc5_:int = int(this._dishListUI.pageBtn.totalPage);
         var _loc6_:int = int(param1.length);
         var _loc7_:int = (this._curPage - 1) * 9;
         var _loc8_:int = 0;
         if(this._curPage < _loc5_)
         {
            _loc8_ = this._curPage * 9;
         }
         else
         {
            _loc8_ = _loc6_;
         }
         while(_loc7_ < _loc8_)
         {
            if(param1[_loc7_] != null)
            {
               _loc9_ = this.dishItemArr[_loc7_ % DishListUI.MAX_PAGE_NUM];
               _loc9_.setDishInfo(param1[_loc7_],param2);
               _loc9_.x = int(_loc7_ % 3) * 227;
               _loc9_.y = int(_loc7_ % DishListUI.MAX_PAGE_NUM / 3) * 117;
               this._dishListUI.dishSprite.addChild(_loc9_);
               _loc9_.cookBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
               if(param1[_loc7_].dishStockNum > 0)
               {
                  this.setBtnStatus(_loc9_.sellBtn,true);
                  _loc9_.sellBtn.addEventListener(MouseEvent.CLICK,this.onClickBtnHandler);
                  _loc9_.sellBtn.filters = [];
               }
               else
               {
                  this.setBtnStatus(_loc9_.sellBtn,false);
                  _loc9_.sellBtn.filters = [FilterLib.enbaleFilter];
               }
            }
            _loc7_++;
         }
      }
      
      private function setBtnStatus(param1:Button, param2:Boolean) : void
      {
         if(param2)
         {
            BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
         }
         else
         {
            BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.CLICK);
         }
      }
      
      private function onClickBtnHandler(param1:MouseEvent) : void
      {
         var _loc2_:DishItem = param1.target.parent as DishItem;
         var _loc3_:int = _loc2_.id;
         var _loc4_:Point = _loc2_.localToGlobal(new Point(0,0));
         switch(param1.target)
         {
            case _loc2_.cookBtn:
               this.dispatchEvent(new DishEvent(DishEvent.COOK,_loc3_,_loc4_));
               break;
            case _loc2_.sellBtn:
               this.dispatchEvent(new DishEvent(DishEvent.SELL_DISH,_loc3_,_loc4_));
         }
      }
      
      private function removeSpriteChild() : void
      {
         var _loc1_:int = 0;
         while(_loc1_ < DishListUI.MAX_PAGE_NUM)
         {
            this.dishItemArr[_loc1_].dishRemove();
            _loc1_++;
         }
      }
   }
}

