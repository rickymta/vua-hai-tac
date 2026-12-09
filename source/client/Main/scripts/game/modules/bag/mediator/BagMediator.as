package game.modules.bag.mediator
{
   import flash.display.MovieClip;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.ByteArray;
   import flash.utils.Timer;
   import game.Environment;
   import game.clientTrace;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.drag.DragSourceTypeLib;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.items.TimeLimitItem;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_Demon;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fragment;
   import game.items.framework.templates.Template_Gift;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_Mounts;
   import game.items.framework.templates.Template_PetEgg;
   import game.items.framework.templates.Template_RandomPacks;
   import game.items.framework.templates.Template_ShipEquipment;
   import game.items.framework.templates.Template_TimeLimit;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.AssetManager;
   import game.manager.KeyboardManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.bag.commond.BagCommond;
   import game.modules.bag.commond.DestroyItemCommand;
   import game.modules.bag.commond.GridInfoCommand;
   import game.modules.bag.commond.MoveItemCommand;
   import game.modules.bag.commond.OpenGrideCommand;
   import game.modules.bag.commond.ReceiveItemCommand;
   import game.modules.bag.proxy.GrideInfoProxy;
   import game.modules.bag.proxy.MoveItemProxy;
   import game.modules.bag.proxy.OpenGrideProxy;
   import game.modules.bag.proxy.ReceiveItemProxy;
   import game.modules.bag.proxy.UseItemProxy;
   import game.modules.bag.ui.BagPanel;
   import game.modules.bag.ui.BagStateLib;
   import game.modules.bag.ui.ItemChooseWin;
   import game.modules.bag.ui.OpenSlotWin;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.rooms.RoomsLib;
   import mmo.Config;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.TxtLabel;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.ui.control.tab.TabPane;
   import mmo.ui.control.window.ConfirmBusinessWin;
   import mmo.ui.event.ListEvent;
   import mmo.ui.event.TabEvent;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.ModelUtilities;
   import util.TextStyle;
   import util.openModule;
   import util.time.TimeManager;
   
   public class BagMediator extends PirateMediator
   {
      
      public static const NAME:String = "BagMediator";
      
      private var _dragTarget:Slot;
      
      private var _itemsDic:Vector.<Slot>;
      
      private var _tabBar:TabPane;
      
      private var _sortBtn:Button;
      
      private var _allgetItem:Button;
      
      private var _selectedIndex:uint;
      
      private var _currentSelectedSlotItem:SlotItem;
      
      private var _timer:Timer;
      
      private var _itemChoose:ItemChooseWin;
      
      private var _timeDataArr:Vector.<game.items.framework.items.Item>;
      
      private var _mc_piliang:UISkin;
      
      private var _menu:Menu;
      
      private var _noticeMC:MovieClip;
      
      public function BagMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.initViewComponent();
      }
      
      private function initViewComponent() : void
      {
         viewComponent.addEventListener(SlotEvent.DESTROYITEM,this.distroyItem_Handler);
         viewComponent.addEventListener("Show",this.showWindow_Handler);
         viewComponent.addEventListener("Close",this.closeWindow_Handler);
         this._tabBar = viewComponent.tabBar;
         this._sortBtn = viewComponent.sortBtn;
         this._allgetItem = viewComponent.allgetItem;
         this._sortBtn.addEventListener(MouseEvent.CLICK,this.sortItem_Handler);
         this._allgetItem.addEventListener(MouseEvent.CLICK,this.allgetItem_Handler);
         this._tabBar.addEventListener(TabEvent.Tab_IndexChange,this.changeData_Handler);
         this._itemsDic = viewComponent.slots;
         this._timer = new Timer(1000);
         var _loc1_:uint = 0;
         while(_loc1_ < viewComponent.bagList.length)
         {
            MouseTabButton(viewComponent.bagList[_loc1_]).addEventListener(MouseEvent.CLICK,this.clickBagPage_Handler);
            _loc1_++;
         }
         var _loc2_:uint = 0;
         while(_loc2_ < viewComponent.bagListNow.length)
         {
            MouseTabButton(viewComponent.bagListNow[_loc2_]).addEventListener(MouseEvent.CLICK,this.clickNextBagPage_Handler);
            _loc2_++;
         }
         viewComponent.nextPage.addEventListener(MouseEvent.CLICK,this.clickRight_handler);
         viewComponent.curPage.addEventListener(MouseEvent.CLICK,this.clickLeft_handler);
      }
      
      private function clickNextBagPage_Handler(param1:MouseEvent) : void
      {
         this.selectedIndex = getViewComponent().bagListNow.indexOf(MouseTabButton(param1.currentTarget)) + 5;
         this.freshBagData();
      }
      
      private function clickLeft_handler(param1:MouseEvent) : void
      {
         viewComponent.isNextPage = false;
         this.selectedIndex = 0;
         this.freshBagData();
      }
      
      private function clickRight_handler(param1:MouseEvent) : void
      {
         viewComponent.isNextPage = true;
         this.selectedIndex = 5;
         this.freshBagData();
      }
      
      private function allgetItem_Handler(param1:MouseEvent) : void
      {
         var _loc4_:Vector.<game.items.framework.items.Item> = null;
         var _loc5_:IBasicInterface = null;
         var _loc6_:SlotItem = null;
         var _loc2_:BagData = MainData.getInstance().bagData.temBag;
         var _loc3_:int = int(_loc2_.listUsedGrids().length);
         if(MainData.getInstance().bagData.temBag.listUsedGrids().length > 0)
         {
            _loc4_ = this._timeDataArr = _loc2_.sortOn("item_time",0);
            _loc5_ = _loc4_[0].template as IBasicInterface;
            _loc6_ = this.getSlotItem(_loc4_[0],_loc5_,_loc2_.getItemGid(_loc4_[0]));
            sendNotification(NoticeConst.CS_RECEIVEITEM,{
               "itemID":_loc6_.item.item_id,
               "gid":_loc6_.gid,
               "type":2
            });
         }
      }
      
      private function closeWindow_Handler(param1:Event) : void
      {
         MainData.getInstance().bagData.unBindSetter("currentGridItem",this.freshCurrentGrideData);
         MainData.getInstance().userData.unBindSetter("belly_num",this.freshCurrentBelly);
         MainData.getInstance().userData.unBindSetter("gold_num",this.freshCurrentGold);
         if(PopUpCenter.containsWin(ModuleName.Store_ShopPanelWindow))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.Store_ShopPanelWindow,ModuleParams.act_Close));
         }
         if(PopUpCenter.containsWin(ModuleName.module_SplitEquip))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_SplitEquip,ModuleParams.act_Close));
         }
         if(PopUpCenter.containsWin(ModuleName.MODULE_GEM_EXCHANGE))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.MODULE_GEM_EXCHANGE,ModuleParams.act_Close));
         }
         if(PopUpCenter.containsWin(ModuleName.module_Depot))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_Depot,ModuleParams.act_Close));
         }
      }
      
      private function freshCurrentGold(param1:int) : void
      {
         BagPanel(viewComponent).goldTxt.setTxt(param1.toString());
      }
      
      private function freshCurrentBelly(param1:Number) : void
      {
         BagPanel(viewComponent).bellyTxt.setTxt(param1.toString());
      }
      
      private function showWindow_Handler(param1:Event) : void
      {
         if(PopUpCenter.containsWin(ModuleName.Store_ShopPanelWindow))
         {
            viewComponent.x = 736;
            viewComponent.y = (Core.stgH - viewComponent.height) / 2;
         }
         if(PopUpCenter.containsWin(ModuleName.module_SplitEquip))
         {
            viewComponent.x = 736;
            viewComponent.y = (Core.stgH - viewComponent.height) / 2;
         }
         if(PopUpCenter.containsWin(ModuleName.MODULE_GEM_EXCHANGE))
         {
            viewComponent.x = 736;
            viewComponent.y = (Core.stgH - viewComponent.height) / 2;
         }
         if(PopUpCenter.containsWin(ModuleName.module_Depot))
         {
            viewComponent.x = 668;
            viewComponent.y = (Core.stgH - viewComponent.height) / 2;
         }
         checkDataAvialable(this.bagDataAvailable_Handler);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData,MainData.getInstance().shipData,MainData.getInstance().petGroupData];
      }
      
      private function bagDataAvailable_Handler() : void
      {
         BagPanel(viewComponent).setButtonState(true);
         MainData.getInstance().bagData.bindSetter("currentGridItem",this.freshCurrentGrideData);
         MainData.getInstance().userData.bindSetter("belly_num",this.freshCurrentBelly);
         MainData.getInstance().userData.bindSetter("gold_num",this.freshCurrentGold);
         this.freshBagData();
         if(MainData.getInstance().bagData.temBag.listUsedGrids().length > 0)
         {
            this.showNotice();
         }
         else
         {
            this.hideNotice();
         }
      }
      
      private function showNotice() : void
      {
         if(this._noticeMC)
         {
            return;
         }
         this._noticeMC = AssetManager.getMc("TempBagHasItem");
         this._noticeMC.x = 116;
         this._noticeMC.y = 6;
         viewComponent.addChild(this._noticeMC);
      }
      
      private function hideNotice() : void
      {
         this._noticeMC && this._noticeMC.stop();
         this._noticeMC && this._noticeMC.parent && this._noticeMC.parent.removeChild(this._noticeMC);
         this._noticeMC = null;
      }
      
      private function distroyItem_Handler(param1:DataEvent) : void
      {
      }
      
      private function sortItem_Handler(param1:MouseEvent) : void
      {
         this._sortBtn.enabled = false;
         sendNotification(NoticeConst.CS_FREASHBAG);
      }
      
      private function freshCurrentGrideData(param1:Array) : void
      {
         var _loc5_:BagData = null;
         var _loc2_:Array = param1;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:int = int(_loc2_.length);
         var _loc4_:int = 0;
         while(_loc4_ < _loc3_)
         {
            this.setItemInGrid(_loc2_[_loc4_][0],_loc2_[_loc4_][1]);
            _loc4_++;
         }
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            if(MainData.getInstance().bagData.temBag.listUsedGrids().length > 0)
            {
               this.showNotice();
            }
            else
            {
               this.hideNotice();
            }
            if(getViewComponent().currentState == BagStateLib.ITEM_BAG)
            {
               _loc5_ = MainData.getInstance().bagData.userBag;
               BagPanel(viewComponent).capacityTxt.text = _loc5_.listUsedGrids().length + "/" + _loc5_.currentGrids;
            }
         }
      }
      
      private function setItemInGrid(param1:int, param2:game.items.framework.items.Item) : void
      {
         var _loc5_:BagData = null;
         var _loc6_:IBasicInterface = null;
         var _loc7_:uint = 0;
         var _loc3_:int = param1;
         var _loc4_:game.items.framework.items.Item = param2;
         if(!this.itemInThisBag(_loc3_))
         {
            return;
         }
         if(getViewComponent().currentState == BagStateLib.ITEM_BAG)
         {
            if(!this.itemIsInThisPage(_loc3_))
            {
               return;
            }
            _loc5_ = MainData.getInstance().bagData.userBag;
            this.showBagPageButton(Math.ceil((_loc5_.currentGrids + 1) / (BagStateLib.W * BagStateLib.H)));
            _loc6_ = _loc4_ ? _loc4_.template as IBasicInterface : null;
            _loc7_ = _loc3_ - MainData.getInstance().bagData.userBag.firstGridIndex - (this.selectedIndex - 1) * BagStateLib.W * BagStateLib.H;
            this._itemsDic[_loc7_].clearInfo();
            this._itemsDic[_loc7_].addEventListener(DataEvent.DATA,this.moveItem_Handler);
            this._itemsDic[_loc7_].setItem(this.getSlotItem(_loc4_,_loc6_,_loc3_));
            if(_loc4_ != null)
            {
               if(_loc4_ is TimeLimitItem)
               {
                  Slot(this._itemsDic[_loc7_]).addTimeIcon();
               }
               Slot(this._itemsDic[_loc7_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc7_]).addEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
            }
         }
         else if(getViewComponent().currentState == BagStateLib.PROVISIONAL_BAG)
         {
            this.freshOtherBagData(MainData.getInstance().bagData.temBag,getViewComponent().currentState);
            this._timeDataArr.push(_loc4_);
         }
         else
         {
            this.freshOtherBagData(MainData.getInstance().bagData.missionBag,getViewComponent().currentState);
         }
      }
      
      private function itemInThisBag(param1:int) : Boolean
      {
         var _loc2_:int = 0;
         switch(getViewComponent().currentState)
         {
            case BagStateLib.QUEST_BAG:
               _loc2_ = MainData.getInstance().bagData.missionBag.firstGridIndex;
               break;
            case BagStateLib.ITEM_BAG:
               _loc2_ = MainData.getInstance().bagData.userBag.firstGridIndex;
               break;
            case BagStateLib.PROVISIONAL_BAG:
               _loc2_ = MainData.getInstance().bagData.temBag.firstGridIndex;
         }
         return Boolean(MainData.getInstance().bagData.getBagByGridIndex(param1).firstGridIndex == _loc2_);
      }
      
      private function itemIsInThisPage(param1:int) : Boolean
      {
         param1 -= MainData.getInstance().bagData.getBagByGridIndex(param1).firstGridIndex;
         return (this.selectedIndex - 1) * BagStateLib.W * BagStateLib.H <= param1 && param1 < this.selectedIndex * BagStateLib.W * BagStateLib.H;
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_FREASHBAG,BagCommond);
         facade.registerCommand(NoticeConst.CS_DESTORYITEM,DestroyItemCommand);
         facade.registerCommand(NoticeConst.CS_RECEIVEITEM,ReceiveItemCommand);
         facade.registerProxy(new ReceiveItemProxy(ReceiveItemProxy.NAME));
         facade.registerCommand(NoticeConst.CS_MOVEITEM,MoveItemCommand);
         facade.registerCommand(NoticeConst.CS_SWAPBAGDEPOT,MoveItemCommand);
         facade.registerProxy(new MoveItemProxy(MoveItemProxy.NAME));
         AppFacade.instance.registerMultiCommand(OpenGrideCommand,NoticeConst.CS_OPENGRID,NoticeConst.CS_OPENGRIDBYITEM);
         facade.registerProxy(new OpenGrideProxy(OpenGrideProxy.NAME));
         facade.registerCommand(NoticeConst.CS_GRIDINFO,GridInfoCommand);
         facade.registerProxy(new GrideInfoProxy(GrideInfoProxy.NAME));
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_FREASHBAG);
         facade.removeCommand(NoticeConst.CS_DESTORYITEM);
         facade.removeCommand(NoticeConst.CS_RECEIVEITEM);
         facade.removeProxy(ReceiveItemProxy.NAME);
         facade.removeCommand(NoticeConst.CS_MOVEITEM);
         facade.removeProxy(MoveItemProxy.NAME);
         AppFacade.instance.removeMultiCommand(NoticeConst.CS_OPENGRID,NoticeConst.CS_OPENGRIDBYITEM);
         facade.removeProxy(OpenGrideProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GRIDINFO);
         facade.removeProxy(GrideInfoProxy.NAME);
         this._timer.stop();
         this._timer.addEventListener(TimerEvent.TIMER,this.timeChange_Handler);
         this._timer = null;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GRIDINFO,NoticeConst.SC_FREASHBAG,NoticeConst.USEITEM_STOPALLUSE,NoticeConst.USEITEM_STARTALLUSE,NoticeConst.SC_MOVEITEM,NoticeConst.USE_CHOOSE_ITEM];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         var _loc4_:Array = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GRIDINFO:
               this._timeDataArr.shift();
               this._timer.reset();
               this._timer.start();
               break;
            case NoticeConst.SC_FREASHBAG:
               this._sortBtn.enabled = true;
               break;
            case NoticeConst.USEITEM_STARTALLUSE:
               this._mc_piliang = this._mc_piliang || UIManager.getUISkin("piliangshiyong");
               this._mc_piliang.x = (viewComponent.width - this._mc_piliang.width) / 2;
               this._mc_piliang.parent || viewComponent.addChild(this._mc_piliang);
               break;
            case NoticeConst.USEITEM_STOPALLUSE:
               this.stopAllUse();
               break;
            case NoticeConst.SC_MOVEITEM:
               _loc2_ = int(param1.getBody().srcgid);
               _loc3_ = int(param1.getBody().desgid);
               if(this.itemInThisBag(_loc2_))
               {
                  this.setItemInGrid(_loc2_,MainData.getInstance().bagData.getGridItem(_loc2_));
               }
               if(this.itemInThisBag(_loc3_))
               {
                  this.setItemInGrid(_loc3_,MainData.getInstance().bagData.getGridItem(_loc3_));
               }
               break;
            case NoticeConst.USE_CHOOSE_ITEM:
               if(PopUpCenter.containsWin(ItemChooseWin.NAME))
               {
                  _loc4_ = [];
                  _loc4_.push({
                     "tempId":int(param1.getBody()),
                     "point":new Point(this._itemChoose.x + 150,this._itemChoose.y + 100)
                  });
                  sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{"itemInfo":_loc4_});
                  PopUpCenter.removePopUp(ItemChooseWin.NAME);
               }
         }
      }
      
      private function set selectedIndex(param1:uint) : void
      {
         var _loc2_:uint = 0;
         this._selectedIndex = param1;
         if(param1 > 4)
         {
            _loc2_ = 0;
            while(_loc2_ < getViewComponent().bagListNow.length)
            {
               MouseTabButton(getViewComponent().bagListNow[_loc2_]).isCheck = false;
               _loc2_++;
            }
            MouseTabButton(getViewComponent().bagListNow[param1 - 5]).isCheck = true;
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < getViewComponent().bagList.length)
            {
               MouseTabButton(getViewComponent().bagList[_loc2_]).isCheck = false;
               _loc2_++;
            }
            MouseTabButton(getViewComponent().bagList[param1]).isCheck = true;
         }
      }
      
      private function get selectedIndex() : uint
      {
         return this._selectedIndex + 1;
      }
      
      private function clickBagPage_Handler(param1:MouseEvent) : void
      {
         this.selectedIndex = getViewComponent().bagList.indexOf(MouseTabButton(param1.currentTarget));
         this.freshBagData();
      }
      
      private function changeData_Handler(param1:Event) : void
      {
         var _loc2_:uint = uint(this._tabBar.selectedIndex);
         if(getViewComponent().currentState == _loc2_)
         {
            return;
         }
         getViewComponent().currentState = _loc2_;
         if(_loc2_ == 0)
         {
            viewComponent.isNextPage = false;
         }
         this.selectedIndex = 0;
         this.freshBagData();
      }
      
      private function freshBagData(param1:Object = null) : void
      {
         var _loc3_:BagData = null;
         var _loc2_:uint = uint(getViewComponent().currentState);
         this._currentSelectedSlotItem = null;
         switch(_loc2_)
         {
            case BagStateLib.ITEM_BAG:
               viewComponent.sortBtn.visible = true;
               viewComponent.txt_notice.visible = false;
               viewComponent.allgetItem.visible = false;
               this.freshUserBagData(MainData.getInstance().bagData.userBag);
               break;
            case BagStateLib.PROVISIONAL_BAG:
               viewComponent.sortBtn.visible = false;
               viewComponent.txt_notice.visible = true;
               viewComponent.allgetItem.visible = true;
               this.freshOtherBagData(MainData.getInstance().bagData.temBag,_loc2_);
               if(!this._timer.running)
               {
                  this.setTempBagTimer();
               }
               break;
            case BagStateLib.QUEST_BAG:
               viewComponent.sortBtn.visible = false;
               viewComponent.txt_notice.visible = false;
               viewComponent.allgetItem.visible = false;
               this.freshOtherBagData(MainData.getInstance().bagData.missionBag,_loc2_);
         }
      }
      
      private function setTempBagTimer() : void
      {
         if(!this._timer.hasEventListener(TimerEvent.TIMER))
         {
            this._timer.addEventListener(TimerEvent.TIMER,this.timeChange_Handler);
         }
         this._timer.reset();
         this._timer.start();
      }
      
      private function freshUserBagData(param1:BagData) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:IBasicInterface = null;
         var _loc6_:TimeLimitItem = null;
         if(param1.maxGrids == 0)
         {
            return;
         }
         this.showBagPageButton(Math.ceil((param1.currentGrids + 1) / (BagStateLib.W * BagStateLib.H)));
         var _loc2_:uint = this.selectedIndex * BagStateLib.W * BagStateLib.H;
         BagPanel(viewComponent).capacityTxt.text = param1.listUsedGrids().length + "/" + param1.currentGrids;
         var _loc3_:uint = (this.selectedIndex - 1) * BagStateLib.W * BagStateLib.H;
         for(; _loc3_ < _loc2_; _loc3_++)
         {
            _loc4_ = _loc3_ % (BagStateLib.W * BagStateLib.H);
            if(_loc3_ < param1.currentGrids)
            {
               Slot(this._itemsDic[_loc4_]).clearInfo();
               Slot(this._itemsDic[_loc4_]).hasEventListener(MouseEvent.DOUBLE_CLICK) && Slot(this._itemsDic[_loc4_]).removeEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc4_]).hasEventListener(SlotEvent.DOCLICK) && Slot(this._itemsDic[_loc4_]).removeEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
               Slot(this._itemsDic[_loc4_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               if(param1.getGridByIndex(_loc3_ + param1.firstGridIndex) == null)
               {
                  Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc3_ + param1.firstGridIndex),false,false);
               }
               else
               {
                  _loc5_ = param1.getGridByIndex(_loc3_ + param1.firstGridIndex).template as IBasicInterface;
                  if(_loc5_ is Template_TimeLimit)
                  {
                     _loc6_ = param1.getGridByIndex(_loc3_ + param1.firstGridIndex) as TimeLimitItem;
                     if(_loc6_.isDeadLine)
                     {
                        Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc3_ + param1.firstGridIndex),false,false);
                        continue;
                     }
                     Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(_loc6_,_loc5_,_loc3_ + param1.firstGridIndex));
                     Slot(this._itemsDic[_loc4_]).addTimeIcon();
                  }
                  else
                  {
                     Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(param1.getGridByIndex(_loc3_ + param1.firstGridIndex),_loc5_,_loc3_ + param1.firstGridIndex));
                  }
                  Slot(this._itemsDic[_loc4_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
                  Slot(this._itemsDic[_loc4_]).addEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
               }
            }
            else
            {
               Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc3_ + param1.firstGridIndex),false,false,false);
               Slot(this._itemsDic[_loc4_]).isLock = true;
               Slot(this._itemsDic[_loc4_]).isShowGlowEffect = false;
               Slot(this._itemsDic[_loc4_]).addEventListener(SlotEvent.OPEN_LOCK,this.openLock_Handler);
            }
         }
      }
      
      private function showBagPageButton(param1:uint) : void
      {
         var _loc2_:uint = 0;
         var _loc3_:uint = 0;
         if(param1 > 5)
         {
            if(viewComponent.isNextPage)
            {
               viewComponent.curPage.enabled = true;
               viewComponent.curPage.visible = true;
               viewComponent.nextPage.visible = false;
               viewComponent.nextPage.enabled = false;
            }
            else
            {
               viewComponent.curPage.enabled = false;
               viewComponent.curPage.visible = false;
               viewComponent.nextPage.visible = true;
               viewComponent.nextPage.enabled = true;
            }
         }
         else if(param1 == 5)
         {
            viewComponent.curPage.enabled = false;
            viewComponent.curPage.visible = false;
            viewComponent.nextPage.visible = true;
            viewComponent.nextPage.enabled = false;
         }
         else
         {
            viewComponent.curPage.enabled = false;
            viewComponent.curPage.visible = false;
            viewComponent.nextPage.visible = false;
            viewComponent.nextPage.enabled = false;
         }
         if(getViewComponent().currentState == 0)
         {
            if(viewComponent.isNextPage)
            {
               _loc2_ = 0;
               while(_loc2_ < 5)
               {
                  MouseTabButton(viewComponent.bagList[_loc2_]).visible = false;
                  _loc2_++;
               }
               _loc3_ = 0;
               while(_loc3_ < 5)
               {
                  if(_loc3_ < param1 - 5)
                  {
                     MouseTabButton(viewComponent.bagListNow[_loc3_]).visible = true;
                  }
                  else
                  {
                     MouseTabButton(viewComponent.bagListNow[_loc3_]).visible = false;
                  }
                  _loc3_++;
               }
            }
            else
            {
               _loc2_ = 0;
               while(_loc2_ < 5)
               {
                  if(_loc2_ < param1)
                  {
                     MouseTabButton(viewComponent.bagList[_loc2_]).visible = true;
                  }
                  else
                  {
                     MouseTabButton(viewComponent.bagList[_loc2_]).visible = false;
                  }
                  _loc2_++;
               }
               _loc3_ = 0;
               while(_loc3_ < 5)
               {
                  MouseTabButton(viewComponent.bagListNow[_loc3_]).visible = false;
                  _loc3_++;
               }
            }
         }
         else
         {
            _loc2_ = 0;
            while(_loc2_ < 5)
            {
               if(_loc2_ < param1)
               {
                  MouseTabButton(viewComponent.bagList[_loc2_]).visible = true;
               }
               else
               {
                  MouseTabButton(viewComponent.bagList[_loc2_]).visible = false;
               }
               _loc2_++;
            }
            _loc3_ = 0;
            while(_loc3_ < 5)
            {
               MouseTabButton(viewComponent.bagListNow[_loc3_]).visible = false;
               _loc3_++;
            }
         }
      }
      
      private function freshOtherBagData(param1:BagData, param2:uint) : void
      {
         var _loc6_:uint = 0;
         var _loc7_:IBasicInterface = null;
         if(param1.maxGrids == 0)
         {
            return;
         }
         this.showBagPageButton(Math.ceil((param1.listUsedGrids().length + 1) / (BagStateLib.W * BagStateLib.H)));
         var _loc3_:uint = this.selectedIndex * BagStateLib.W * BagStateLib.H;
         var _loc4_:Vector.<game.items.framework.items.Item> = this._timeDataArr = param1.sortOn("item_disTime",0);
         BagPanel(viewComponent).capacityTxt.text = param1.listUsedGrids().length + "/" + param1.maxGrids;
         var _loc5_:uint = (this.selectedIndex - 1) * BagStateLib.W * BagStateLib.H;
         while(_loc5_ < _loc3_)
         {
            _loc6_ = _loc5_ % (BagStateLib.W * BagStateLib.H);
            Slot(this._itemsDic[_loc6_]).clearInfo();
            if(_loc4_.length > _loc5_)
            {
               _loc7_ = _loc4_[_loc5_].template as IBasicInterface;
               Slot(this._itemsDic[_loc6_]).setItem(this.getSlotItem(_loc4_[_loc5_],_loc7_,param1.getItemGid(_loc4_[_loc5_])),param2 != BagStateLib.QUEST_BAG,false,false);
               if(param2 == BagStateLib.PROVISIONAL_BAG)
               {
                  Slot(this._itemsDic[_loc6_]).addTimeIcon();
               }
               Slot(this._itemsDic[_loc6_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc6_]).addEventListener(SlotEvent.DOCLICK,this.dealClick_Handler);
            }
            _loc5_++;
         }
      }
      
      private function timeChange_Handler(param1:TimerEvent) : void
      {
         var _loc2_:game.items.framework.items.Item = null;
         var _loc3_:Number = NaN;
         if(this._timeDataArr.length > 0)
         {
            _loc2_ = this._timeDataArr[0];
            if(!_loc2_)
            {
               return;
            }
            _loc3_ = _loc2_.item_disTime - TimeManager.getInstance().getTime();
            if(_loc3_ <= 0)
            {
               AppFacade.instance.sendNotification(NoticeConst.CS_GRIDINFO,MainData.getInstance().bagData.temBag.getItemGid(_loc2_));
               this._timer.stop();
            }
         }
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:uint = uint(param1.data.split("_")[0]);
         var _loc3_:uint = uint(param1.data.split("_")[1]);
         var _loc4_:game.items.framework.items.Item = MainData.getInstance().bagData.getGridItem(_loc2_);
         if(_loc2_ == _loc3_)
         {
            return;
         }
         this.checkItemMoveBetweenBags(_loc4_,_loc2_,_loc3_);
      }
      
      private function getSlotItem(param1:game.items.framework.items.Item, param2:IBasicInterface, param3:uint) : SlotItem
      {
         var _loc4_:SlotItem = new SlotItem();
         _loc4_.gid = param3;
         _loc4_.dragSourceType = DragSourceTypeLib.BAG_SLOT;
         if(param1 == null)
         {
            return _loc4_;
         }
         _loc4_.num = param1.item_num;
         _loc4_.item = param1;
         return _loc4_;
      }
      
      private function dealClick_Handler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:Array = null;
         this._currentSelectedSlotItem = SlotItem((param1.currentTarget as Slot).slotItem);
         if(KeyboardManager.instance.isKeyDown(17))
         {
            if(getViewComponent().currentState != BagStateLib.QUEST_BAG)
            {
               sendNotification(NoticeConst.CHAT_SHOWITEM,this._currentSelectedSlotItem.item);
            }
         }
         else
         {
            this._menu = Menu.createMenu();
            this._menu.addEventListener(ListEvent.selected_Change,this.selectChange_Handler);
            _loc2_ = (param1.currentTarget as Slot).localToGlobal(new Point(param1.localX,param1.localY));
            _loc3_ = this.getMenuData(getViewComponent().currentState,this._currentSelectedSlotItem.item,this._currentSelectedSlotItem.gid);
            _loc3_ && Menu.show(_loc2_.x,_loc2_.y,_loc3_);
         }
      }
      
      private function copyObject(param1:Object) : Object
      {
         var _loc2_:ByteArray = new ByteArray();
         _loc2_.writeObject(param1);
         _loc2_.position = 0;
         return _loc2_.readObject();
      }
      
      private function getMenuData(param1:uint, param2:game.items.framework.items.Item, param3:uint) : Array
      {
         if(param2 == null)
         {
            return null;
         }
         var _loc4_:Array = [];
         switch(param1)
         {
            case BagStateLib.ITEM_BAG:
               if(param2.item_num > 1 && (param2.template is Template_Gift || param2.template is Template_RandomPacks || param2.template is Template_DirectUse))
               {
                  if(param2.template is Template_DirectUse)
                  {
                     if(!Template_DirectUse(param2.template).use_getMountsDecoration)
                     {
                        _loc4_.push({
                           "label":Globalization.getString("menu.9"),
                           "itemID":param2.item_id,
                           "gid":param3,
                           "type":BagMenuLabelType.ALLUSE_ITEM
                        });
                     }
                  }
                  else
                  {
                     _loc4_.push({
                        "label":Globalization.getString("menu.9"),
                        "itemID":param2.item_id,
                        "gid":param3,
                        "type":BagMenuLabelType.ALLUSE_ITEM
                     });
                  }
               }
               if(param2.template is Template_Equipment || param2.template is Template_ShipEquipment || param2.template is Template_Dress || param2.template is Template_Treasure || param2.template is Template_Element)
               {
                  _loc4_.push({
                     "label":Globalization.zhuangbei,
                     "itemID":param2.item_id,
                     "gid":param3,
                     "type":BagMenuLabelType.EQUIP_ITEM
                  });
               }
               else if(param2.template is Template_Gift || param2.template is Template_Demon || param2.template is Template_RandomPacks || param2.template is Template_DirectUse || param2.template is Template_DevilFruit || param2.template is Template_PetEgg || param2.template is Template_Mounts)
               {
                  _loc4_.push({
                     "label":Globalization.shiyong,
                     "itemID":param2.item_id,
                     "gid":param3,
                     "type":BagMenuLabelType.USE_ITEM
                  });
               }
               else if(param2.template is Template_Fragment || param2.template is Template_GoodWill)
               {
                  _loc4_.push({
                     "label":Globalization.shiyong,
                     "itemID":param2.item_id,
                     "gid":param3,
                     "type":BagMenuLabelType.USE_ITEM
                  });
               }
               else if(param2.template is Template_BaseItem)
               {
                  if(param2.template.pillExp > 0)
                  {
                     _loc4_.push({
                        "label":Globalization.shiyong,
                        "itemID":param2.item_id,
                        "gid":param3,
                        "type":BagMenuLabelType.USE_ITEM
                     });
                  }
                  else if(param2.template.Can_Composite != 0)
                  {
                     _loc4_.push({
                        "label":Globalization.getString("composite.1"),
                        "itemID":param2.item_id,
                        "gid":param3,
                        "type":BagMenuLabelType.COMPOUND_ITEM
                     });
                  }
               }
               if(PopUpCenter.containsWin(ModuleName.Store_ShopPanelWindow))
               {
                  _loc4_.push({
                     "label":Globalization.maichu,
                     "itemID":param2.item_id,
                     "gid":param3,
                     "type":BagMenuLabelType.SELL_ITEM
                  });
               }
               _loc4_.push({
                  "label":Globalization.zhanshi,
                  "itemID":param2.item_id,
                  "gid":param3,
                  "type":BagMenuLabelType.SHOW_ITEM
               });
               break;
            case BagStateLib.PROVISIONAL_BAG:
               _loc4_ = [{
                  "label":Globalization.lingqu,
                  "itemID":param2.item_id,
                  "gid":param3,
                  "type":BagMenuLabelType.RECEIVE_ITEM
               },{
                  "label":Globalization.zhanshi,
                  "itemID":param2.item_id,
                  "gid":param3,
                  "type":BagMenuLabelType.SHOW_ITEM
               }];
               if(PopUpCenter.containsWin(ModuleName.Store_ShopPanelWindow))
               {
                  _loc4_.push({
                     "label":Globalization.maichu,
                     "itemID":param2.item_id,
                     "gid":param3,
                     "type":BagMenuLabelType.SELL_ITEM
                  });
               }
               break;
            case BagStateLib.QUEST_BAG:
         }
         return _loc4_;
      }
      
      private function selectChange_Handler(param1:ListEvent) : void
      {
         var temp:IBasicInterface;
         var data:Object = null;
         var useNum:int = 0;
         var win:ConfirmBusinessWin = null;
         var hasNum:int = 0;
         var userLv:int = 0;
         var userPrestige:int = 0;
         var xml:XML = null;
         var needItem:Array = null;
         var canCompound:Boolean = false;
         var str:String = null;
         var i:int = 0;
         var itemId:int = 0;
         var needNum:int = 0;
         var item:IBasicInterface = null;
         var strName:String = null;
         var event:ListEvent = param1;
         KeyboardManager.instance.clearFocus();
         Menu.hide();
         data = event.data;
         temp = ItemManager.getInstance().getItemInstanceByID(data.itemID).template;
         switch(data.type)
         {
            case BagMenuLabelType.SHOW_ITEM:
               if(this.clearTimeLimitItem(this._currentSelectedSlotItem.item))
               {
                  return;
               }
               sendNotification(NoticeConst.CHAT_SHOWITEM,ItemManager.getInstance().getItemInstanceByID(data.itemID));
               break;
            case BagMenuLabelType.THROW_ITEM:
               if(!IBasicInterface(temp).canDestroy)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.gaibukecuihui,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else
               {
                  PopUpCenter.confirmWin(Globalization.shifoudiuqi,function():void
                  {
                     sendNotification(NoticeConst.CS_DESTORYITEM,{
                        "itemID":data.itemID,
                        "gid":data.gid
                     });
                  },null,0,true);
               }
               break;
            case BagMenuLabelType.RECEIVE_ITEM:
               sendNotification(NoticeConst.CS_RECEIVEITEM,{
                  "itemID":data.itemID,
                  "gid":data.gid,
                  "type":1
               });
               break;
            case BagMenuLabelType.SELL_ITEM:
               if(!temp.sellable)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.gaibukemaichu,
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
               }
               else
               {
                  if(this.clearTimeLimitItem(this._currentSelectedSlotItem.item))
                  {
                     return;
                  }
                  if(this._currentSelectedSlotItem.item is Equipment && Equipment(this._currentSelectedSlotItem.item).arm_enchanse.length > 0)
                  {
                     PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("bag.49"),this._currentSelectedSlotItem.item.name),function():void
                     {
                        var _loc1_:ConfirmBusinessWin = new ConfirmBusinessWin(_currentSelectedSlotItem as SlotItem,Globalization.getString("bag.37"),false,true,confirmSell);
                        PopUpCenter.addPopUp(Guid.getUID(),_loc1_,true,true);
                     },null,0,true);
                  }
                  else
                  {
                     win = new ConfirmBusinessWin(this._currentSelectedSlotItem as SlotItem,Globalization.getString("bag.37"),false,true,this.confirmSell);
                     PopUpCenter.addPopUp(Guid.getUID(),win,true,true);
                  }
               }
               break;
            case BagMenuLabelType.USE_ITEM:
               if(temp is Template_DevilFruit)
               {
                  if(!Template_DevilFruit(temp).canUp && Template_DevilFruit(temp).can_equipSlot == "")
                  {
                     openModule(ModuleName.module_Strengthen,true,4);
                  }
                  else
                  {
                     this.openPartnerPanel();
                  }
                  return;
               }
               if(temp is Template_BaseItem)
               {
                  if(temp.pillExp > 0)
                  {
                     this.openPartnerPanel();
                  }
                  return;
               }
               if(temp is Template_PetEgg)
               {
                  if(!this.checkUsePetEgg(temp))
                  {
                     return;
                  }
               }
               else
               {
                  if(temp is Template_Fragment)
                  {
                     hasNum = MainData.getInstance().bagData.userBag.getGridByIndex(data.gid).item_num;
                     if(Template_Fragment(temp).need_part_num > hasNum)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.suipianshulianbuzu,
                           "textFormat":TextFormatLib.format_0xFF0000_12px
                        });
                        return;
                     }
                     sendNotification(NoticeConst.CS_USEITEM,{
                        "itemID":data.itemID,
                        "gid":data.gid,
                        "num":Template_Fragment(temp).need_part_num
                     });
                     sendNotification(NoticeConst.CLEAR_EXCHANGEITEM);
                     return;
                  }
                  if(temp is Template_GoodWill)
                  {
                     this.openPartnerPanel(2);
                     return;
                  }
                  if(temp is Template_DirectUse)
                  {
                     if(Template_DirectUse(temp).item_choose != "")
                     {
                        this.openChooseWindow(data,Template_DirectUse(temp).item_choose);
                        return;
                     }
                     if(temp.id == 79102 || temp.id == 79101)
                     {
                        if(!this.isNewHappyBigWheelActivity())
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":Globalization.getString("useLuckShop.4"),
                              "textFormat":TextFormatLib.format_0xFF0000_12px
                           });
                           return;
                        }
                     }
                  }
                  else if(temp is Template_Demon)
                  {
                     if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step63))
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("spirit.21"),
                           "textFormat":TextFormatLib.format_0xFF0000_12px
                        });
                        return;
                     }
                     if(MainData.getInstance().spiritGroupData.isSpiritForestFull)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("spirit.8"),
                           "textFormat":TextFormatLib.format_0xFF0000_12px
                        });
                        return;
                     }
                  }
               }
               sendNotification(NoticeConst.CS_USEITEM,{
                  "itemID":data.itemID,
                  "gid":data.gid,
                  "num":1
               });
               break;
            case BagMenuLabelType.EQUIP_ITEM:
               temp = ItemManager.getInstance().getItemInstanceByID(data.itemID).template;
               if(temp is Template_Equipment || temp is Template_ShipEquipment || temp is Template_Dress)
               {
                  this.openPartnerPanel();
               }
               else if(temp is Template_Treasure)
               {
                  if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step45))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("bag.80"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  this.openPartnerPanel(1);
               }
               else if(temp is Template_Element)
               {
                  if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step61))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("bag.83"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  this.openPartnerPanel(3);
               }
               break;
            case BagMenuLabelType.ALLUSE_ITEM:
               if(temp is Template_DirectUse)
               {
                  if(temp.id == 79102 || temp.id == 79101)
                  {
                     if(!this.isNewHappyBigWheelActivity())
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("useLuckShop.4"),
                           "textFormat":TextFormatLib.format_0xFF0000_12px
                        });
                        return;
                     }
                  }
               }
               Core.stg.addEventListener(MouseEvent.CLICK,this.clickStageHandler);
               useNum = ItemManager.getInstance().getItemInstanceByID(data.itemID).item_num;
               sendNotification(NoticeConst.CS_USEITEM,{
                  "itemID":data.itemID,
                  "gid":data.gid,
                  "num":1,
                  "isAllUse":true
               });
               break;
            case BagMenuLabelType.COMPOUND_ITEM:
               if(temp.Can_Composite != 0)
               {
                  userLv = MainData.getInstance().groupData.roleModle.level;
                  userPrestige = MainData.getInstance().userData.prestige_num;
                  xml = XmlManager.getXml("composite_item").elements().(@id == temp.Can_Composite)[0];
                  if(userLv < int(xml.@need_lv))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("composite.3"),int(xml.@need_lv)),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  if(userPrestige < int(xml.@need_prestige))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":StringUtil.substitute(Globalization.getString("composite.4"),int(xml.@need_prestige)),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  needItem = String(xml.@need_item).split(",");
                  canCompound = true;
                  str = Globalization.getString("composite.5");
                  i = 0;
                  while(i < needItem.length)
                  {
                     itemId = int(String(needItem[i]).split("|")[0]);
                     needNum = int(String(needItem[i]).split("|")[1]);
                     hasNum = MainData.getInstance().bagData.userBag.numItems(itemId);
                     if(hasNum < needNum)
                     {
                        canCompound = false;
                        item = ItemManager.getInstance().getItemTemplate(itemId.toString());
                        strName = "<font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(item.quality)) + "\'>" + item.name + "*" + String(needNum - hasNum) + "</font>";
                        str += strName + ",";
                     }
                     i++;
                  }
                  if(!canCompound)
                  {
                     str += Globalization.getString("composite.6");
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":str,
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  sendNotification(NoticeConst.CS_ITEM_COMPOUND,{
                     "itemID":data.itemID,
                     "gid":data.gid
                  });
               }
         }
      }
      
      private function isNewHappyBigWheelActivity() : Boolean
      {
         var _loc3_:XML = null;
         var _loc5_:Boolean = false;
         var _loc6_:int = 0;
         var _loc7_:String = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Number = NaN;
         var _loc11_:Number = NaN;
         var _loc12_:Number = NaN;
         var _loc13_:Number = NaN;
         var _loc14_:Number = NaN;
         var _loc15_:int = 0;
         var _loc1_:Boolean = false;
         var _loc2_:XMLList = XmlManager.HappyBigWheel.children();
         var _loc4_:* = int(_loc2_.length() - 1);
         while(_loc4_ > -1)
         {
            _loc3_ = _loc2_[_loc4_];
            _loc6_ = int(_loc3_.@id);
            _loc7_ = _loc3_.@showtime;
            _loc8_ = _loc3_.@starttime;
            _loc9_ = _loc3_.@endtime;
            _loc10_ = ModelUtilities.timeArrayToNumber(String(Environment.loadingParams.openDateTime).split(TextStyle.CHAR_HYPHEN));
            _loc11_ = ModelUtilities.timeStringToNumber(_loc7_);
            if(_loc10_ <= _loc11_)
            {
               _loc5_ = true;
            }
            if(_loc5_)
            {
               _loc12_ = ModelUtilities.timeStringToNumber(_loc8_);
               _loc13_ = ModelUtilities.timeStringToNumber(_loc9_);
               _loc14_ = TimeManager.getInstance().getTime();
               if(_loc14_ > _loc12_ && _loc14_ <= _loc13_)
               {
                  _loc15_ = int(_loc3_.attribute("activityType"));
                  if(_loc15_ == 1)
                  {
                     _loc1_ = true;
                  }
                  break;
               }
            }
            _loc4_--;
         }
         return _loc1_;
      }
      
      private function checkUsePetEgg(param1:IBasicInterface) : Boolean
      {
         if(Template_PetEgg(param1).lvLimit > MainData.getInstance().groupData.roleModle.level)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":StringUtil.substitute(Globalization.getString("bag.70"),Template_PetEgg(param1).lvLimit),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return false;
         }
         if(Template_PetEgg(param1).petEggType == 1)
         {
            if(!MainData.getInstance().petGroupData.available)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.36"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return false;
            }
            if(!MainData.getInstance().shipData.getRoomByRoomID(RoomsLib.PET_ROOM))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.38"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return false;
            }
            if(MainData.getInstance().petGroupData.pet_slots <= MainData.getInstance().petGroupData.getTakePetList().length)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.chuwulanman,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return false;
            }
         }
         else
         {
            if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step55))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("deputPetOpen.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return false;
            }
            if(MainData.getInstance().petDeputyData.pet_slots <= MainData.getInstance().petDeputyData.petList.length)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.78"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return false;
            }
         }
         return true;
      }
      
      private function stopAllUse() : void
      {
         this._mc_piliang && this._mc_piliang.parent && this._mc_piliang.parent.removeChild(this._mc_piliang);
         Core.stg.removeEventListener(MouseEvent.CLICK,this.clickStageHandler);
      }
      
      private function clickStageHandler(param1:MouseEvent) : void
      {
         if(!(param1.target as TxtLabel))
         {
            UseItemProxy(facade.retrieveProxy(UseItemProxy.NAME)).stopAllUse(false);
            this.stopAllUse();
         }
      }
      
      private function confirmSell(param1:SlotItem, param2:uint) : void
      {
         sendNotification(NoticeConst.CS_SELLITEM,{
            "itemID":param1.item.item_id,
            "num":param2,
            "gid":param1.gid
         });
      }
      
      private function dealDoubleClick_Handler(param1:MouseEvent) : void
      {
         var temp:IBasicInterface;
         var aimGrid:int = 0;
         var event:MouseEvent = param1;
         if(getViewComponent().currentState == BagStateLib.QUEST_BAG)
         {
            return;
         }
         this._currentSelectedSlotItem = SlotItem((event.currentTarget as Slot).slotItem);
         if(this._currentSelectedSlotItem == null || this._currentSelectedSlotItem.item == null)
         {
            return;
         }
         temp = this._currentSelectedSlotItem.item.template;
         if(PopUpCenter.containsWin(ModuleName.Store_ShopPanelWindow))
         {
            if(!temp.sellable)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.gaibukemaichu,
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this._currentSelectedSlotItem.item is Equipment && Equipment(this._currentSelectedSlotItem.item).arm_enchanse.length > 0)
            {
               PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("bag.49"),this._currentSelectedSlotItem.item.name),function():void
               {
                  sendNotification(NoticeConst.CS_SELLITEM,{
                     "itemID":_currentSelectedSlotItem.item.item_id,
                     "num":1,
                     "gid":_currentSelectedSlotItem.gid
                  });
               },null,0,true);
            }
            else
            {
               sendNotification(NoticeConst.CS_SELLITEM,{
                  "itemID":this._currentSelectedSlotItem.item.item_id,
                  "num":1,
                  "gid":this._currentSelectedSlotItem.gid
               });
            }
            return;
         }
         if(PopUpCenter.containsWin(ModuleName.module_SplitEquip))
         {
            if(getViewComponent().currentState == BagStateLib.PROVISIONAL_BAG)
            {
               return;
            }
            sendNotification(NoticeConst.SET_EXCHANGEITEM,this._currentSelectedSlotItem.item);
            return;
         }
         if(PopUpCenter.containsWin(ModuleName.MODULE_GEM_EXCHANGE))
         {
            if(getViewComponent().currentState == BagStateLib.PROVISIONAL_BAG)
            {
               return;
            }
            sendNotification(NoticeConst.SET_EXCHANGE_GEM,this._currentSelectedSlotItem.item);
            return;
         }
         if(PopUpCenter.containsWin(ModuleName.module_Depot))
         {
            if(getViewComponent().currentState == BagStateLib.PROVISIONAL_BAG)
            {
               return;
            }
            temp = this._currentSelectedSlotItem.item.template;
            aimGrid = MainData.getInstance().bagData.depotBag.getFirstCanUseGrid();
            this.checkItemMoveBetweenBags(this._currentSelectedSlotItem.item,this._currentSelectedSlotItem.gid,aimGrid);
            return;
         }
         switch(getViewComponent().currentState)
         {
            case BagStateLib.ITEM_BAG:
               if(temp is Template_Equipment || temp is Template_ShipEquipment || temp is Template_DevilFruit || temp is Template_Dress)
               {
                  this.openPartnerPanel();
               }
               else if(temp is Template_Treasure)
               {
                  if(!MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step45))
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("bag.80"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  this.openPartnerPanel(1);
               }
               else if(temp is Template_Gift || temp is Template_DirectUse || temp is Template_RandomPacks)
               {
                  if(temp is Template_DirectUse && Template_DirectUse(temp).item_choose != "")
                  {
                     this.openChooseWindow({
                        "itemID":this._currentSelectedSlotItem.item.item_id,
                        "gid":this._currentSelectedSlotItem.gid
                     },Template_DirectUse(temp).item_choose);
                     return;
                  }
                  sendNotification(NoticeConst.CS_USEITEM,{
                     "itemID":this._currentSelectedSlotItem.item.item_id,
                     "gid":this._currentSelectedSlotItem.gid,
                     "num":1
                  });
               }
               else if(temp is Template_PetEgg)
               {
                  if(!this.checkUsePetEgg(temp))
                  {
                     return;
                  }
                  sendNotification(NoticeConst.CS_USEITEM,{
                     "itemID":this._currentSelectedSlotItem.item.item_id,
                     "gid":this._currentSelectedSlotItem.gid,
                     "num":1
                  });
               }
               else if(temp is Template_GoodWill)
               {
                  this.openPartnerPanel(2);
                  return;
               }
               break;
            case BagStateLib.PROVISIONAL_BAG:
               sendNotification(NoticeConst.CS_RECEIVEITEM,{
                  "itemID":this._currentSelectedSlotItem.item.item_id,
                  "gid":this._currentSelectedSlotItem.gid,
                  "type":1
               });
               break;
            default:
               clientTrace("don\'t have this state");
         }
      }
      
      private function checkItemMoveBetweenBags(param1:game.items.framework.items.Item, param2:int, param3:int) : void
      {
         if(MainData.getInstance().bagData.getBagByGridIndex(param2) == MainData.getInstance().bagData.getBagByGridIndex(param3))
         {
            sendNotification(NoticeConst.CS_MOVEITEM,{
               "srcgid":param2,
               "desgid":param3
            });
         }
         else
         {
            if(param2 >= MainData.getInstance().bagData.depotBag.firstGridIndex)
            {
               if(MainData.getInstance().bagData.userBag.checkBagIsFull([{
                  "itemTempId":param1.itemTemplateID,
                  "num":param1.item_num
               }]))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("bag.64"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
            }
            else if(MainData.getInstance().bagData.depotBag.checkBagIsFull([{
               "itemTempId":param1.itemTemplateID,
               "num":param1.item_num
            }]))
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.65"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            sendNotification(NoticeConst.CS_SWAPBAGDEPOT,param2);
         }
      }
      
      private function openChooseWindow(param1:Object, param2:String) : void
      {
         this._itemChoose = new ItemChooseWin();
         PopUpCenter.addPopUp(ItemChooseWin.NAME,this._itemChoose,true,true,{
            "data":param1,
            "func":this.okFun,
            "choose":param2
         });
      }
      
      public function okFun(param1:Object, param2:int) : void
      {
         sendNotification(NoticeConst.CS_USEITEM,{
            "itemID":param1.itemID,
            "gid":param1.gid,
            "num":1,
            "itemTemId":param2
         });
      }
      
      private function openPartnerPanel(param1:int = 0) : void
      {
         if(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step1))
         {
            sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_role_heroesPannel,ModuleParams.act_Open,param1));
         }
      }
      
      private function openLock_Handler(param1:Event) : void
      {
         var _loc2_:uint = uint(Slot(param1.currentTarget).slotItem.gid);
         var _loc3_:uint = MainData.getInstance().bagData.userBag.currentGrids + 1;
         var _loc4_:int = 0;
         while(_loc3_ <= _loc2_)
         {
            _loc4_ += _loc3_ - Environment.OPENGRID + 1;
            _loc3_++;
         }
         var _loc5_:int = _loc2_ - MainData.getInstance().bagData.userBag.currentGrids;
         var _loc6_:int = MainData.getInstance().bagData.userBag.numItems(Config.openSlotItem);
         var _loc7_:String = ItemManager.getInstance().getItemTemplate(String(Config.openSlotItem)).name;
         var _loc8_:OpenSlotWin = new OpenSlotWin();
         _loc8_.setData(_loc5_,_loc4_,_loc6_,_loc7_,this.confirmLock);
         PopUpCenter.addPopUp(OpenSlotWin.NAME,_loc8_,true,true);
      }
      
      private function confirmLock(param1:int, param2:int, param3:int) : void
      {
         var hasNum:int = 0;
         var item:IBasicInterface = null;
         var color:String = null;
         var tips:String = null;
         var type:int = param1;
         var cost:int = param2;
         var gridNum:int = param3;
         switch(type)
         {
            case OpenSlotWin.TYPE_GOLD:
               if(MainData.getInstance().userData.gold_num < cost)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("bag.35"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_OPENGRID,{
                  "grid":gridNum,
                  "needGold":cost
               });
               break;
            case OpenSlotWin.TYPE_ITEM:
               hasNum = MainData.getInstance().bagData.userBag.numItems(Config.openSlotItem);
               item = ItemManager.getInstance().getItemTemplate(Config.openSlotItem.toString());
               color = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(item.quality));
               if(hasNum == 0)
               {
                  tips = StringUtil.substitute(Globalization.getString("bag.57"),color,item.name);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":tips,
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               if(cost > MainData.getInstance().bagData.userBag.numItems(Config.openSlotItem))
               {
                  tips = StringUtil.substitute(Globalization.getString("bag.58"),hasNum,color,item.name,hasNum);
                  PopUpCenter.confirmWin(tips,function():void
                  {
                     sendNotification(NoticeConst.CS_OPENGRIDBYITEM,hasNum);
                  },null,0,true);
                  return;
               }
               sendNotification(NoticeConst.CS_OPENGRIDBYITEM,gridNum);
         }
      }
      
      private function confirmDeleteItem() : void
      {
      }
      
      private function clearTimeLimitItem(param1:game.items.framework.items.Item) : Boolean
      {
         var _loc2_:int = 0;
         if(param1 is TimeLimitItem && TimeLimitItem(param1).isDeadLine)
         {
            _loc2_ = MainData.getInstance().bagData.userBag.getItemGid(param1);
            MainData.getInstance().bagData.setGridItem(_loc2_,null);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("bag.77"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return true;
         }
         return false;
      }
   }
}

