package strengthen.mvc.view
{
   import flash.events.MouseEvent;
   import game.data.ship.ShipData;
   import game.items.framework.items.Item;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import strengthen.events.SelectWeaponEvent;
   import strengthen.mc.SailBoatMC;
   import util.Globalization;
   
   public class SailBoatEquip extends UISprite
   {
      
      public static const SELECTBOATEQUIP:String = "selectBoatEquip";
      
      private var sailBoat:SailBoatMC;
      
      public function SailBoatEquip()
      {
         super();
         this.sailBoat = new SailBoatMC();
         addChild(this.sailBoat);
         this.sailBoat.title.text = Globalization.zhuchuangzhuangbeilan;
         this.sailBoat.label_bow.text = Globalization.chuangshouxiang;
         this.sailBoat.label_deck.text = Globalization.jiaban;
         this.sailBoat.label_sailing.text = Globalization.fengfan;
         this.sailBoat.label_gun.text = Globalization.huopao;
         this.sailBoat.label_ship.text = Globalization.chuanxian;
         this.sailBoat.slot_bow.addEventListener(MouseEvent.CLICK,this.selectBoatEquip_Handler);
         this.sailBoat.slot_deck.addEventListener(MouseEvent.CLICK,this.selectBoatEquip_Handler);
         this.sailBoat.slot_sailing.addEventListener(MouseEvent.CLICK,this.selectBoatEquip_Handler);
         this.sailBoat.slot_gun.addEventListener(MouseEvent.CLICK,this.selectBoatEquip_Handler);
         this.sailBoat.slot_ship.addEventListener(MouseEvent.CLICK,this.selectBoatEquip_Handler);
      }
      
      private function selectBoatEquip_Handler(param1:MouseEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:Slot = param1.currentTarget as Slot;
         if(_loc2_.slotItem as SlotItem == null)
         {
            return;
         }
         var _loc3_:Item = (_loc2_.slotItem as SlotItem).item;
         var _loc4_:SelectWeaponEvent = new SelectWeaponEvent(SelectWeaponEvent.SELECT_WEAPON);
         _loc4_.item = _loc3_;
         dispatchEvent(_loc4_);
      }
      
      public function setData(param1:ShipData) : void
      {
         this.clearInfo();
         this.sailBoat.label_bow.visible = Boolean(param1.figurehead_item_id != 0);
         this.showIcon(this.sailBoat.slot_bow,param1.getShipEquipByEquipID(param1.figurehead_item_id));
         this.sailBoat.label_deck.visible = Boolean(param1.armour_item_id != 0);
         this.showIcon(this.sailBoat.slot_deck,param1.getShipEquipByEquipID(param1.armour_item_id));
         this.sailBoat.label_sailing.visible = Boolean(param1.sails_item_id != 0);
         this.showIcon(this.sailBoat.slot_sailing,param1.getShipEquipByEquipID(param1.sails_item_id));
         this.sailBoat.label_gun.visible = Boolean(param1.cannon_item_id != 0);
         this.showIcon(this.sailBoat.slot_gun,param1.getShipEquipByEquipID(param1.cannon_item_id));
         this.sailBoat.label_ship.visible = Boolean(param1.wallpiece_item_id != 0);
         this.showIcon(this.sailBoat.slot_ship,param1.getShipEquipByEquipID(param1.wallpiece_item_id));
      }
      
      private function clearInfo() : void
      {
         this.sailBoat.label_bow.visible = false;
         this.sailBoat.label_deck.visible = false;
         this.sailBoat.label_sailing.visible = false;
         this.sailBoat.label_gun.visible = false;
         this.sailBoat.label_ship.visible = false;
         this.sailBoat.slot_bow.clearInfo();
         this.sailBoat.slot_deck.clearInfo();
         this.sailBoat.slot_gun.clearInfo();
         this.sailBoat.slot_sailing.clearInfo();
         this.sailBoat.slot_ship.clearInfo();
      }
      
      private function showIcon(param1:Slot, param2:Item) : void
      {
         param1.clearInfo();
         if(param2 == null)
         {
            return;
         }
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param2;
         _loc3_.num = param2.item_num;
         param1.setItem(_loc3_,false,false);
      }
      
      private function createSlotItem(param1:Item) : IBaseSlotItem
      {
         var _loc2_:SlotItem = new SlotItem();
         _loc2_.item = param1;
         _loc2_.num = param1.item_num;
         return _loc2_;
      }
   }
}

