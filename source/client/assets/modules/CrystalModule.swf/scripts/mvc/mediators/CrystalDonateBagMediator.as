package mvc.mediators
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.drag.DragSourceTypeLib;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Equipment;
   import game.modules.bag.ui.BagStateLib;
   import game.mvc.NoticeConst;
   import mmo.ui.control.menu.Menu;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.tab.MouseTabButton;
   import mvc.view.CrystalDonateBag;
   import org.puremvc.as3.interfaces.INotification;
   
   public class CrystalDonateBagMediator extends PirateMediator
   {
      
      public static const NAME:String = "CrystalDonateBagMediator";
      
      private var menu:Menu;
      
      private var bagArr:Array;
      
      private var _selectedIndex:uint;
      
      private var _str:String;
      
      private var _itemsDic:Vector.<Slot>;
      
      private var _currentSelectedSlotItem:SlotItem;
      
      public function CrystalDonateBagMediator(param1:Object = null)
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
            if(_loc2_.template is Template_Equipment && Equipment(_loc2_).gildlevel > 0)
            {
               _loc3_ = _loc2_.template;
               _loc4_ = this.getSlotItem(_loc2_,_loc3_);
               this.bagArr.push(_loc4_);
            }
         }
         this.freshUserBagData(this.bagArr);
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
         sendNotification(NoticeConst.CS_UPDATECRYSTALPANEL,Slot(param1.currentTarget).slotItem);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CS_UPDATEBAGINFO];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         switch(param1.getName())
         {
            case NoticeConst.CS_UPDATEBAGINFO:
               this.freshBagData();
         }
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.CRYSTAL_EQUIPPANEL;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      public function getView() : CrystalDonateBag
      {
         return this.viewComponent as CrystalDonateBag;
      }
   }
}

