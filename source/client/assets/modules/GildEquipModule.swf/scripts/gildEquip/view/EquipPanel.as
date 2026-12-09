package gildEquip.view
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.events.PageNavigatorEvent;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import gildEquip.view.mc.EquipPanelMC;
   import mmo.ext.filter.FilterLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class EquipPanel extends UISprite implements IDropable
   {
      
      public static const OPENBAGDATA:String = "OPENBAGDATA";
      
      private var equipMC:EquipPanelMC;
      
      private var _heroID:int;
      
      private var _items:Array;
      
      private var _selectItem:int;
      
      public function EquipPanel()
      {
         super();
         this.equipMC = new EquipPanelMC();
         addChild(this.equipMC);
         this.equipMC.btn_bag.addEventListener(MouseEvent.CLICK,this.openBagHandler);
         this.equipMC.btn_page.addEventListener(PageNavigatorEvent.PAGE_CHANGE,this.changePageHandler);
      }
      
      public function get heroID() : int
      {
         return this._heroID;
      }
      
      private function changePageHandler(param1:PageNavigatorEvent) : void
      {
         this.freshData(this._items);
      }
      
      private function openBagHandler(param1:MouseEvent) : void
      {
         this._heroID && dispatchEvent(new Event(OPENBAGDATA));
      }
      
      public function setBagData(param1:Array) : void
      {
         this._items = param1;
         this.equipMC.title.text = Globalization.getString("Strengthen.62");
         this.equipMC.btn_page.visible = true;
         this.equipMC.btn_bag.isCheck = true;
         this.equipMC.btn_bag.buttonMode = false;
         this._selectItem = 0;
         this._heroID = 0;
         this.equipMC.btn_page.init(this.equipMC.btn_page.currentPage,Math.ceil(param1.length / 8));
         this.freshData(this._items);
      }
      
      private function freshData(param1:Array) : void
      {
         var _loc6_:SlotItem = null;
         var _loc7_:EquipSlot = null;
         var _loc8_:int = 0;
         var _loc2_:int = int(this.equipMC.btn_page.currentPage);
         var _loc3_:int = (_loc2_ - 1) * 8;
         var _loc4_:int = _loc2_ * 8;
         this.equipMC.box.clearAllChild(this.equipMC.box);
         var _loc5_:Array = ["star","redStar","purpleStar"];
         while(_loc3_ < _loc4_)
         {
            _loc6_ = new SlotItem();
            if(param1[_loc3_])
            {
               _loc7_ = new EquipSlot();
               _loc8_ = (Equipment(param1[_loc3_]).gildlevel - 1) / 10;
               _loc7_.addStar(_loc5_[_loc8_]);
               this.showIcon(_loc7_,Equipment(param1[_loc3_]));
               this.equipMC.box.addChild(_loc7_);
            }
            _loc3_++;
         }
      }
      
      public function setHeroData(param1:HeroData) : void
      {
         var _loc5_:Equipment = null;
         var _loc6_:EquipSlot = null;
         var _loc7_:int = 0;
         this._heroID = param1.hid;
         this.equipMC.title.text = Globalization.getString("Strengthen.51");
         this.equipMC.btn_page.visible = false;
         this.equipMC.btn_bag.isCheck = false;
         this.equipMC.btn_bag.buttonMode = true;
         this._selectItem = 0;
         this.equipMC.btn_page.init(1,1);
         this.equipMC.box.clearAllChild(this.equipMC.box);
         var _loc2_:Array = ["star","redStar","purpleStar"];
         var _loc3_:int = int(param1.equipsList.length);
         var _loc4_:uint = 0;
         while(_loc4_ < _loc3_)
         {
            _loc5_ = Equipment(param1.equipsList[_loc4_]);
            if(IEquipmentInterface(_loc5_.template).canGilding)
            {
               _loc6_ = new EquipSlot();
               _loc7_ = (_loc5_.gildlevel - 1) / 10;
               _loc6_.addStar(_loc2_[_loc7_]);
               this.showIcon(_loc6_,_loc5_);
               this.equipMC.box.addChild(_loc6_);
            }
            _loc4_++;
         }
         this._items = [];
      }
      
      private function showIcon(param1:EquipSlot, param2:Item) : void
      {
         var _loc3_:SlotItem = null;
         param1.txt_name.text = "";
         if(param2 == null)
         {
            return;
         }
         if(this._selectItem == param2.item_id)
         {
            param1.filters = [FilterLib.glow_inner_0xFF9900];
         }
         _loc3_ = new SlotItem();
         _loc3_.item = param2;
         param1.name = param2.item_id.toString();
         param1.setData(_loc3_);
         var _loc4_:int = int(Equipment(param2).gildlevel);
         param1.txt_name.text = param2.name;
         param1.txt_refore.text = "+" + _loc4_;
         param1.addEventListener(MouseEvent.CLICK,this.clickHandler);
      }
      
      public function freshEquipInfo(param1:Item) : void
      {
         var _loc2_:EquipSlot = this.equipMC.box.getChildByName(String(param1.item_id)) as EquipSlot;
         if(!_loc2_)
         {
            return;
         }
         var _loc3_:Array = ["star","redStar","purpleStar"];
         EquipSlot(_loc2_).txt_refore.text = "+" + Equipment(param1).gildlevel;
         EquipSlot(_loc2_).clearStar();
         var _loc4_:int = (Equipment(param1).gildlevel - 1) / 10;
         EquipSlot(_loc2_).addStar(_loc3_[_loc4_]);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc5_:BaseEvent = null;
         param1.stopImmediatePropagation();
         var _loc2_:EquipSlot = this.equipMC.box.getChildByName(this._selectItem.toString()) as EquipSlot;
         this._selectItem && _loc2_ && (_loc2_.filters = []);
         this._selectItem = int(param1.currentTarget.name);
         param1.currentTarget.filters = [FilterLib.glow_inner_0xFF9900];
         var _loc3_:EquipSlot = param1.currentTarget as EquipSlot;
         var _loc4_:SlotItem = SlotItem(_loc3_._slotItem);
         if((Boolean(_loc4_)) && Boolean(_loc4_.item))
         {
            _loc5_ = new BaseEvent("selectWeapon",_loc4_.item);
            dispatchEvent(_loc5_);
         }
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

