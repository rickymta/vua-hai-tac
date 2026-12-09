package DonatePanel.mediator
{
   import DonatePanel.view.DonateAlert;
   import DonatePanel.view.DonateBag;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_CardItem;
   import game.items.framework.templates.Template_Demon;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Equipment;
   import game.items.framework.templates.Template_Fish;
   import game.items.framework.templates.Template_Gem;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_PetEgg;
   import game.modules.bag.ui.BagStateLib;
   import game.mvc.NoticeConst;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.MouseTabButton;
   import mmo.utils.Guid;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DonateBagMediator extends PirateMediator
   {
      
      public static const NAME:String = "DonateBagMediator";
      
      private var menu:Menu;
      
      private var bagArr:Array;
      
      private var _selectedIndex:uint;
      
      private var _str:String;
      
      private var _itemsDic:Vector.<Slot>;
      
      private var _currentSelectedSlotItem:SlotItem;
      
      public function DonateBagMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.getView().showHander = this.show;
         this._itemsDic = this.getView().slots;
         var _loc2_:uint = 0;
         while(_loc2_ < param1.bagList.length)
         {
            MouseTabButton(param1.bagList[_loc2_]).addEventListener(MouseEvent.CLICK,this.clickBagPage_Handler);
            _loc2_++;
         }
      }
      
      private function clickBagPage_Handler(param1:MouseEvent) : void
      {
         this.selectedIndex = this.getView().bagList.indexOf(MouseTabButton(param1.currentTarget));
         this.freshUserBagData(this.bagArr);
      }
      
      private function set selectedIndex(param1:uint) : void
      {
         this._selectedIndex = param1;
         var _loc2_:uint = 0;
         while(_loc2_ < 5)
         {
            MouseTabButton(this.getView().bagList[_loc2_]).isCheck = false;
            _loc2_++;
         }
         MouseTabButton(this.getView().bagList[param1]).isCheck = true;
      }
      
      private function get selectedIndex() : uint
      {
         return this._selectedIndex + 1;
      }
      
      public function show(param1:Object) : void
      {
         this.getView().x = 736;
         this.getView().y = 140;
         this._str = String(param1);
         this.freshBagData();
      }
      
      public function freshBagData() : void
      {
         var _loc2_:Item = null;
         var _loc3_:* = undefined;
         var _loc4_:SlotItem = null;
         this.bagArr = [];
         var _loc1_:BagData = MainData.getInstance().bagData.userBag;
         for each(_loc2_ in _loc1_.listGridItems())
         {
            if(_loc2_.template is Template_BaseItem && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_GoodWill && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_Equipment && this.verdict(Equipment(_loc2_)) && _loc2_.template.daimonappleDonation != 0 && Equipment(_loc2_).arm_enchanse.length < 1 || _loc2_.template is Template_Fish && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_Gem && Gem(_loc2_).level < 2 && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_DirectUse && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_PetEgg && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_CardItem && _loc2_.template.daimonappleDonation != 0 || _loc2_.template is Template_Demon && _loc2_.template.daimonappleDonation != 0)
            {
               _loc3_ = _loc2_.template;
               _loc4_ = this.getSlotItem(_loc2_,_loc3_);
               this.bagArr.push(_loc4_);
            }
         }
         this.freshUserBagData(this.bagArr);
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
      
      private function dealDoubleClick_Handler(param1:MouseEvent) : void
      {
         var _loc3_:DonateAlert = null;
         var _loc2_:SlotItem = SlotItem(param1.currentTarget.slotItem);
         if(_loc2_.num == 1)
         {
            this.confirmSell(_loc2_,_loc2_.num);
         }
         else
         {
            _loc3_ = new DonateAlert(_loc2_,null,true,this.confirmSell);
            PopUpCenter.addPopUp(Guid.getUID(),_loc3_,true,true);
         }
      }
      
      private function confirmSell(param1:SlotItem, param2:uint) : void
      {
         var _loc3_:Object = {
            "slotItem":param1,
            "num":param2
         };
         sendNotification(NoticeConst.DONATEPANEL,_loc3_);
         var _loc4_:int = this.bagArr.indexOf(param1);
         this.bagArr[_loc4_].num -= param2;
         if(this.bagArr[_loc4_].num == 0)
         {
            this.bagArr.splice(_loc4_,1);
         }
         this.freshUserBagData(this.bagArr);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.DONATEDATA,NoticeConst.DONATERETURN];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.DONATEDATA:
               _loc2_ = param1.getBody();
               _loc3_ = this.bagArr.indexOf(_loc2_.slotItem);
               this.bagArr[_loc3_].num -= _loc2_.num;
               if(this.bagArr[_loc3_].num == 0)
               {
                  this.bagArr.splice(_loc3_,1);
               }
               this.freshUserBagData(this.bagArr);
               break;
            case NoticeConst.DONATERETURN:
               _loc4_ = param1.getBody();
               _loc3_ = this.bagArr.indexOf(_loc4_.slotItem);
               if(_loc3_ == -1)
               {
                  _loc4_.slotItem.num = _loc4_.num;
                  this.bagArr.push(_loc4_.slotItem);
               }
               else
               {
                  this.bagArr[_loc3_].num += _loc4_.num;
               }
               this.freshUserBagData(this.bagArr);
         }
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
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
      
      public function getView() : DonateBag
      {
         return this.viewComponent as DonateBag;
      }
   }
}

