package underGround.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.events.PageNavigatorEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.xmlParsers.underGround.UnderGroundBidXmlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.utils.CountTimer;
   import underGround.view.ui.CurrentLineCp;
   import util.Globalization;
   
   public class CurrentBiddingComp extends UISprite
   {
      
      public var _btn_page:PageNavigator;
      
      private var _buyDataArr:Array;
      
      private var PAGENUM:uint = 4;
      
      private var manlyHeroObj:Object;
      
      private var itemSp:Sprite;
      
      private var combg:UISkin;
      
      private var itemAuctionLb:Label;
      
      private var startPriceLb:Label;
      
      private var highPriceLb:Label;
      
      private var highPriceNameLb:Label;
      
      private var myPriceLb:Label;
      
      private var myAddPriceLb:Label;
      
      private var refreshBtn:Button;
      
      private var timeLb:Label;
      
      private var tcounter:CountTimer;
      
      private var reTimeSe:int;
      
      private var endB:Boolean;
      
      public function CurrentBiddingComp()
      {
         super();
         this.combg = UIManager.getUISkin("underGroundLightbg");
         this.combg.width = 750;
         this.combg.height = 310;
         addChild(this.combg);
         this.itemAuctionLb = new Label(Globalization.getString("underGroundShop.15"),TextFormatLib.format_0xffed89_12px);
         addChild(this.itemAuctionLb);
         this.startPriceLb = new Label(Globalization.getString("underGroundShop.16"),TextFormatLib.format_0xffed89_12px);
         addChild(this.startPriceLb);
         this.highPriceLb = new Label(Globalization.getString("underGroundShop.17"),TextFormatLib.format_0xffed89_12px);
         addChild(this.highPriceLb);
         this.highPriceNameLb = new Label(Globalization.getString("underGroundShop.18"),TextFormatLib.format_0xffed89_12px);
         addChild(this.highPriceNameLb);
         this.myPriceLb = new Label(Globalization.getString("underGroundShop.19"),TextFormatLib.format_0xffed89_12px);
         addChild(this.myPriceLb);
         this.myAddPriceLb = new Label(Globalization.getString("underGroundShop.20"),TextFormatLib.format_0xffed89_12px);
         addChild(this.myAddPriceLb);
         this.itemAuctionLb.x = this.combg.x + 42;
         this.startPriceLb.x = this.itemAuctionLb.x + 160;
         this.highPriceLb.x = this.startPriceLb.x + 95;
         this.highPriceNameLb.x = this.highPriceLb.x + 101;
         this.myPriceLb.x = this.highPriceNameLb.x + 135;
         this.myAddPriceLb.x = this.myPriceLb.x + 115;
         this.myAddPriceLb.y = this.myPriceLb.y = this.highPriceNameLb.y = this.highPriceLb.y = this.startPriceLb.y = this.itemAuctionLb.y = this.combg.y + 9;
         this.itemSp = new Sprite();
         this.itemSp.x = 10;
         addChild(this.itemSp);
         this._btn_page = addChild(new PageNavigator()) as PageNavigator;
         this._btn_page.x = 300;
         this._btn_page.y = 410 - 130;
         this._btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
         this.refreshBtn = new Button(Globalization.getString("Gl.71"),TextFormatLib.format_0xffed89_12px,60,UIManager.getMultiUISkin("btn_topMenu"));
         this.refreshBtn.setTextOffset(0,-2);
         this.refreshBtn.y = this._btn_page.y;
         this.refreshBtn.x = this._btn_page.x + 207;
         addChild(this.refreshBtn);
         this.refreshBtn.addEventListener(MouseEvent.CLICK,this.refreshHandler);
         this.timeLb = new Label("00:00",TextFormatLib.format_0xffed89_12px);
         this.timeLb.x = this.refreshBtn.x + 80;
         this.timeLb.y = this.refreshBtn.y;
         addChild(this.timeLb);
         this.tcounter = new CountTimer();
         this.tcounter.addEventListener(CountTimer.EVENT_TIMER,this.updateCountTimer);
         this.tcounter.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeCountTimer);
         this.tcounter.stop();
         this.reTimeSe = int(UnderGroundBidXmlManager.instance.getXmlNameStr(UnderGroundBidXmlManager.instance.curIdIndex.toString(),"refresh_time"));
      }
      
      private function completeCountTimer(param1:Event) : void
      {
      }
      
      private function updateCountTimer(param1:Event) : void
      {
         this.timeLb.text = this.tcounter.nextTimeFormat;
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         var _loc2_:String = null;
         if(this.timeLb.text == "00:00")
         {
            AppFacade.instance.sendNotification(NoticeConst.CS_UNDER_GROUND_AUCTION_GETINFO,true);
            this.tcounter.showType = 1;
            this.tcounter.start(this.reTimeSe);
            return;
         }
         _loc2_ = Globalization.getString("underGroundShop.21");
         AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
            "text":_loc2_,
            "textFormat":TextFormatLib.format_0xFF0000_12px,
            "offsetX":100,
            "offsetY":-90
         });
      }
      
      public function changePageHandler(param1:PageNavigatorEvent = null) : void
      {
         this.freshData(this._buyDataArr);
      }
      
      public function setData(param1:Array) : void
      {
         this._buyDataArr = param1;
         this._btn_page.init(this._btn_page.currentPage,Math.ceil(param1.length / this.PAGENUM));
         if(this._btn_page.totalPage == 1)
         {
            this._btn_page.visible = false;
         }
         else
         {
            this._btn_page.visible = true;
         }
         this.freshData(param1);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:int = 0;
         var _loc7_:CurrentLineCp = null;
         var _loc8_:Object = null;
         while(this.itemSp.numChildren > 0)
         {
            this.itemSp.removeChildAt(0);
         }
         var _loc2_:int = int(this._btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * this.PAGENUM;
         var _loc4_:int = _loc2_ * this.PAGENUM;
         var _loc6_:int = 0;
         while(_loc3_ < _loc4_)
         {
            if(_loc3_ % 4 == 0)
            {
               _loc6_ = 0;
            }
            if(param1[_loc3_] != null)
            {
               _loc7_ = new CurrentLineCp();
               _loc8_ = new Object();
               _loc8_ = param1[_loc3_];
               _loc7_.refreshData(_loc8_);
               this.itemSp.addChild(_loc7_);
               _loc7_.y = _loc6_ + 30;
            }
            _loc6_ += 63;
            _loc3_++;
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

