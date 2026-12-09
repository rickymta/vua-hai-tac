package blacksmith.ui.gemRefresh
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroData;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Gem;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class GemEquipmentList extends Sprite
   {
      
      public static const SELECT_EQUIP:String = "selectEquip";
      
      private var _hatSlot:Slot;
      
      private var _cloak:Slot;
      
      private var _cloth:Slot;
      
      private var _necklace:Slot;
      
      private var _equip:Slot;
      
      private var _ring:Slot;
      
      private var _book:Slot;
      
      private var _selectItemId:int;
      
      private var _heroData:HeroData;
      
      public function GemEquipmentList(param1:int)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg");
         _loc2_.setSize(114,param1);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("gemSmith.1"),TextFormatLib.format_0xebce82_12px);
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.x = 12;
         _loc3_.y = 3;
         _loc3_.width = 89;
         addChild(_loc3_);
         this._hatSlot = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._hatSlot.x = 7;
         this._hatSlot.y = 31;
         this.addChild(this._hatSlot);
         this._hatSlot.mouseChildren = false;
         this._cloak = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._cloak.x = 59;
         this._cloak.y = 31;
         this.addChild(this._cloak);
         this._cloak.mouseChildren = false;
         this._cloth = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._cloth.x = 59;
         this._cloth.y = 84;
         this.addChild(this._cloth);
         this._cloth.mouseChildren = false;
         this._necklace = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._necklace.x = 59;
         this._necklace.y = 243;
         this.addChild(this._necklace);
         this._necklace.mouseChildren = false;
         this._equip = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._equip.x = 59;
         this._equip.y = 137;
         this.addChild(this._equip);
         this._equip.mouseChildren = false;
         this._ring = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._ring.x = 7;
         this._ring.y = 243;
         this.addChild(this._ring);
         this._ring.mouseChildren = false;
         this._book = new Slot(UIManager.getUISkin("baoshiSlot"));
         this._book.x = 59;
         this._book.y = 190;
         this.addChild(this._book);
         this._book.mouseChildren = false;
      }
      
      private function showGem(param1:Slot, param2:Item, param3:Boolean) : void
      {
         var _loc4_:SlotItem = null;
         param1.clearInfo();
         if(param2 == null)
         {
            return;
         }
         _loc4_ = new SlotItem();
         _loc4_.item = param2;
         if(this._selectItemId == param2.item_id)
         {
            param1.select = true;
         }
         param1.setItem(_loc4_,false,param3,false);
         param1.isShowGlowEffect = false;
      }
      
      private function clearSelect() : void
      {
         if(this._selectItemId == 0)
         {
            return;
         }
         this._selectItemId = 0;
         this._hatSlot.select = false;
         this._cloak.select = false;
         this._cloth.select = false;
         this._necklace.select = false;
         this._equip.select = false;
         this._ring.select = false;
         this._book.select = false;
      }
      
      private function getEquipGemByType(param1:HeroData, param2:int) : Item
      {
         var _loc3_:Equipment = param1.getEquipmentAt(param2) as Equipment;
         if(!_loc3_)
         {
            return null;
         }
         var _loc4_:Vector.<Gem> = _loc3_.arm_enchanse as Vector.<Gem>;
         if(!_loc4_ || _loc4_.length == 0)
         {
            return null;
         }
         if(_loc4_[0].quality < 8)
         {
            return null;
         }
         return _loc4_[0];
      }
      
      public function setGemEquipmentsInfo(param1:HeroData) : void
      {
         this.clearSelect();
         this._heroData = param1;
         this.showGem(this._hatSlot,this.getEquipGemByType(param1,EquipmentsType.HAT),true);
         this.showGem(this._cloak,this.getEquipGemByType(param1,EquipmentsType.CLOAK),true);
         this.showGem(this._cloth,this.getEquipGemByType(param1,EquipmentsType.CLOTHES),true);
         this.showGem(this._necklace,this.getEquipGemByType(param1,EquipmentsType.NECKLACE),true);
         this.showGem(this._equip,this.getEquipGemByType(param1,EquipmentsType.WEAPON),true);
         this.showGem(this._ring,this.getEquipGemByType(param1,EquipmentsType.RING),true);
         this.showGem(this._book,this.getEquipGemByType(param1,EquipmentsType.BOOK),true);
      }
      
      public function clickDefaultGem() : void
      {
         if(this._hatSlot.slotItem)
         {
            this._hatSlot.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function set selectItemId(param1:int) : void
      {
         this._selectItemId = param1;
      }
   }
}

