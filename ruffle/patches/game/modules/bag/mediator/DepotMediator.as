package game.modules.bag.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.events.SlotEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.items.framework.items.TimeLimitItem;
   import game.items.framework.templates.Template_TimeLimit;
   import game.modules.bag.commond.BagCommond;
   import game.modules.bag.commond.OpenGrideCommand;
   import game.modules.bag.ui.DepotBagPanel;
   import game.modules.bag.ui.OpenSlotWin;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.Config;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.MouseTabButton;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class DepotMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.bag.mediator.DepotMediator";
      
      private var _currentSelectedSlotItem:SlotItem;
      
      private var _itemsDic:Vector.<Slot>;
      
      private var _selectedIndex:int;
      
      private var _totalNum:int = 0;
      
      private var _pageGroups:int = 1;
      
      public function DepotMediator(param1:Object = null)
      {
         super(NAME,param1);
         DepotBagPanel(param1).showHander = this.showHandler;
         DepotBagPanel(param1).closeHander = this.closeHandler;
         DepotBagPanel(param1).sortBtn.addEventListener(MouseEvent.CLICK,this.sortHandler);
         this._itemsDic = param1.slots;
         this._totalNum = 6 * 7;
         var _loc2_:uint = 0;
         while(_loc2_ < param1.bagList.length)
         {
            MouseTabButton(param1.bagList[_loc2_]).addEventListener(MouseEvent.CLICK,this.clickBagPage_Handler);
            _loc2_++;
         }
         param1.curPage.addEventListener(MouseEvent.CLICK,this.clickLeft_handler);
         param1.nextPage.addEventListener(MouseEvent.CLICK,this.clickRight_handler);
      }
      
      // VHT: mũi tên trái/phải chuyển sang trang đầu của nhóm 5 trang trước/sau.
      private function clickLeft_handler(param1:MouseEvent) : void
      {
         if(viewComponent.pageGroup <= 0)
         {
            return;
         }
         this.selectedIndex = (viewComponent.pageGroup - 1) * DepotBagPanel.PAGE_BUTTONS;
         this.freshDepotBagData(MainData.getInstance().bagData.depotBag);
      }
      
      private function clickRight_handler(param1:MouseEvent) : void
      {
         if(viewComponent.pageGroup + 1 >= this._pageGroups)
         {
            return;
         }
         this.selectedIndex = (viewComponent.pageGroup + 1) * DepotBagPanel.PAGE_BUTTONS;
         this.freshDepotBagData(MainData.getInstance().bagData.depotBag);
      }
      
      private function clickBagPage_Handler(param1:MouseEvent) : void
      {
         this.selectedIndex = viewComponent.pageGroup * DepotBagPanel.PAGE_BUTTONS + getViewComponent().bagList.indexOf(MouseTabButton(param1.currentTarget));
         this.freshDepotBagData(MainData.getInstance().bagData.depotBag);
      }
      
      // VHT: param1 là chỉ số trang từ 0 (0..19). Nút được chọn là param1 % 5 trong nhóm param1 / 5.
      private function set selectedIndex(param1:uint) : void
      {
         this._selectedIndex = param1;
         var _loc2_:int = int(param1 / DepotBagPanel.PAGE_BUTTONS);
         if(_loc2_ != viewComponent.pageGroup)
         {
            getViewComponent().setPageGroup(_loc2_);
         }
         var _loc3_:uint = 0;
         while(_loc3_ < getViewComponent().bagList.length)
         {
            MouseTabButton(getViewComponent().bagList[_loc3_]).isCheck = _loc3_ == param1 % DepotBagPanel.PAGE_BUTTONS;
            _loc3_++;
         }
      }
      
      private function get selectedIndex() : uint
      {
         return this._selectedIndex + 1;
      }
      
      // VHT: param1 = số trang cần hiện (trang cuối có ô khoá để mua thêm), tối đa maxGrids/42 trang (840 ô = 20).
      // Mỗi nhóm 5 trang; có hơn một nhóm thì hiện hai mũi tên, mũi tên ở đầu/cuối bị mờ.
      private function showBagPageButton(param1:uint) : void
      {
         var _loc2_:int = int(Math.ceil(MainData.getInstance().bagData.depotBag.maxGrids / this._totalNum));
         if(_loc2_ > 0 && param1 > _loc2_)
         {
            param1 = _loc2_;
         }
         if(param1 < 1)
         {
            param1 = 1;
         }
         var _loc3_:int = int(Math.ceil(param1 / DepotBagPanel.PAGE_BUTTONS));
         var _loc4_:int = int(viewComponent.pageGroup);
         this._pageGroups = _loc3_;
         viewComponent.curPage.visible = _loc3_ > 1;
         viewComponent.curPage.enabled = _loc3_ > 1 && _loc4_ > 0;
         viewComponent.nextPage.visible = _loc3_ > 1;
         viewComponent.nextPage.enabled = _loc3_ > 1 && _loc4_ < _loc3_ - 1;
         var _loc5_:int = 0;
         while(_loc5_ < viewComponent.bagList.length)
         {
            MouseTabButton(viewComponent.bagList[_loc5_]).visible = _loc4_ * DepotBagPanel.PAGE_BUTTONS + _loc5_ < param1;
            _loc5_++;
         }
      }
      
      private function sortHandler(param1:MouseEvent) : void
      {
         DepotBagPanel(viewComponent).sortBtn.enabled = false;
         sendNotification(NoticeConst.CS_ARRANGEDEPOT);
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().bagData.unBindSetter("currentGridItem",this.freshCurrentGrideData);
      }
      
      private function showHandler(param1:Object) : void
      {
         checkDataAvialable(this.depotAvailable_Handler);
         MainData.getInstance().bagData.bindSetter("currentGridItem",this.freshCurrentGrideData);
      }
      
      private function depotAvailable_Handler() : void
      {
         this.freshDepotBagData(MainData.getInstance().bagData.depotBag);
      }
      
      private function freshDepotBagData(param1:BagData) : void
      {
         var _loc4_:uint = 0;
         var _loc5_:IBasicInterface = null;
         var _loc6_:TimeLimitItem = null;
         if(param1.maxGrids == 0)
         {
            return;
         }
         this.showBagPageButton(Math.ceil((param1.currentGrids + 1) / this._totalNum));
         var _loc2_:uint = this._totalNum * (this.selectedIndex - 1);
         var _loc3_:uint = this._totalNum * this.selectedIndex;
         DepotBagPanel(viewComponent).capacityTxt.text = param1.listUsedGrids().length + "/" + param1.currentGrids;
         for(; _loc2_ < _loc3_; _loc2_++)
         {
            _loc4_ = _loc2_ % this._totalNum;
            if(_loc2_ < param1.currentGrids)
            {
               Slot(this._itemsDic[_loc4_]).clearInfo();
               Slot(this._itemsDic[_loc4_]).hasEventListener(MouseEvent.DOUBLE_CLICK) && Slot(this._itemsDic[_loc4_]).removeEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc4_]).addEventListener(DataEvent.DATA,this.moveItem_Handler);
               if(param1.getGridByIndex(_loc2_ + param1.firstGridIndex) == null)
               {
                  Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc2_ + param1.firstGridIndex),false,false);
               }
               else
               {
                  _loc5_ = param1.getGridByIndex(_loc2_ + param1.firstGridIndex).template as IBasicInterface;
                  if(_loc5_ is Template_TimeLimit)
                  {
                     _loc6_ = param1.getGridByIndex(_loc2_ + param1.firstGridIndex) as TimeLimitItem;
                     if(_loc6_.isDeadLine)
                     {
                        Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc2_ + param1.firstGridIndex),false,false);
                        continue;
                     }
                     Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(_loc6_,_loc5_,_loc2_ + param1.firstGridIndex));
                     Slot(this._itemsDic[_loc4_]).addTimeIcon();
                  }
                  else
                  {
                     Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(param1.getGridByIndex(_loc2_ + param1.firstGridIndex),_loc5_,_loc2_ + param1.firstGridIndex));
                  }
                  Slot(this._itemsDic[_loc4_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               }
            }
            else
            {
               Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null,_loc2_ + param1.firstGridIndex),false,false,false);
               Slot(this._itemsDic[_loc4_]).isLock = true;
               Slot(this._itemsDic[_loc4_]).isShowGlowEffect = false;
               Slot(this._itemsDic[_loc4_]).addEventListener(SlotEvent.OPEN_LOCK,this.openLock_Handler);
            }
         }
      }
      
      private function openLock_Handler(param1:Event) : void
      {
         var _loc2_:uint = Slot(param1.currentTarget).slotItem.gid - MainData.getInstance().bagData.depotBag.firstGridIndex + 1;
         var _loc3_:uint = MainData.getInstance().bagData.depotBag.currentGrids + 1;
         var _loc4_:int = 0;
         while(_loc3_ <= _loc2_)
         {
            // VHT: server tính giá ô thứ g = 4 + (g-1-300)*2 (BagConfig::DEPOT_BAG_UNLOCK_GID_START=300); gốc dùng Environment.DEPOTOPENGRID=6.
            _loc4_ += (_loc3_ - 300 - 1) * 2 + 4;
            _loc3_++;
         }
         var _loc5_:int = _loc2_ - MainData.getInstance().bagData.depotBag.currentGrids;
         var _loc6_:int = MainData.getInstance().bagData.userBag.numItems(Config.openDepotSlotItem);
         var _loc7_:String = ItemManager.getInstance().getItemTemplate(String(Config.openDepotSlotItem)).name;
         var _loc8_:OpenSlotWin = new OpenSlotWin();
         _loc8_.setData(_loc5_,_loc4_,_loc6_,_loc7_,this.confirmLock,2);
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
               sendNotification(NoticeConst.CS_OPENDEPOTGRID,{
                  "grid":gridNum,
                  "needGold":cost
               });
               break;
            case OpenSlotWin.TYPE_ITEM:
               hasNum = MainData.getInstance().bagData.userBag.numItems(Config.openDepotSlotItem);
               item = ItemManager.getInstance().getItemTemplate(Config.openDepotSlotItem.toString());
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
               if(cost > MainData.getInstance().bagData.userBag.numItems(Config.openDepotSlotItem))
               {
                  tips = StringUtil.substitute(Globalization.getString("bag.58"),hasNum,color,item.name,hasNum);
                  PopUpCenter.confirmWin(tips,function():void
                  {
                     sendNotification(NoticeConst.CS_OPENDEPOTGRIDBYITEM,hasNum);
                  },null,0,true);
                  return;
               }
               sendNotification(NoticeConst.CS_OPENDEPOTGRIDBYITEM,gridNum);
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
      
      private function dealDoubleClick_Handler(param1:MouseEvent) : void
      {
         this._currentSelectedSlotItem = SlotItem((param1.currentTarget as Slot).slotItem);
         if(this._currentSelectedSlotItem == null || this._currentSelectedSlotItem.item == null)
         {
            return;
         }
         var _loc2_:IBasicInterface = this._currentSelectedSlotItem.item.template;
         var _loc3_:int = MainData.getInstance().bagData.userBag.getFirstCanUseGrid();
         this.checkItemMoveBetweenBags(this._currentSelectedSlotItem.item,this._currentSelectedSlotItem.gid,_loc3_);
      }
      
      private function freshCurrentGrideData(param1:Array) : void
      {
         var _loc2_:Array = param1;
         if(_loc2_ == null)
         {
            return;
         }
         if(_loc2_.length == 0)
         {
            return;
         }
         var _loc3_:BagData = MainData.getInstance().bagData.depotBag;
         this.showBagPageButton(Math.ceil((_loc3_.currentGrids + 1) / this._totalNum));
         var _loc4_:int = int(_loc2_.length);
         var _loc5_:int = 0;
         while(_loc5_ < _loc4_)
         {
            if(_loc2_[_loc5_][0] >= MainData.getInstance().bagData.depotBag.firstGridIndex)
            {
               this.setItemInGrid(_loc2_[_loc5_][0],_loc2_[_loc5_][1]);
            }
            _loc5_++;
         }
         DepotBagPanel(viewComponent).capacityTxt.text = _loc3_.listUsedGrids().length + "/" + _loc3_.currentGrids;
      }
      
      private function setItemInGrid(param1:int, param2:game.items.framework.items.Item) : void
      {
         var _loc3_:int = param1;
         if(!this.itemIsInThisPage(_loc3_))
         {
            return;
         }
         var _loc4_:game.items.framework.items.Item = param2;
         var _loc5_:BagData = MainData.getInstance().bagData.depotBag;
         var _loc6_:IBasicInterface = _loc4_ ? _loc4_.template as IBasicInterface : null;
         var _loc7_:uint = _loc3_ - MainData.getInstance().bagData.depotBag.firstGridIndex - (this.selectedIndex - 1) * this._totalNum;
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
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         AppFacade.instance.registerMultiCommand(OpenGrideCommand,NoticeConst.CS_OPENDEPOTGRID,NoticeConst.CS_OPENDEPOTGRIDBYITEM);
         facade.registerCommand(NoticeConst.CS_ARRANGEDEPOT,BagCommond);
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_ARRANGEDEPOT);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_MOVEITEM,NoticeConst.SC_ARRANGEDEPOT];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc3_:int = 0;
         switch(param1.getName())
         {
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
            case NoticeConst.SC_ARRANGEDEPOT:
               DepotBagPanel(viewComponent).sortBtn.enabled = true;
         }
      }
      
      private function itemInThisBag(param1:int) : Boolean
      {
         if(param1 >= MainData.getInstance().bagData.depotBag.firstGridIndex)
         {
            return true;
         }
         return false;
      }
      
      private function itemIsInThisPage(param1:int) : Boolean
      {
         param1 -= MainData.getInstance().bagData.getBagByGridIndex(param1).firstGridIndex;
         return (this.selectedIndex - 1) * this._totalNum <= param1 && param1 < this.selectedIndex * this._totalNum;
      }
   }
}

