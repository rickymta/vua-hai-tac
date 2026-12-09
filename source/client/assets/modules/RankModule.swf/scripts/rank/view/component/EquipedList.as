package rank.view.component
{
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Item;
   import game.items.framework.items.ItemFactory;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.EquipmentSlot;
   import mmo.ui.control.slot.FashionDressSlot;
   import mmo.ui.control.slot.SlotItem;
   
   public class EquipedList extends UISprite
   {
      
      private var hat:EquipmentSlot;
      
      private var mantle:EquipmentSlot;
      
      private var weapon:EquipmentSlot;
      
      private var cloth:EquipmentSlot;
      
      private var book:EquipmentSlot;
      
      private var ring:EquipmentSlot;
      
      private var necklace:EquipmentSlot;
      
      private var fashion:FashionDressSlot;
      
      private var _hasInit:Boolean;
      
      public function EquipedList()
      {
         super();
         this.addUI();
      }
      
      private function getSlotByIndex(param1:int) : EquipmentSlot
      {
         return this.getSlotByClass(param1);
      }
      
      private function getSlotByClass(param1:int) : EquipmentSlot
      {
         switch(param1)
         {
            case 0:
               return this.hat;
            case 1:
               return this.mantle;
            case 2:
               return this.cloth;
            case 3:
               return this.necklace;
            case 4:
               return this.weapon;
            case 5:
               return this.ring;
            case 6:
               return this.book;
            case 7:
               return this.fashion;
            default:
               return null;
         }
      }
      
      private function addUI() : void
      {
         if(!this._hasInit)
         {
            this._hasInit = true;
            if(!this.hat)
            {
               this.hat = new EquipmentSlot(5);
               this.hat.x = 0;
               this.hat.y = 0;
               this.addChild(this.hat);
            }
            if(!this.mantle)
            {
               this.mantle = new EquipmentSlot(6);
               this.mantle.x = 0;
               this.mantle.y = 60;
               this.addChild(this.mantle);
            }
            if(!this.cloth)
            {
               this.cloth = new EquipmentSlot(4);
               this.cloth.x = 0;
               this.cloth.y = 120;
               this.addChild(this.cloth);
            }
            if(!this.necklace)
            {
               this.necklace = new EquipmentSlot(7);
               this.necklace.x = 0;
               this.necklace.y = 180;
               this.addChild(this.necklace);
            }
            if(!this.weapon)
            {
               this.weapon = new EquipmentSlot(1);
               this.weapon.x = 210;
               this.weapon.y = 0;
               this.addChild(this.weapon);
            }
            if(!this.ring)
            {
               this.ring = new EquipmentSlot(2);
               this.ring.x = 210;
               this.ring.y = 60;
               this.addChild(this.ring);
            }
            if(!this.book)
            {
               this.book = new EquipmentSlot(3);
               this.book.x = 210;
               this.book.y = 120;
               this.addChild(this.book);
            }
            if(!this.fashion)
            {
               this.fashion = new FashionDressSlot(EquipmentsType.DRESS);
               this.fashion.x = 210;
               this.fashion.y = 180;
               this.addChild(this.fashion);
            }
         }
         this.refreshEquip();
      }
      
      private function setEquip(param1:EquipmentSlot, param2:Item) : void
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = param2;
         param1.setItem(_loc3_,true,false,false);
      }
      
      private function refreshEquip() : void
      {
         this.setEquip(this.hat,null);
         this.setEquip(this.mantle,null);
         this.setEquip(this.cloth,null);
         this.setEquip(this.necklace,null);
         this.setEquip(this.weapon,null);
         this.setEquip(this.ring,null);
         this.setEquip(this.book,null);
         this.setEquip(this.fashion,null);
      }
      
      public function setHeroData(param1:Object, param2:Object = null) : void
      {
         this.setEquip(this.hat,ItemFactory.creatItem(param1[this.hat.equipClass],false,false));
         this.setEquip(this.mantle,ItemFactory.creatItem(param1[this.mantle.equipClass],false,false));
         this.setEquip(this.cloth,ItemFactory.creatItem(param1[this.cloth.equipClass],false,false));
         this.setEquip(this.necklace,ItemFactory.creatItem(param1[this.necklace.equipClass],false,false));
         this.setEquip(this.weapon,ItemFactory.creatItem(param1[this.weapon.equipClass],false,false));
         this.setEquip(this.ring,ItemFactory.creatItem(param1[this.ring.equipClass],false,false));
         this.setEquip(this.book,ItemFactory.creatItem(param1[this.book.equipClass],false,false));
         if(param2)
         {
            this.setEquip(this.fashion,ItemFactory.creatItem(param2[1],false,false));
         }
         else
         {
            this.setEquip(this.fashion,null);
         }
      }
   }
}

