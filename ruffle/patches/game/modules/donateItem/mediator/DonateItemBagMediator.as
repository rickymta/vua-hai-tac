package game.modules.donateItem.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Mounts;
   import game.modules.bag.ui.BagStateLib;
   import game.modules.donateItem.manager.DonateItemManager;
   import game.modules.donateItem.win.DonateBagAlert;
   import game.modules.donateItem.win.DonateItemBagWin;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class DonateItemBagMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.donateItem.mediator.DonateItemBagMediator";
      
      private var _menu:Menu;
      
      private var _bagArr:Array;
      
      private var _selectedIndex:uint;
      
      private var _str:String;
      
      private var _itemsDic:Vector.<Slot>;
      
      private var _currentSelectedSlotItem:SlotItem;
      
      private var _win:DonateItemBagWin;
      
      private var _surplusNum:int;
      
      private var _curLevel:int;
      
      public function DonateItemBagMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._win = param1 as DonateItemBagWin;
         this._win.showHander = this.showHandler;
         this._itemsDic = this._win.slots;
         var _loc2_:int = int(this._win.bagList.length);
         var _loc3_:uint = 0;
         while(_loc3_ < _loc2_)
         {
            MouseTabButton(this._win.bagList[_loc3_]).addEventListener(MouseEvent.CLICK,this.clickBagPage_Handler);
            _loc3_++;
         }
         this._win.curPage.addEventListener(MouseEvent.CLICK,this.clickLeft_Handler);
         this._win.nextPage.addEventListener(MouseEvent.CLICK,this.clickRight_Handler);
      }
      
      public function showHandler(param1:Object) : void
      {
         this._win.x = 736;
         this._win.y = 140;
         this._str = param1.donateStr;
         this._surplusNum = param1.num;
         this._curLevel = param1.level;
         this.freshBagData();
      }
      
      private function clickBagPage_Handler(param1:MouseEvent) : void
      {
         // VHT: trang tuyệt đối = nhóm * 5 + vị trí nút.
         this._selectedIndex = this._win.pageGroup * DonateItemBagWin.PAGE_BUTTONS + this._win.bagList.indexOf(MouseTabButton(param1.currentTarget));
         this.freshUserBagData(this._bagArr);
      }
      
      // VHT: mũi tên chuyển nhóm trang, chọn trang đầu của nhóm mới.
      private function clickLeft_Handler(param1:MouseEvent) : void
      {
         if(this._win.pageGroup > 0)
         {
            this.gotoPageGroup(this._win.pageGroup - 1);
         }
      }
      
      private function clickRight_Handler(param1:MouseEvent) : void
      {
         if(this._win.pageGroup < this.pageGroupCount() - 1)
         {
            this.gotoPageGroup(this._win.pageGroup + 1);
         }
      }
      
      private function gotoPageGroup(param1:int) : void
      {
         this._win.setPageGroup(param1);
         this.selectedIndex = param1 * DonateItemBagWin.PAGE_BUTTONS;
         this.freshUserBagData(this._bagArr);
      }
      
      // VHT: số nhóm trang theo số món tặng được (tối thiểu 1 nhóm = 5 trang như bản gốc).
      private function pageGroupCount() : int
      {
         var _loc1_:int = BagStateLib.W * BagStateLib.H;
         var _loc2_:int = this._bagArr == null ? 0 : int(this._bagArr.length);
         var _loc3_:int = int(Math.ceil(_loc2_ / _loc1_));
         if(_loc3_ < DonateItemBagWin.PAGE_BUTTONS)
         {
            _loc3_ = DonateItemBagWin.PAGE_BUTTONS;
         }
         return int(Math.ceil(_loc3_ / DonateItemBagWin.PAGE_BUTTONS));
      }
      
      private function updatePageArrows() : void
      {
         var _loc1_:int = this.pageGroupCount();
         this._win.curPage.visible = _loc1_ > 1;
         this._win.nextPage.visible = _loc1_ > 1;
         this._win.curPage.enabled = this._win.pageGroup > 0;
         this._win.nextPage.enabled = this._win.pageGroup < _loc1_ - 1;
      }
      
      private function set selectedIndex(param1:uint) : void
      {
         this._selectedIndex = param1;
         var _loc2_:uint = 0;
         while(_loc2_ < DonateItemBagWin.PAGE_BUTTONS)
         {
            MouseTabButton(this._win.bagList[_loc2_]).isCheck = _loc2_ == param1 % DonateItemBagWin.PAGE_BUTTONS;
            _loc2_++;
         }
      }
      
      private function get selectedIndex() : uint
      {
         return this._selectedIndex + 1;
      }
      
      private function verdict(param1:Equipment) : Boolean
      {
         var _loc2_:Boolean = false;
         var _loc3_:String = this._str;
         var _loc4_:Array = _loc3_.split(",");
         _loc4_.forEach(this.setArr);
         switch(String(param1.quality))
         {
            case _loc4_[0][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[0][1]) ? false : true;
               break;
            case _loc4_[1][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[1][1]) ? false : true;
               break;
            case _loc4_[2][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[2][1]) ? false : true;
               break;
            case _loc4_[3][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[3][1]) ? false : true;
               break;
            case _loc4_[4][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[4][1]) ? false : true;
               break;
            case _loc4_[5][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[5][1]) ? false : true;
               break;
            case _loc4_[6][0]:
               _loc2_ = param1.reinforce_level > int(_loc4_[6][1]) ? false : true;
               break;
            default:
               return false;
         }
         return _loc2_;
      }
      
      private function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      private function freshUserBagData(param1:Array) : void
      {
         var _loc4_:uint = 0;
         param1.sort(this.userBagSort);
         var _loc2_:uint = this.selectedIndex * BagStateLib.W * BagStateLib.H;
         var _loc3_:uint = (this.selectedIndex - 1) * BagStateLib.W * BagStateLib.H;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = _loc3_ % (BagStateLib.W * BagStateLib.H);
            if(_loc3_ < param1.length)
            {
               Slot(this._itemsDic[_loc4_]).clearInfo();
               Slot(this._itemsDic[_loc4_]).hasEventListener(MouseEvent.DOUBLE_CLICK) && Slot(this._itemsDic[_loc4_]).removeEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc4_]).addEventListener(MouseEvent.DOUBLE_CLICK,this.dealDoubleClick_Handler);
               Slot(this._itemsDic[_loc4_]).setItem(param1[_loc3_]);
            }
            else
            {
               Slot(this._itemsDic[_loc4_]).setItem(this.getSlotItem(null,null),false,false,false);
            }
            _loc3_++;
         }
         this.updatePageArrows();
      }
      
      private function dealDoubleClick_Handler(param1:MouseEvent) : void
      {
         var _loc4_:DonateBagAlert = null;
         if(this._surplusNum <= 0)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.38"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc2_:Boolean = DonateItemManager.isMaxLevel(this._curLevel);
         if(_loc2_)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("AllBlue.53"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         var _loc3_:SlotItem = SlotItem(param1.currentTarget.slotItem);
         if(_loc3_.num == 1)
         {
            this.confirmSelect(_loc3_,_loc3_.num);
         }
         else
         {
            _loc4_ = new DonateBagAlert(_loc3_,null,this._surplusNum,true,this.confirmSelect);
            PopUpCenter.addPopUp(Guid.getUID(),_loc4_,true,true);
         }
      }
      
      private function confirmSelect(param1:SlotItem, param2:uint) : void
      {
         var _loc3_:Object = {
            "slotItem":param1,
            "num":param2
         };
         sendNotification(NoticeConst.SC_ALLBLUE_DONATE_SELECT_ITEM,_loc3_);
         var _loc4_:int = this._bagArr.indexOf(param1);
         this._bagArr[_loc4_].num -= param2;
         if(this._bagArr[_loc4_].num == 0)
         {
            this._bagArr.splice(_loc4_,1);
         }
         this.freshUserBagData(this._bagArr);
      }
      
      private function getSlotItem(param1:game.items.framework.items.Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.BAG_SLOT;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      public function userBagSort(param1:Object, param2:Object) : Number
      {
         if(param1.item.template.id > param2.item.template.id)
         {
            return 1;
         }
         if(param1.item.template.id == param2.item.template.id)
         {
            return 0;
         }
         return -1;
      }
      
      public function freshBagData() : void
      {
         var _loc2_:game.items.framework.items.Item = null;
         var _loc3_:* = undefined;
         var _loc4_:SlotItem = null;
         this._bagArr = [];
         var _loc1_:BagData = MainData.getInstance().bagData.userBag;
         for each(_loc2_ in _loc1_.listGridItems())
         {
            if(_loc2_.template is Template_BaseItem && _loc2_.template.allblueDonateScore != 0 || _loc2_.template is Template_Equipment && this.verdict(Equipment(_loc2_)) && Equipment(_loc2_).arm_enchanse.length == 0 && _loc2_.template.allblueDonateScore != 0 && Equipment(_loc2_).arm_enchanse.length < 1 || _loc2_.template is Template_Fish && _loc2_.template.allblueDonateScore != 0 || _loc2_.template is Template_DirectUse && _loc2_.template.allblueDonateScore != 0 || _loc2_.template is Template_Mounts && _loc2_.template.allblueDonateScore != 0)
            {
               _loc3_ = _loc2_.template;
               _loc4_ = this.getSlotItem(_loc2_,_loc3_);
               this._bagArr.push(_loc4_);
            }
         }
         this.freshUserBagData(this._bagArr);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:int = 0;
         var _loc4_:Object = null;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.DONATEDATA:
               _loc2_ = this._bagArr.indexOf(_loc3_.slotItem);
               this._bagArr[_loc2_].num -= _loc3_.num;
               if(this._bagArr[_loc2_].num == 0)
               {
                  this._bagArr.splice(_loc2_,1);
               }
               this.freshUserBagData(this._bagArr);
               break;
            case NoticeConst.DONATERETURN:
               _loc4_ = param1.getBody();
               _loc2_ = this._bagArr.indexOf(_loc4_.slotItem);
               if(_loc2_ == -1)
               {
                  _loc4_.slotItem.num = _loc4_.num;
                  this._bagArr.push(_loc4_.slotItem);
               }
               else
               {
                  this._bagArr[_loc2_].num += _loc4_.num;
               }
               this.freshUserBagData(this._bagArr);
               break;
            case NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM:
               this._surplusNum = _loc3_.surplusNum;
               this._curLevel = int(_loc3_.level);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.DONATEDATA,NoticeConst.DONATERETURN,NoticeConst.SC_ALLBLUE_DONATE_ITEM_NUM];
      }
   }
}

