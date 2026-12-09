package game.modules.store.view
{
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.utils.Dictionary;
   import game.Environment;
   import game.data.MainData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.PageNavigatorEvent;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.items.TimeLimitItem;
   import game.items.framework.templates.Template_TimeLimit;
   import game.manager.UIManager;
   import game.modules.store.RepurchaseItem;
   import game.modules.store.component.ShopItemRender;
   import game.modules.store.configDatas.SellerInfo;
   import game.modules.store.configDatas.StoreItemInfo;
   import game.modules.store.events.StoreEvent;
   import game.modules.store.mediators.StoreMediator;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.page.PageNavigator;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.ConfirmBusinessWin;
   import mmo.ui.control.window.PopUpWindow;
   import mmo.ui.event.TabEvent;
   import mmo.utils.CountTimer;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class ShopPanelWindow extends PopUpWindow implements IDropable
   {
      
      public static const NAME:String = "ShopPanelWindow";
      
      public static const SHOP_STORE:uint = 0;
      
      public static const SHOP_RETURN:uint = 1;
      
      public var tabBar:TabPane;
      
      public var container:UISprite;
      
      public var pageNavigator:PageNavigator;
      
      public var txt_leftTime:Label;
      
      public var buy_return_mc:Sprite;
      
      private const W:uint = 3;
      
      private const H:uint = 4;
      
      private var items:Dictionary;
      
      private var _currentState:uint = 0;
      
      private var adaptedData:Array;
      
      private var currentPage:int;
      
      private var currentData:Array;
      
      private var _tab_bg:UISkin;
      
      public var selectItemID:int = 0;
      
      private var countTimer:CountTimer;
      
      public function ShopPanelWindow()
      {
         var _loc4_:uint = 0;
         var _loc5_:uint = 0;
         var _loc6_:ShopItemRender = null;
         super(519,400);
         setTitleImageData(UIManager.getUISkin("title_store").bitmapData);
         this.items = new Dictionary();
         this._tab_bg = UIManager.getUISkin("tab_bg");
         pane.addChild(this._tab_bg);
         this.tabBar = new TabPane([Globalization.getString("shop.1"),Globalization.getString("shop.2")],0,70);
         this.tabBar.x = 5;
         this.tabBar.y = 16;
         pane.addChild(this.tabBar);
         this._tab_bg.y = -9;
         this._tab_bg.x = -2;
         this._tab_bg.setSize(328,this.tabBar.height);
         var _loc1_:Label = new Label(Globalization.getString("shop.3"),TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         _loc1_.x = 366;
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("group_bg");
         _loc2_.setSize(496,322);
         _loc2_.x = 6;
         _loc2_.y = 25;
         pane.addChild(_loc2_);
         this.buy_return_mc = new Sprite();
         this.buy_return_mc.x = 20;
         this.buy_return_mc.y = 314;
         this.buy_return_mc.visible = false;
         pane.addChild(this.buy_return_mc);
         _loc2_ = UIManager.getUISkin("time");
         this.buy_return_mc.addChild(_loc2_);
         _loc1_ = new Label(Globalization.getString("shop.4"),TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         _loc1_.x = 28;
         this.buy_return_mc.addChild(_loc1_);
         this.txt_leftTime = new Label("00:00:00",TextFormatLib.format_0xFF0000_12px,[FilterLib.glow_0x272727]);
         this.txt_leftTime.x = 88;
         this.buy_return_mc.addChild(this.txt_leftTime);
         this.tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeShopTab_Handler);
         this.container = new UISprite();
         this.container.y = 35;
         this.container.x = 15;
         pane.addChild(this.container);
         this.adaptedData = [];
         var _loc3_:String = Guid.getUID();
         _loc4_ = 0;
         while(_loc4_ < this.H)
         {
            _loc5_ = 0;
            while(_loc5_ < this.W)
            {
               _loc6_ = new ShopItemRender();
               this.container.addChild(_loc6_);
               _loc6_.x = _loc5_ * (_loc6_.width + 2);
               _loc6_.y = _loc4_ * _loc6_.height;
               this.items[_loc4_ * this.W + _loc5_] = _loc6_;
               _loc5_++;
            }
            _loc4_++;
         }
         this.pageNavigator = new PageNavigator();
         pane.addChild(this.pageNavigator);
         this.pageNavigator.x = (this.width - this.pageNavigator.width) / 2;
         this.pageNavigator.y = this.container.y + this.container.height + 5;
         this.pageNavigator.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePage_Handler);
         _loc1_ = new Label(Globalization.getString("shop.12"),TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         _loc1_.x = 322;
         _loc1_.y = this.pageNavigator.y;
         pane.addChild(_loc1_);
         this.countTimer = new CountTimer();
         this.countTimer.addEventListener(CountTimer.EVENT_TIMER,this.updateCountTimer);
         this.countTimer.addEventListener(CountTimer.EVENT_TIMERCOMPLETE,this.completeCountTimer);
         AppFacade.instance.registerMediator(new StoreMediator(this));
      }
      
      private function completeCountTimer(param1:Event) : void
      {
         this.countTimer && this.countTimer.stop();
         this.txt_leftTime.text = "00:00:00";
      }
      
      private function updateCountTimer(param1:Event) : void
      {
         this.txt_leftTime.text = this.countTimer.nextTimeFormat;
      }
      
      public function get currentState() : uint
      {
         return this._currentState;
      }
      
      private function changePage_Handler(param1:PageNavigatorEvent) : void
      {
         switch(this._currentState)
         {
            case SHOP_RETURN:
               this.freshInfo(this.currentData);
               break;
            case SHOP_STORE:
               this.freshInfo(this.adaptedData);
         }
      }
      
      private function changeShopTab_Handler(param1:Event) : void
      {
         var _loc2_:uint = 0;
         this._currentState = this.tabBar.selectedIndex;
         switch(this._currentState)
         {
            case SHOP_RETURN:
               this.buy_return_mc.visible = Boolean(this.selectItemID);
               dispatchEvent(new StoreEvent(StoreEvent.REPURCHASE_INFO));
               break;
            case SHOP_STORE:
               this.buy_return_mc.visible = false;
               _loc2_ = Math.ceil(this.adaptedData.length / (this.W * this.H));
               this.pageNavigator.init(1,_loc2_);
               this.freshInfo(this.adaptedData);
         }
      }
      
      public function setInfos(param1:Array) : void
      {
         this.currentData = param1;
         if(this._currentState == SHOP_RETURN)
         {
            this.selectItemID || this.completeCountTimer(null);
         }
         var _loc2_:uint = Math.ceil(param1.length / (this.W * this.H));
         if(this.currentPage != 0 && this.currentPage <= _loc2_)
         {
            this.pageNavigator.init(this.currentPage,_loc2_);
         }
         else
         {
            this.pageNavigator.init(1,_loc2_);
         }
         this.freshInfo(param1);
      }
      
      private function freshInfo(param1:Array) : void
      {
         this.currentPage = this.pageNavigator.currentPage;
         var _loc2_:uint = this.pageNavigator.currentPage;
         var _loc3_:Boolean = false;
         var _loc4_:uint = (_loc2_ - 1) * this.W * this.H;
         while(_loc4_ < _loc2_ * this.W * this.H)
         {
            ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).visible = false;
            if(param1[_loc4_])
            {
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).visible = true;
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).selectBj.visible = false;
               if(this._currentState == SHOP_RETURN)
               {
                  ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).name = RepurchaseItem(param1[_loc4_]).item.item_id.toString();
                  if(ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).name == this.selectItemID.toString())
                  {
                     ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).selectBj.visible = true;
                     ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).dispatchEvent(new MouseEvent(MouseEvent.CLICK));
                     _loc3_ = true;
                  }
               }
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).setItems(param1[_loc4_]);
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).buttonMode = true;
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).addEventListener(SlotEvent.DOCLICK,this.showMenu_Handler);
               ShopItemRender(this.items[_loc4_ % (this.W * this.H)]).addEventListener(MouseEvent.DOUBLE_CLICK,this.buyItem_Handler);
            }
            _loc4_++;
         }
         _loc3_ || this.completeCountTimer(null);
      }
      
      private function buyItem_Handler(param1:MouseEvent) : void
      {
         var _loc3_:IBaseSlotItem = null;
         param1.stopImmediatePropagation();
         var _loc2_:Object = ShopItemRender(param1.currentTarget).data;
         switch(this._currentState)
         {
            case SHOP_STORE:
               _loc3_ = new SlotTemplete();
               _loc3_.gid = (_loc2_ as ShopItemData).shopPlaceID;
               SlotTemplete(_loc3_).tempID = (_loc2_ as ShopItemData).id;
               dispatchEvent(new StoreEvent(StoreEvent.STORE_BUY,_loc3_,1));
               break;
            case SHOP_RETURN:
               _loc3_ = new SlotItem();
               _loc3_.gid = 0;
               _loc3_.num = RepurchaseItem(_loc2_).item.item_num;
               SlotItem(_loc3_).item = RepurchaseItem(_loc2_).item;
               dispatchEvent(new StoreEvent(StoreEvent.REPURCHASE,_loc3_));
         }
      }
      
      private function addNotice(param1:ShopItemData) : void
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Boolean = false;
         var _loc8_:ConfirmBusinessWin = null;
         var _loc2_:SlotTemplete = new SlotTemplete();
         _loc2_.gid = param1.shopPlaceID;
         _loc2_.tempID = param1.id;
         _loc2_.storeID = param1.storeID;
         if(!param1.maxStock || Boolean(param1.currentStock))
         {
            _loc3_ = ItemManager.getInstance().getItemTemplate(param1.id.toString()).maxStacking;
            _loc4_ = param1.currentStock;
            _loc5_ = MainData.getInstance().bagData.userBag.getLastGridsNum();
            if(_loc3_ == 1 && _loc5_ > _loc3_)
            {
               _loc3_ = _loc5_;
            }
            if(_loc4_ == 0)
            {
               _loc6_ = _loc3_;
            }
            else if(_loc4_ >= _loc3_)
            {
               _loc6_ = _loc3_;
            }
            else
            {
               _loc6_ = _loc4_;
            }
            _loc7_ = Boolean(_loc3_ != 1);
            _loc8_ = new ConfirmBusinessWin(_loc2_,_loc7_ ? Globalization.getString("shop.5") : Globalization.getString("shop.6"),true,_loc7_,this.confirmBuy,this.cancelBuy);
            _loc8_.setMaxStack(param1.maxStock,_loc6_);
            PopUpCenter.addPopUp(Guid.getUID(),_loc8_,true,true);
         }
         else
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.42"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
         }
      }
      
      private function showMenu_Handler(param1:MouseEvent) : void
      {
         var _loc2_:Object = null;
         var _loc3_:DisplayObject = null;
         var _loc4_:int = 0;
         var _loc5_:game.items.framework.items.Item = null;
         var _loc6_:Number = NaN;
         _loc2_ = ShopItemRender(param1.currentTarget).data;
         switch(this._currentState)
         {
            case SHOP_STORE:
               this.addNotice(ShopItemData(_loc2_));
               break;
            case SHOP_RETURN:
               _loc3_ = this.container.getChildByName(this.selectItemID.toString());
               this.selectItemID && _loc3_ && (ShopItemRender(_loc3_).selectBj.visible = false);
               this.selectItemID = RepurchaseItem(_loc2_).item.item_id;
               param1.currentTarget.selectBj.visible = true;
               _loc4_ = int(RepurchaseItem(_loc2_).sellTime + Environment.STORE_BUY_TIME - TimeManager.getInstance().getTime() / 1000);
               _loc5_ = RepurchaseItem(_loc2_).item;
               if(_loc5_.template is Template_TimeLimit)
               {
                  _loc6_ = (TimeLimitItem(_loc5_).deadlineTime - TimeManager.getInstance().getTime()) / 1000;
                  _loc4_ = _loc4_ - _loc6_ > 0 ? int(_loc6_) : _loc4_;
               }
               this.countTimer.start(_loc4_);
               this.buy_return_mc.visible = true;
         }
      }
      
      private function addShopReturnNotice(param1:SlotItem) : void
      {
         var confirmBuyReturn:Function = null;
         var st:SlotItem = param1;
         confirmBuyReturn = function():void
         {
            dispatchEvent(new StoreEvent(StoreEvent.REPURCHASE,st));
         };
         var win:ConfirmBusinessWin = new ConfirmBusinessWin(st,Globalization.getString("shop.7"),false,false,confirmBuyReturn);
         PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var data:SlotItem = null;
         var win:ConfirmBusinessWin = null;
         var type:String = param1;
         var dragTarget:DragSprite = param2;
         var dropTarget:IDropable = param3;
         switch(type)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               data = SlotItem(dragTarget.data);
               if(!data.item.template.sellable)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("bag.10"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else if(data.item is Equipment && Equipment(data.item).arm_enchanse.length > 0)
               {
                  PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("shop.8"),SlotItem(dragTarget.data).item.name),function():void
                  {
                     var _loc1_:ConfirmBusinessWin = new ConfirmBusinessWin(data,Globalization.getString("shop.9"),false,true,confirmSell);
                     PopUpCenter.addPopUp(Guid.getUID(),_loc1_,true,true);
                  },null,0,true);
               }
               else
               {
                  win = new ConfirmBusinessWin(data,Globalization.getString("shop.9"),false,true,this.confirmSell);
                  PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
               }
               dragTarget.sourceSp.dragOver();
               dragTarget.dragOver();
         }
      }
      
      private function confirmSell(param1:SlotItem, param2:uint) : void
      {
         var _loc3_:String = "itemID:" + param1.item.item_id + ",num:" + param2 + ",gid:" + param1.gid;
         dispatchEvent(new DataEvent(DataEvent.DATA,false,false,_loc3_));
      }
      
      private function confirmBuy(param1:SlotTemplete, param2:uint) : void
      {
         dispatchEvent(new StoreEvent(StoreEvent.STORE_BUY,param1,param2));
      }
      
      private function cancelBuy() : void
      {
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.tabBar.selectedIndex = 0;
         this.adaptedData = this.adapteData(param1 as SellerInfo);
         this.setInfos(this.adaptedData);
         this.x = 210;
         this.y = 114;
      }
      
      override public function close() : void
      {
         this.tabBar.selectedIndex = 0;
         super.close();
         IconInfoMC.hide();
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Close));
         }
      }
      
      private function adapteData(param1:SellerInfo) : Array
      {
         var _loc4_:StoreItemInfo = null;
         var _loc5_:ShopItemData = null;
         var _loc2_:Array = [];
         var _loc3_:Vector.<StoreItemInfo> = param1.goods;
         for each(_loc4_ in _loc3_)
         {
            _loc5_ = new ShopItemData();
            _loc5_.id = _loc4_.itemTemplateID;
            _loc5_.storeID = param1.id;
            _loc5_.shopPlaceID = _loc3_.indexOf(_loc4_) + 1;
            _loc5_.type = _loc4_.currencyType;
            _loc5_.cost = _loc4_.cost;
            _loc5_.maxStock = _loc4_.maxStock;
            _loc5_.currentStock = _loc4_.maxStock - _loc4_.bought_num;
            _loc2_.push(_loc5_);
         }
         return _loc2_;
      }
   }
}

class ShopItemData
{
   
   private var _id:int;
   
   private var _storeID:int;
   
   private var _shopPlaceID:int;
   
   private var _type:int;
   
   private var _cost:int;
   
   private var _maxStack:int;
   
   private var _currentStack:int;
   
   public function ShopItemData()
   {
      super();
   }
   
   public function get storeID() : int
   {
      return this._storeID;
   }
   
   public function set storeID(param1:int) : void
   {
      this._storeID = param1;
   }
   
   public function get id() : int
   {
      return this._id;
   }
   
   public function set id(param1:int) : void
   {
      this._id = param1;
   }
   
   public function get shopPlaceID() : int
   {
      return this._shopPlaceID;
   }
   
   public function set shopPlaceID(param1:int) : void
   {
      this._shopPlaceID = param1;
   }
   
   public function get type() : int
   {
      return this._type;
   }
   
   public function set type(param1:int) : void
   {
      this._type = param1;
   }
   
   public function get cost() : int
   {
      return this._cost;
   }
   
   public function set cost(param1:int) : void
   {
      this._cost = param1;
   }
   
   public function get maxStock() : int
   {
      return this._maxStack;
   }
   
   public function set maxStock(param1:int) : void
   {
      this._maxStack = param1;
   }
   
   public function get currentStock() : int
   {
      return this._currentStack;
   }
   
   public function set currentStock(param1:int) : void
   {
      this._currentStack = param1;
   }
}
