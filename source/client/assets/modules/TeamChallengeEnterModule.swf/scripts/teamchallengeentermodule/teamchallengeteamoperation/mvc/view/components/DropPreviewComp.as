package teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components
{
   import flash.text.TextFieldAutoSize;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import teamchallengeentermodule.utils.GL;
   import teamchallengeentermodule.utils.Texture;
   
   public class DropPreviewComp extends PopUpWindow
   {
      
      public static const NAME:String = "teamchallengeentermodule.teamchallengeteamoperation.mvc.view.components.DropPreviewComp";
      
      private var _pageNav:PageNavigator;
      
      private var _slots:Vector.<Slot>;
      
      private var _singlePageShowMax:int = 15;
      
      private var _totalPages:int = 1;
      
      private var _goods:Array;
      
      public function DropPreviewComp(param1:Array)
      {
         super();
         this._goods = param1;
         this._totalPages = Math.ceil(this._goods.length / this._singlePageShowMax);
         isLive = false;
         setSize(330,290);
         title = GL.DROP_PREVIEW_TITLE_1;
         var _loc2_:UISkin = addChild(UIManager.getUISkin(Texture.PANE_BG)) as UISkin;
         _loc2_.x = 14;
         _loc2_.y = 40;
         _loc2_.setSize(302,228);
         var _loc3_:Label = addChild(new Label(GL.DROP_PREVIEW_TITLE_2,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc3_.x = 14;
         _loc3_.y = 42;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.width = 302;
         var _loc4_:int = 5;
         this._slots = new Vector.<Slot>(this._singlePageShowMax,true);
         var _loc5_:int = 0;
         while(_loc5_ < this._singlePageShowMax)
         {
            this._slots[_loc5_] = addChild(new Slot()) as Slot;
            this._slots[_loc5_].x = 28 + int(_loc5_ % _loc4_) * 56;
            this._slots[_loc5_].y = 72 + int(_loc5_ / _loc4_) * 54;
            _loc5_++;
         }
         this._pageNav = addChild(new PageNavigator()) as PageNavigator;
         this._pageNav.x = 110;
         this._pageNav.y = 234;
         this._pageNav.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this._pageChange);
         this._pageNav.totalPage = this._totalPages;
         this._pageNav.currentPage = 1;
         var _loc6_:Label = addChild(new Label(GL.DROP_PREVIEW_INFO,TextFormatLib.format_0xFFB932_12px)) as Label;
         _loc6_.x = 14;
         _loc6_.y = height - _loc6_.textHeight - 10;
         _loc6_.autoSize = TextFieldAutoSize.CENTER;
         _loc6_.width = 302;
         this._setCurrentPageGoods(this._currentPageGoods(this._pageNav.currentPage));
      }
      
      private function _pageChange(param1:PageNavigatorEvent) : void
      {
         this._setCurrentPageGoods(this._currentPageGoods(param1.currentPage));
      }
      
      private function _setCurrentPageGoods(param1:Array) : void
      {
         var _loc2_:SlotTemplete = null;
         var _loc3_:int = int(param1.length);
         var _loc4_:* = int(this._singlePageShowMax - 1);
         while(_loc4_ > -1)
         {
            this._slots[_loc4_].clearInfo();
            if(_loc4_ < _loc3_)
            {
               this._slots[_loc4_].visible = true;
               _loc2_ = new SlotTemplete();
               _loc2_.tempID = param1[_loc4_];
               this._slots[_loc4_].setItem(_loc2_,false,false,false,false);
            }
            else
            {
               this._slots[_loc4_].visible = false;
            }
            _loc4_--;
         }
      }
      
      private function _currentPageGoods(param1:int) : Array
      {
         var _loc2_:int = param1 * this._singlePageShowMax;
         var _loc3_:int = _loc2_ - this._singlePageShowMax;
         var _loc4_:int = _loc2_;
         var _loc5_:int = int(this._goods.length);
         if(_loc4_ > _loc5_)
         {
            _loc4_ = _loc5_;
         }
         return this._goods.slice(_loc3_,_loc4_);
      }
   }
}

