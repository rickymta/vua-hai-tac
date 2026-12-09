package game.modules.rideDecoration.view.ui
{
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.rideDecoration.manager.DecorationManager;
   import game.modules.rideDecoration.view.component.DecorationIllusUI;
   import game.modules.rideDecoration.view.component.DragDecorationIcon;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigatorEnhance;
   import util.Globalization;
   
   public class DecorationSuitUI extends Sprite
   {
      
      public static const CHANGEPANGNUM:String = "CHANGEPANGNUM";
      
      private var _suitSprite:Sprite;
      
      private var _pageBtn:PageNavigatorEnhance;
      
      private var _suitDataArr:Array = [];
      
      private var _curPage:int = 1;
      
      private var _tab:int;
      
      public function DecorationSuitUI(param1:int = 0)
      {
         super();
         this._tab = param1;
         this.initUI();
      }
      
      private function initUI() : void
      {
         var _loc5_:DecorationIllusUI = null;
         var _loc6_:XML = null;
         var _loc1_:UISkin = UIManager.getUISkin("group_bg");
         _loc1_.setSize(300,376);
         this.addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("decotation.3"),TextFormatLib.format_0xebce82_14px);
         _loc2_.x = 114;
         _loc2_.y = 4;
         this.addChild(_loc2_);
         this._suitSprite = new Sprite();
         this._suitSprite.x = 10;
         this._suitSprite.y = 30;
         this.addChild(this._suitSprite);
         this._pageBtn = new PageNavigatorEnhance();
         this._pageBtn.x = 106;
         this._pageBtn.y = 345;
         this.addChild(this._pageBtn);
         var _loc3_:int = 0;
         var _loc4_:XML = XmlManager.getXml("HorseDecorationSuit");
         for each(_loc6_ in _loc4_.children())
         {
            if(this._tab == 2)
            {
               _loc5_ = new DecorationIllusUI(int(_loc6_.@id),true);
               _loc5_.addEventListener(DecorationIllusUI.DECORATIONILLUSUI,this.illusUIHandler);
               this._suitDataArr.push(_loc5_);
            }
            else
            {
               _loc5_ = new DecorationIllusUI(int(_loc6_.@id),false);
               this._suitDataArr.push(_loc5_);
            }
         }
         this._suitDataArr.sortOn("showOrderId",Array.NUMERIC);
         for each(_loc5_ in this._suitDataArr)
         {
            _loc5_.y = _loc3_ % 2 * 156;
            _loc3_++;
         }
         this._pageBtn.init(this._curPage,Math.ceil(this._suitDataArr.length / DecorationManager.LIST_SUIT_MAX_NUM));
         this.freshItemList();
         this._pageBtn.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.onPageChange);
      }
      
      private function illusUIHandler(param1:Event) : void
      {
         var _loc3_:int = 0;
         var _loc2_:int = 0;
         while(_loc2_ < this._suitDataArr.length)
         {
            _loc3_ = 0;
            while(_loc3_ < this._suitDataArr[_loc2_].dragIconArr.length)
            {
               DragDecorationIcon(this._suitDataArr[_loc2_].dragIconArr[_loc3_]).showSelect(false);
               _loc3_++;
            }
            _loc2_++;
         }
      }
      
      public function setState() : void
      {
         var _loc2_:int = 0;
         var _loc1_:int = 0;
         while(_loc1_ < this._suitDataArr.length)
         {
            _loc2_ = 0;
            while(_loc2_ < this._suitDataArr[_loc1_].dragIconArr.length)
            {
               DragDecorationIcon(this._suitDataArr[_loc1_].dragIconArr[_loc2_]).showSelect(false);
               _loc2_++;
            }
            _loc1_++;
         }
      }
      
      public function setPage(param1:int) : void
      {
         if(param1 == 0)
         {
            param1 = 1;
         }
         this._pageBtn.currentPage = param1;
         this.freshItemList();
      }
      
      private function onPageChange(param1:PageNavigatorEvent) : void
      {
         this.freshItemList();
         dispatchEvent(new DataEvent("CHANGEPANGNUM",false,false,this._pageBtn.currentPage.toString()));
      }
      
      private function freshItemList() : void
      {
         var _loc4_:DecorationIllusUI = null;
         while(this._suitSprite.numChildren)
         {
            this._suitSprite.removeChildAt(0);
         }
         this._curPage = this._pageBtn.currentPage;
         var _loc1_:int = int(this._pageBtn.totalPage);
         var _loc2_:int = (this._curPage - 1) * DecorationManager.LIST_SUIT_MAX_NUM;
         var _loc3_:int = this._curPage >= _loc1_ ? int(this._suitDataArr.length) : int(this._curPage * DecorationManager.LIST_SUIT_MAX_NUM);
         while(_loc2_ < _loc3_)
         {
            _loc4_ = this._suitDataArr[_loc2_];
            this._suitSprite.addChild(_loc4_);
            _loc2_++;
         }
      }
   }
}

