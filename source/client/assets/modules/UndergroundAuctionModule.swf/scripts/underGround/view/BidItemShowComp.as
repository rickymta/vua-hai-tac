package underGround.view
{
   import flash.display.Sprite;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.page.PageNavigator;
   import underGround.view.ui.BidPreShowComp;
   import util.time.TimeManager;
   
   public class BidItemShowComp extends UISprite
   {
      
      private var PAGENUM:int = 3;
      
      private var _btn_page:PageNavigator;
      
      private var _buyDataArr:Array;
      
      private var showSp:Sprite;
      
      private var indexS:int;
      
      private var comBg:UISkin;
      
      private var dayShowB:Boolean = false;
      
      private var curDayArr:Array = [];
      
      private var curMonthArr:Array = [];
      
      public function BidItemShowComp()
      {
         super();
         this.initComp();
      }
      
      private function initComp() : void
      {
         this.comBg = UIManager.getUISkin("underGroundLightbg");
         this.comBg.width = 760;
         this.comBg.height = 365;
         addChild(this.comBg);
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 327;
         this._btn_page.y = 370;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.showSp = new Sprite();
         addChild(this.showSp);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._buyDataArr,this.indexS);
      }
      
      public function setData(param1:Array) : void
      {
         this.curDayArr = UnderGroundBidXmlManager.instance.dayArr;
         this.curMonthArr = UnderGroundBidXmlManager.instance.monthArr;
         var _loc2_:Number = Number(TimeManager.getInstance().getDate());
         var _loc3_:int = this.curDayArr.indexOf(_loc2_);
         var _loc4_:int = _loc3_ + 1;
         this.indexS = _loc4_;
         if(_loc3_ == -1)
         {
            return;
         }
         this._buyDataArr = param1;
         var _loc5_:int = param1.length - _loc4_;
         this._btn_page.init(1,Math.ceil(_loc5_ / this.PAGENUM));
         this.freshData(param1,_loc4_);
      }
      
      private function freshData(param1:Array, param2:int) : void
      {
         var _loc6_:int = 0;
         var _loc8_:BidPreShowComp = null;
         var _loc9_:Array = null;
         while(this.showSp.numChildren > 0)
         {
            this.showSp.removeChildAt(0);
            this.dayShowB = false;
         }
         var _loc3_:int = int(this._btn_page.currentPage);
         var _loc4_:int = (_loc3_ - 1) * this.PAGENUM;
         var _loc5_:int = _loc3_ * this.PAGENUM;
         var _loc7_:int = 0;
         while(_loc4_ < _loc5_)
         {
            if(_loc4_ % 3 == 0)
            {
               _loc7_ = -6;
            }
            if(param1[_loc4_ + param2] != null)
            {
               _loc8_ = new BidPreShowComp();
               _loc9_ = param1[_loc4_ + param2].split("|");
               if(_loc7_ == -6 && !this.dayShowB && this._btn_page.currentPage == 1)
               {
                  _loc8_.setData(_loc9_,this.curDayArr[_loc4_ + param2],this.curMonthArr[_loc4_ + param2],true);
                  this.dayShowB = true;
               }
               else
               {
                  _loc8_.setData(_loc9_,this.curDayArr[_loc4_ + param2],this.curMonthArr[_loc4_ + param2]);
               }
               _loc8_.x = _loc7_;
               _loc8_.y = 13;
               this.showSp.addChild(_loc8_);
               _loc7_ += 250;
            }
            _loc4_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

