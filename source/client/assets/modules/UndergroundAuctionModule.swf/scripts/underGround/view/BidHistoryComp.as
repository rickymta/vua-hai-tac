package underGround.view
{
   import flash.display.Sprite;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import underGround.view.ui.BidSucHistoryComp;
   import util.Globalization;
   
   public class BidHistoryComp extends UISprite
   {
      
      private var _btn_page:PageNavigator;
      
      private var _buyDataArr:Array;
      
      private var PAGENUM:uint = 8;
      
      private var manlyHeroObj:Object;
      
      private var itemLeftSp:Sprite;
      
      private var itemRightSp:Sprite;
      
      private var comBg:UISkin;
      
      private var auctionItemLb:Label;
      
      private var auctionPriceLb:Label;
      
      private var auctionUserLb:Label;
      
      public function BidHistoryComp()
      {
         super();
         this.comBg = UIManager.getUISkin("underGroundLightbg");
         this.comBg.width = 745;
         this.comBg.height = 310;
         addChild(this.comBg);
         this.auctionItemLb = new Label(Globalization.getString("underGroundShop.15"),TextFormatLib.format_0xffed89_12px);
         this.auctionItemLb.x = 42;
         this.auctionItemLb.y = 8;
         addChild(this.auctionItemLb);
         this.auctionPriceLb = new Label(Globalization.getString("underGroundShop.22"),TextFormatLib.format_0xffed89_12px);
         this.auctionPriceLb.x = this.auctionItemLb.x + 120 + 49;
         this.auctionPriceLb.y = this.auctionItemLb.y;
         addChild(this.auctionPriceLb);
         this.auctionUserLb = new Label(Globalization.getString("underGroundShop.23"),TextFormatLib.format_0xffed89_12px);
         this.auctionUserLb.x = this.auctionPriceLb.x + 120 - 49;
         this.auctionUserLb.y = this.auctionItemLb.y;
         addChild(this.auctionUserLb);
         this.auctionItemLb = new Label(Globalization.getString("underGroundShop.15"),TextFormatLib.format_0xffed89_12px);
         this.auctionItemLb.x = 50 + 353;
         this.auctionItemLb.y = 8;
         addChild(this.auctionItemLb);
         this.auctionPriceLb = new Label(Globalization.getString("underGroundShop.22"),TextFormatLib.format_0xffed89_12px);
         this.auctionPriceLb.x = this.auctionItemLb.x + 120 + 49;
         this.auctionPriceLb.y = this.auctionItemLb.y;
         addChild(this.auctionPriceLb);
         this.auctionUserLb = new Label(Globalization.getString("underGroundShop.23"),TextFormatLib.format_0xffed89_12px);
         this.auctionUserLb.x = this.auctionPriceLb.x + 120 - 49;
         this.auctionUserLb.y = this.auctionItemLb.y;
         addChild(this.auctionUserLb);
         this.itemLeftSp = new Sprite();
         this.itemLeftSp.x = 30 - 8;
         this.itemLeftSp.y = 31;
         addChild(this.itemLeftSp);
         this.itemRightSp = new Sprite();
         this.itemRightSp.y = this.itemLeftSp.y;
         this.itemRightSp.x = 30 + 353;
         addChild(this.itemRightSp);
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 320;
         this._btn_page.y = 410 - 130;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._buyDataArr);
      }
      
      public function setData(param1:Array) : void
      {
         this._buyDataArr = param1;
         this._btn_page.init(1,Math.ceil(param1.length / this.PAGENUM));
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc9_:BidSucHistoryComp = null;
         var _loc10_:Object = null;
         while(this.itemLeftSp.numChildren > 0)
         {
            this.itemLeftSp.removeChildAt(0);
         }
         while(this.itemRightSp.numChildren > 0)
         {
            this.itemRightSp.removeChildAt(0);
         }
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Boolean = false;
         while(_loc3_ < _loc4_)
         {
            if(param1[_loc3_] != null)
            {
               _loc9_ = new BidSucHistoryComp();
               _loc10_ = param1[_loc3_];
               _loc9_.refreshItemShowData(_loc10_);
               if(_loc3_ % 4 == 0)
               {
                  _loc6_ = 0;
                  if(this.itemLeftSp.numChildren > 0)
                  {
                     _loc8_ = true;
                  }
               }
               _loc9_.y = _loc6_;
               if(_loc8_)
               {
                  this.itemRightSp.addChild(_loc9_);
               }
               else
               {
                  this.itemLeftSp.addChild(_loc9_);
               }
               _loc6_ += 63;
            }
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

