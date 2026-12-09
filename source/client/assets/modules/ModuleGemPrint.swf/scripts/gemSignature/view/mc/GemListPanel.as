package gemSignature.view.mc
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.PageNavigatorEvent;
   import game.items.framework.interfaces.IDevilFruitInterface;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.items.framework.templates.Template_Gem;
   import gemSignature.event.SelectWeaponEvent;
   import gemSignature.manager.GemPrintManager;
   import gemSignature.view.component.EquipSlot;
   import gemSignature.view.component.GemListPanelMC;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class GemListPanel extends UISprite implements IDropable
   {
      
      public var gemListMC:GemListPanelMC;
      
      private var _heroID:int;
      
      private var _items:Array;
      
      private var _selectItem:int;
      
      private var _selectIndex:int;
      
      public var slectHero:int;
      
      private var selectSlot:Slot;
      
      private var positionOnHero:int;
      
      private var flag:Boolean;
      
      public function GemListPanel()
      {
         super();
         this.gemListMC = new GemListPanelMC();
         this.addChild(this.gemListMC);
         this.gemListMC.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.gemListMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      public function get heroID() : int
      {
         return this._heroID;
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.HEROES_PANEL_FRUIT_INLAY;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._items);
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         this._heroID && dispatchEvent(new Event(GemPrintManager.OPEN_BAG_DATA));
      }
      
      private function showIcon(param1:EquipSlot, param2:Item, param3:int = 0) : void
      {
         var _loc4_:SlotItem = null;
         param1.txt_name.text = "";
         if(param2 == null)
         {
            return;
         }
         if(this._selectItem == param2.item_id)
         {
            param1.filters = [FilterLib.glow_inner_0xFF9900];
         }
         _loc4_ = new SlotItem();
         _loc4_.item = param2;
         param1.name = param2.item_id.toString();
         param1.setData(_loc4_);
         param1.txt_name.text = param2.name;
         param1.txt_refore.text = "+" + Gem(param2).printLv;
         param1.addEventListener(MouseEvent.CLICK,this.itemClickHandler);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc5_:SlotItem = null;
         var _loc6_:EquipSlot = null;
         var _loc2_:int = int(this.gemListMC.btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * 8;
         var _loc4_:int = _loc2_ * 8;
         this.gemListMC.box.clearAllChild(this.gemListMC.box);
         while(_loc3_ < _loc4_)
         {
            _loc5_ = new SlotItem();
            if(param1[_loc3_])
            {
               _loc6_ = new EquipSlot();
               this.showIcon(_loc6_,Gem(param1[_loc3_]));
               this.gemListMC.box.addChild(_loc6_);
            }
            _loc3_++;
         }
      }
      
      private function itemClickHandler(param1:MouseEvent) : void
      {
         var _loc5_:SelectWeaponEvent = null;
         param1.stopImmediatePropagation();
         var _loc2_:EquipSlot = this.gemListMC.box.getChildByName(this._selectItem.toString()) as EquipSlot;
         this._selectItem && _loc2_ && (_loc2_.filters = []);
         this._selectItem = int(param1.currentTarget.name);
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         var _loc3_:EquipSlot = param1.currentTarget as EquipSlot;
         var _loc4_:SlotItem = SlotItem(_loc3_._slotItem);
         if((Boolean(_loc4_)) && Boolean(_loc4_.item))
         {
            _loc5_ = new SelectWeaponEvent(SelectWeaponEvent.SELECT_WEAPON);
            _loc5_.item = _loc4_.item;
            dispatchEvent(_loc5_);
         }
      }
      
      public function setHeroData(param1:HeroData, param2:int = 0, param3:int = 0) : void
      {
         var _loc6_:Equipment = null;
         var _loc7_:EquipSlot = null;
         var _loc8_:Gem = null;
         var _loc9_:Template_Gem = null;
         this._heroID = param1.hid;
         this.gemListMC.btn_page.visible = false;
         this.gemListMC.btn_bag.isCheck = false;
         this.gemListMC.btn_bag.buttonMode = true;
         this._selectItem = 0;
         this.gemListMC.btn_page.init(1,1);
         this.gemListMC.box.clearAllChild(this.gemListMC.box);
         var _loc4_:int = int(param1.equipsList.length);
         var _loc5_:uint = 0;
         while(_loc5_ < _loc4_)
         {
            _loc6_ = Equipment(param1.equipsList[_loc5_]);
            _loc7_ = new EquipSlot();
            if(_loc6_.arm_enchanse.length != 0)
            {
               _loc8_ = _loc6_.arm_enchanse[0];
               _loc9_ = _loc8_.template as Template_Gem;
               if(_loc9_.imprintLevel != "")
               {
                  this.showIcon(_loc7_,_loc8_,param1.hid);
                  this.gemListMC.box.addChild(_loc7_);
               }
            }
            _loc5_++;
         }
         this._items = [];
      }
      
      public function setBagData(param1:Array, param2:int = 0) : void
      {
         this._items = param1;
         this._selectIndex = param2;
         this.gemListMC.btn_page.visible = true;
         this.gemListMC.btn_bag.isCheck = true;
         this.gemListMC.btn_bag.buttonMode = false;
         this._selectItem = 0;
         this._heroID = 0;
         this.gemListMC.btn_page.init(this.gemListMC.btn_page.currentPage,Math.ceil(param1.length / 8));
         this.freshData(this._items);
      }
      
      public function changeTab(param1:int, param2:int) : void
      {
         var nameStr:String = null;
         var index:int = param1;
         var vip:int = param2;
         this.gemListMC.visible = true;
         if(index == 1)
         {
            nameStr = Globalization.getString("Strengthen.98");
         }
         else if(index == 2)
         {
            nameStr = Globalization.getString("Strengthen.104");
         }
         else if(index == 5)
         {
            nameStr = Globalization.getString("Strengthen.137");
         }
         else
         {
            nameStr = Globalization.getString("Strengthen.51");
         }
         this.gemListMC.title.text = nameStr;
         this._heroID && this.setHeroData(MainData.getInstance().groupData.getHeroDataByHeroID(this._heroID),index);
         this.gemListMC.notice.visible = Boolean(index == 3);
         this._selectIndex = index;
         if(this._heroID != 0)
         {
            return;
         }
         if(index == 1)
         {
            this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is ITreasureInterface;
            }),index);
         }
         else if(index == 2)
         {
            this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IDressInterface;
            }),index);
         }
         else if(index == 5)
         {
            this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IDevilFruitInterface;
            }),index);
         }
         else
         {
            this.setBagData(MainData.getInstance().bagData.userBag.getItemsByCondition(function conditionFun(param1:Item):Boolean
            {
               return param1.template is IEquipmentInterface;
            }),index);
         }
      }
      
      public function freshEquipInfo(param1:Item, param2:int = 0) : void
      {
         var _loc3_:EquipSlot = this.gemListMC.box.getChildByName(String(param1.item_id)) as EquipSlot;
         if(!_loc3_)
         {
            return;
         }
         EquipSlot(_loc3_).txt_refore.text = "+" + Gem(param1).printLv;
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

