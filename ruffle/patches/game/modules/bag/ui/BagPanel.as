package game.modules.bag.ui
{
   import flash.display.DisplayObjectContainer;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.getTimer;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.bag.mediator.BagMediator;
   import game.modules.rapidWay.CheckRapidWayOpen;
   import game.mvc.AppFacade;
   import game.mvc.module.ModuleName;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.infoMC.MoneyInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class BagPanel extends PopUpWindow implements IDropable
   {
      
      public static const NAME:String = "BagPanel";
      
      public var _container:UISprite;
      
      public var tabBar:TabPane;
      
      public var bellyTxt:MoneyInfo;
      
      public var goldTxt:MoneyInfo;
      
      public var sortBtn:Button;
      
      public var allgetItem:Button;
      
      public var pageBar:UISprite;
      
      public var pageNumBar:UISprite;
      
      public var capacityTxt:Label;
      
      public var txt_notice:Label;
      
      private var capacityLabel:Label;
      
      private var bottomSp:UISprite;
      
      private var _currentState:int = -1;
      
      private var _currentPage:int = 1;
      
      private var _bagList:Array;
      
      private var _bagListNow:Array;
      
      public var isOpenBag:Boolean = false;
      
      public var isNextPage:Boolean = false;
      
      // VHT: 20 trang (600 ô). 5 nút trang dùng chung cho 4 nhóm (1-5, 6-10, 11-15, 16-20); curPage/nextPage chuyển nhóm.
      public static const PAGE_BUTTONS:int = 5;
      
      public var pageGroup:int = 0;
      
      private var _lastArrowFlip:int = 0;
      
      public var curPage:Button;
      
      public var nextPage:Button;
      
      private var _slots:Vector.<Slot>;
      
      private var _tab_bg:UISkin;
      
      public var depotBtn:Button;
      
      private var giftSplitBtn:Button;
      
      private var shopBtn:Button;
      
      public function BagPanel()
      {
         super(330,430);
         isLive = true;
         allowDrag = true;
         setTitleImageData(UIManager.getUISkin("title_bag").bitmapData);
         titleLabel.x = (this.width - titleLabel.width) / 2;
         pane.x = 3;
         pane.y = 26;
         this._bagList = [];
         this._bagListNow = [];
         this._slots = new Vector.<Slot>();
         this._tab_bg = UIManager.getUISkin("tab_bg");
         pane.addChild(this._tab_bg);
         this.tabBar = new TabPane([Globalization.wupinbeibao,Globalization.linshibeibao,Globalization.renwubeibao],0,68,20);
         this.tabBar.Gap = 0;
         this.tabBar.x = 9;
         this.tabBar.y = 30;
         pane.addChild(this.tabBar);
         this._tab_bg.setSize(this.width - 8,this.tabBar.height);
         this._tab_bg.x = 0;
         this._tab_bg.y = 5;
         this.pageBar = new UISprite();
         pane.addChild(this.pageBar);
         this.pageNumBar = new UISprite();
         this.tabBar.addToTab(this.pageNumBar,0);
         var _loc1_:String = Guid.getUID();
         var _loc4_:int = 0;
         while(_loc4_ < PAGE_BUTTONS)
         {
            this.addPageButton(this.pageBar,StringUtil.substitute(Globalization.yeshu,String(_loc4_ + 1)),_loc1_);
            _loc4_++;
         }
         this.curPage = new Button("",null,23,UIManager.getMultiUISkin("button_left"));
         this.curPage.x = 0;
         this.curPage.y = 39;
         this.curPage.visible = false;
         this.curPage.enabled = false;
         pane.addChild(this.curPage);
         this.nextPage = new Button("",null,23,UIManager.getMultiUISkin("button_right"));
         this.nextPage.x = 294;
         this.nextPage.y = 39;
         this.nextPage.visible = false;
         this.nextPage.enabled = false;
         pane.addChild(this.nextPage);
         this.pageBar.y = 39;
         this._container = new UISprite();
         pane.addChild(this._container);
         this._container.x = 6;
         this._container.y = 66;
         this.initSlots(this._container,this._slots);
         this.bottomSp = new UISprite();
         this.bottomSp.x = 6;
         this.bottomSp.y = 328;
         pane.addChild(this.bottomSp);
         var _loc2_:UISkin = UIManager.getUISkin("line");
         _loc2_.x = 26;
         this.bottomSp.addChild(_loc2_);
         this.capacityTxt = new Label("",TextFormatLib.format_0xFFED89_11px,[FilterLib.glow_0x272727]);
         this.capacityTxt.y = 2;
         this.bottomSp.addChild(this.capacityTxt);
         this.goldTxt = new MoneyInfo(Globalization.jinbi,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"",TextFormatLib.format_0xFFFFFF_11px);
         this.goldTxt.x = 195;
         this.goldTxt.y = 6;
         this.bottomSp.addChild(this.goldTxt);
         this.bellyTxt = new MoneyInfo(Globalization.beili,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"",TextFormatLib.format_0xFFFFFF_11px);
         this.bellyTxt.x = 75;
         this.bellyTxt.y = 6;
         this.bottomSp.addChild(this.bellyTxt);
         var _loc3_:UISkin = UIManager.getUISkin("line");
         _loc3_.x = 26;
         _loc3_.y = 30;
         this.bottomSp.addChild(_loc3_);
         this.txt_notice = new Label(Globalization.getString("bag.45"),TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_notice.y = 36;
         this.bottomSp.addChild(this.txt_notice);
         this.shopBtn = new Button(Globalization.getString("bag.71"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("btn_topMenu"));
         this.shopBtn.setTextOffset(0,-1);
         this.shopBtn.x = 13;
         this.shopBtn.y = 42;
         this.bottomSp.addChild(this.shopBtn);
         this.depotBtn = new Button(Globalization.getString("bag.72"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("btn_topMenu"));
         this.depotBtn.setTextOffset(0,-1);
         this.depotBtn.x = 80;
         this.depotBtn.y = 42;
         this.bottomSp.addChild(this.depotBtn);
         this.giftSplitBtn = new Button(Globalization.getString("bag.73"),TextFormatLib.format_0xFFB932_12px,48,UIManager.getMultiUISkin("btn_topMenu"));
         this.giftSplitBtn.setTextOffset(0,-1);
         this.giftSplitBtn.x = 148;
         this.giftSplitBtn.y = 42;
         this.bottomSp.addChild(this.giftSplitBtn);
         this.sortBtn = new Button(Globalization.zhengli,TextFormatLib.format_0xFFB932_12px,70);
         this.sortBtn.setSize(70,26);
         this.sortBtn.x = 219;
         this.sortBtn.y = 36;
         this.bottomSp.addChild(this.sortBtn);
         this.allgetItem = new Button(Globalization.getString("bag.75"),TextFormatLib.format_0xFFB932_12px,75);
         this.allgetItem.setTextOffset(1,0);
         this.allgetItem.setSize(75,26);
         this.allgetItem.x = 240;
         this.allgetItem.y = 30;
         this.allgetItem.visible = false;
         this.bottomSp.addChild(this.allgetItem);
         this.currentState = BagStateLib.ITEM_BAG;
         this.setButtonState(false);
         this.initMediator();
         this.giftSplitBtn.addEventListener(MouseEvent.CLICK,this.openGiftSplithandler);
         this.shopBtn.addEventListener(MouseEvent.CLICK,this.openShopHandler);
         this.depotBtn.addEventListener(MouseEvent.CLICK,this.openDepotHandler);
      }
      
      private function openDepotHandler(param1:MouseEvent) : void
      {
         CheckRapidWayOpen.openModule(ModuleName.module_Depot);
      }
      
      private function openShopHandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            CheckRapidWayOpen.openModule(ModuleName.Store_ShopPanelWindow);
         }
      }
      
      private function openGiftSplithandler(param1:MouseEvent) : void
      {
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            CheckRapidWayOpen.openModule(ModuleName.module_SplitEquip);
         }
      }
      
      public function setButtonState(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._bagList.length)
         {
            MouseTabButton(this._bagList[_loc2_]).enabled = param1;
            _loc2_++;
         }
         this.sortBtn.enabled = param1;
         this.tabBar.mouseChildren = param1;
      }
      
      public function setNextButtonState(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         while(_loc2_ < this._bagListNow.length)
         {
            MouseTabButton(this._bagListNow[_loc2_]).enabled = param1;
            _loc2_++;
         }
         this.sortBtn.enabled = param1;
         this.tabBar.mouseChildren = param1;
      }
      
      private function initMediator() : void
      {
         AppFacade.instance.registerMediator(new BagMediator(this));
      }
      
      public function get slots() : Vector.<Slot>
      {
         return this._slots;
      }
      
      private function initSlots(param1:UISprite, param2:Vector.<Slot>) : void
      {
         var _loc5_:uint = 0;
         var _loc6_:Slot = null;
         var _loc3_:UISkin = UIManager.getUISkin("group_bg");
         param1.addChild(_loc3_);
         var _loc4_:uint = 0;
         while(_loc4_ < BagStateLib.H)
         {
            _loc5_ = 0;
            while(_loc5_ < BagStateLib.W)
            {
               _loc6_ = new Slot();
               param1.addChild(_loc6_);
               _loc6_.width = BagStateLib.SlotW;
               _loc6_.height = BagStateLib.SlotH;
               _loc6_.x = _loc5_ * (BagStateLib.SlotW + 2) + 7;
               _loc6_.y = _loc4_ * (BagStateLib.SlotH + 2) + 6;
               param2[_loc4_ * BagStateLib.W + _loc5_] = _loc6_;
               _loc5_++;
            }
            _loc4_++;
         }
         _loc3_.setSize(BagStateLib.W * (BagStateLib.SlotW + 2) + 12,BagStateLib.H * (BagStateLib.SlotH + 2) + 10);
      }
      
      public function get bagList() : Array
      {
         return this._bagList;
      }
      
      public function get bagListNow() : Array
      {
         return this._bagListNow;
      }
      
      private function addNextPageButton(param1:DisplayObjectContainer, param2:String, param3:String) : void
      {
         var _loc4_:MouseTabButton = new MouseTabButton(param2,false,true,null,param3);
         _loc4_.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         _loc4_.setSize(54,23);
         param1.addChild(_loc4_);
         _loc4_.x = 11 + 55 * this._bagListNow.length;
         this._bagListNow.push(_loc4_);
      }
      
      private function addPageButton(param1:DisplayObjectContainer, param2:String, param3:String) : void
      {
         var _loc4_:MouseTabButton = new MouseTabButton(param2,false,true,null,param3);
         _loc4_.setStateFormat(TextFormatLib.format_0xFFB932_12px,TextFormatLib.format_0xFFED89_12px);
         _loc4_.setSize(52,23);
         param1.addChild(_loc4_);
         _loc4_.x = 26 + 53 * this._bagList.length;
         this._bagList.push(_loc4_);
      }
      
      // VHT: đổi nhãn 5 nút theo nhóm trang (nhóm 2: Trang 11..15).
      public function setPageGroup(param1:int) : void
      {
         this.pageGroup = param1;
         var _loc2_:int = 0;
         while(_loc2_ < this._bagList.length)
         {
            MouseTabButton(this._bagList[_loc2_]).text = StringUtil.substitute(Globalization.yeshu,String(param1 * PAGE_BUTTONS + _loc2_ + 1));
            _loc2_++;
         }
      }
      
      // VHT: đang kéo đồ mà rê chuột vào mũi tên thì chuyển nhóm trang (như rê vào nút trang), tối đa 1 lần / 0,6 s.
      private function flipArrowOnDrag() : void
      {
         if(stage == null || getTimer() - this._lastArrowFlip < 600)
         {
            return;
         }
         var _loc1_:Button = null;
         if(this.curPage.visible && this.curPage.enabled && this.curPage.hitTestPoint(stage.mouseX,stage.mouseY))
         {
            _loc1_ = this.curPage;
         }
         else if(this.nextPage.visible && this.nextPage.enabled && this.nextPage.hitTestPoint(stage.mouseX,stage.mouseY))
         {
            _loc1_ = this.nextPage;
         }
         if(_loc1_ != null)
         {
            this._lastArrowFlip = getTimer();
            _loc1_.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      private function receiveItem_Handler(param1:DataEvent) : void
      {
         this.tabBar.dispatchEvent(param1);
      }
      
      protected function onClickTab(param1:MouseEvent) : void
      {
         this.tabBar.dispatchEvent(new DataEvent(TabEvent.Tab_IndexChange,false,false,param1.currentTarget.name));
      }
      
      public function get currentPage() : int
      {
         return this._currentPage;
      }
      
      public function set currentPage(param1:int) : void
      {
         this._currentPage = param1;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
               this.flipArrowOnDrag();
               break;
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function get currentState() : int
      {
         return this._currentState;
      }
      
      public function set currentState(param1:int) : void
      {
         if(this._currentState == param1)
         {
            return;
         }
         this._currentState = param1;
         this.shopBtn.visible = CheckRapidWayOpen.checkModuleRapidWay(ModuleName.Store_ShopPanelWindow) && param1 == 0;
         this.giftSplitBtn.visible = CheckRapidWayOpen.checkModuleRapidWay(ModuleName.module_SplitEquip) && param1 == 0;
         this.depotBtn.visible = CheckRapidWayOpen.checkModuleRapidWay(ModuleName.module_Depot) && param1 == 0;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         dispatchEvent(new Event("Show"));
      }
      
      override public function close() : void
      {
         super.close();
         dispatchEvent(new Event("Close"));
         IconInfoMC.hide();
      }
      
      override public function get posHeight() : Number
      {
         return 430;
      }
   }
}

