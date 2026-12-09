package blacksmith.ui
{
   import blacksmith.mc.EquipPanelMC;
   import flash.display.Sprite;
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.events.SlotEvent;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Item;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class EquipmentList extends Sprite
   {
      
      public static const SELECT_EQUIP:String = "selectEquip";
      
      private var equipMC:EquipPanelMC;
      
      private var _itemID:int;
      
      public function EquipmentList()
      {
         super();
         this.equipMC = new EquipPanelMC();
         this.equipMC.title.text = Globalization.getString("blackSmith.19");
         addChild(this.equipMC);
      }
      
      public function setEquipmentsInfo(param1:HeroData, param2:Boolean = true, param3:Boolean = false) : void
      {
         this.clearSelect();
         this.showIcon(this.equipMC.hat,param1.getEquipmentAt(EquipmentsType.HAT),param2,param3);
         this.showIcon(this.equipMC.cloak,param1.getEquipmentAt(EquipmentsType.CLOAK),param2,param3);
         this.showIcon(this.equipMC.equip,param1.getEquipmentAt(EquipmentsType.WEAPON),param2,param3);
         this.showIcon(this.equipMC.cloth,param1.getEquipmentAt(EquipmentsType.CLOTHES),param2,param3);
         this.showIcon(this.equipMC.book,param1.getEquipmentAt(EquipmentsType.BOOK),param2,param3);
         this.showIcon(this.equipMC.ring,param1.getEquipmentAt(EquipmentsType.RING),param2,param3);
         this.showIcon(this.equipMC.necklace,param1.getEquipmentAt(EquipmentsType.NECKLACE),param2,param3);
      }
      
      public function clickDefaultEquip() : void
      {
         this.equipMC.hat.slotItem && this.equipMC.hat.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
      }
      
      private function showIcon(param1:Slot, param2:Item, param3:Boolean, param4:Boolean) : void
      {
         var _loc5_:SlotItem = null;
         param1.clearInfo();
         if(param2 == null)
         {
            return;
         }
         _loc5_ = new SlotItem();
         _loc5_.item = param2;
         if(this._itemID == param2.item_id)
         {
            param1.select = true;
         }
         param1.setItem(_loc5_,false,param3,false);
         param1.isShowGlowEffect = false;
         param4 && param1.addEventListener(SlotEvent.DOCLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:Event) : void
      {
         param1.stopImmediatePropagation();
         this.clearSelect();
         this._itemID = SlotItem((param1.currentTarget as Slot).slotItem).item.item_id;
         (param1.currentTarget as Slot).select = true;
         dispatchEvent(new DataEvent(SELECT_EQUIP,false,false,this._itemID.toString()));
      }
      
      public function clearSelect() : void
      {
         if(this._itemID == 0)
         {
            return;
         }
         this._itemID = 0;
         this.equipMC.hat.select = false;
         this.equipMC.cloak.select = false;
         this.equipMC.equip.select = false;
         this.equipMC.cloth.select = false;
         this.equipMC.book.select = false;
         this.equipMC.ring.select = false;
         this.equipMC.necklace.select = false;
      }
      
      public function set itemID(param1:int) : void
      {
         this._itemID = param1;
      }
   }
}

