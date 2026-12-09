package spirit.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   
   public class SpiritBookGroupComp extends UISprite
   {
      
      private var _spiritCompSp:Sprite;
      
      private var _btn_page:PageNavigator;
      
      private var MAX_PAGE_NUM:int = 3;
      
      private var spiritIdArr:Array = [];
      
      public function SpiritBookGroupComp()
      {
         super();
         this._spiritCompSp = new Sprite();
         addChild(this._spiritCompSp);
         this._spiritCompSp.x = 20;
         this._spiritCompSp.y = 0;
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 335;
         this._btn_page.y = 410 - 70;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this.spiritIdArr);
      }
      
      public function setData(param1:Array) : void
      {
         this.spiritIdArr = param1;
         this._btn_page.init(1,Math.ceil(param1.length / this.MAX_PAGE_NUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc8_:SpiritLittleCompUI = null;
         while(this._spiritCompSp.numChildren > 0)
         {
            this._spiritCompSp.removeChildAt(0);
         }
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.MAX_PAGE_NUM;
         var _loc4_:int = _loc2_ * this.MAX_PAGE_NUM;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         while(_loc3_ < _loc4_)
         {
            _loc8_ = new SpiritLittleCompUI();
            _loc8_.setSpiritData(this.spiritIdArr[_loc3_]);
            _loc8_.x = _loc7_ + 20;
            _loc8_.y = 15;
            _loc8_.addEventListener(MouseEvent.CLICK,this.selectSpHandler);
            _loc8_.addEventListener(MouseEvent.MOUSE_OVER,this.overSpHandler);
            _loc8_.addEventListener(MouseEvent.MOUSE_OUT,this.outSpHandler);
            if(_loc3_ == 0)
            {
               _loc8_.onBg.visible = false;
               _loc8_.curBg.visible = false;
               _loc8_.clickBg.visible = true;
            }
            this._spiritCompSp.addChild(_loc8_);
            _loc7_ += 220;
            _loc3_++;
         }
      }
      
      private function overSpHandler(param1:MouseEvent) : void
      {
         var _loc2_:SpiritLittleCompUI = param1.currentTarget as SpiritLittleCompUI;
         _loc2_.onBg.visible = true;
         _loc2_.curBg.visible = false;
      }
      
      private function outSpHandler(param1:MouseEvent) : void
      {
         var _loc2_:SpiritLittleCompUI = param1.currentTarget as SpiritLittleCompUI;
         _loc2_.onBg.visible = false;
         _loc2_.curBg.visible = true;
      }
      
      private function selectSpHandler(param1:MouseEvent) : void
      {
         var _loc4_:SpiritLittleCompUI = null;
         if(param1.currentTarget.curSpiritId == 0)
         {
            return;
         }
         var _loc2_:int = 0;
         while(_loc2_ < this._spiritCompSp.numChildren)
         {
            _loc4_ = this._spiritCompSp.getChildAt(_loc2_) as SpiritLittleCompUI;
            _loc4_.curBg.visible = true;
            _loc4_.onBg.visible = false;
            _loc4_.clickBg.visible = false;
            _loc2_++;
         }
         var _loc3_:SpiritLittleCompUI = param1.currentTarget as SpiritLittleCompUI;
         _loc3_.clickBg.visible = true;
         _loc3_.onBg.visible = false;
         _loc3_.curBg.visible = false;
         AppFacade.instance.sendNotification(NoticeConst.TO_CHANGE_PRO_SPIRIT,param1.currentTarget.curSpiritId);
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

