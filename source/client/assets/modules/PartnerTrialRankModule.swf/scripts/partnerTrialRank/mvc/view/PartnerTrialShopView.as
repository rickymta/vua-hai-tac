package partnerTrialRank.mvc.view
{
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.window.PopUpWindow;
   import partnerTrialRank.mvc.mediator.PartnerTrialShopMediator;
   import partnerTrialRank.mvc.view.shop.ItemExchangeWin;
   import partnerTrialRank.mvc.view.shop.ShopItem;
   
   public class PartnerTrialShopView extends PopUpWindow
   {
      
      public static const WIDTH:int = 622;
      
      public static const HEIGHT:int = 496;
      
      private const ROW:int = 3;
      
      private const LINE:int = 3;
      
      public var myValue:Label;
      
      public var itemBox:UIBox;
      
      public var pageBtn:PageNavigator;
      
      private var _mcList:Vector.<ShopItem>;
      
      private var _exchangeWin:ItemExchangeWin;
      
      public function PartnerTrialShopView()
      {
         var _loc4_:ShopItem = null;
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("convertCenter").bitmapData,-26);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc1_.setSize(220,24);
         var _loc2_:UISkin = UIManager.getUISkin("honourListBg");
         _loc2_.setSize(612,404);
         _loc2_.x = 0;
         _loc1_.x = _loc2_.x + (_loc2_.width - _loc1_.width) * 0.5;
         _loc1_.y = 0;
         _loc2_.y = _loc1_.y + _loc1_.height + 2;
         pane.addChild(_loc1_);
         pane.addChild(_loc2_);
         this.myValue = new Label("当前贡献值： 70000",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.myValue.autoSize = TextFieldAutoSize.CENTER;
         this.myValue.x = _loc1_.x;
         this.myValue.y = _loc1_.y + 2;
         this.myValue.width = 220;
         pane.addChild(this.myValue);
         this.itemBox = new UIBox();
         this.itemBox.topSpace = 0;
         this.itemBox.leftSpace = 0;
         this.itemBox.lineMaxChildrenNumber = 3;
         this.itemBox.rowMaxChildrenNumber = 3;
         this.itemBox.lineSpace = 8;
         this.itemBox.rowSpace = 4;
         pane.addChild(this.itemBox);
         this._mcList = new Vector.<ShopItem>();
         var _loc3_:uint = 0;
         while(_loc3_ < this.NUM_PER_PAGE)
         {
            _loc4_ = new ShopItem();
            this.itemBox.addChild(_loc4_);
            this._mcList.push(_loc4_);
            _loc3_++;
         }
         this.itemBox.x = _loc2_.x + 12;
         this.itemBox.y = _loc2_.y + 11;
         this.pageBtn = new PageNavigator();
         this.pageBtn.init(1,1);
         this.pageBtn.x = _loc2_.x + (_loc2_.width - this.pageBtn.width) * 0.5;
         this.pageBtn.y = _loc2_.y + _loc2_.height;
         pane.addChild(this.pageBtn);
         this._exchangeWin = new ItemExchangeWin();
         AppFacade.instance.registerMediator(new PartnerTrialShopMediator(this));
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PartnerTrialShopMediator.NAME);
      }
      
      public function get NUM_PER_PAGE() : int
      {
         return this.ROW * this.LINE;
      }
      
      public function get mcList() : Vector.<ShopItem>
      {
         return this._mcList;
      }
      
      public function get exchangeWin() : ItemExchangeWin
      {
         return this._exchangeWin;
      }
   }
}

