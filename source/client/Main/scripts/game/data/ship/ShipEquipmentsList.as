package game.data.ship
{
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.ShipEquipment;
   
   public class ShipEquipmentsList
   {
      
      private var shipPrimeMinister:ShipEquipment;
      
      private var shipArmor:ShipEquipment;
      
      private var shipCannon:ShipEquipment;
      
      private var shipBoard:ShipEquipment;
      
      private var shipSails:ShipEquipment;
      
      public function ShipEquipmentsList()
      {
         super();
      }
      
      public function getEquipmenAt(param1:int) : ShipEquipment
      {
         switch(param1)
         {
            case EquipmentsType.SHIP_ARMOUR:
               return this.shipArmor;
            case EquipmentsType.SHIP_CANNON:
               return this.shipCannon;
            case EquipmentsType.SHIP_FIGUREHEAD:
               return this.shipPrimeMinister;
            case EquipmentsType.SHIP_SAILS:
               return this.shipSails;
            case EquipmentsType.SHIP_WALLPIECE:
               return this.shipBoard;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function setEquipmentAt(param1:ShipEquipment, param2:int) : void
      {
         switch(param2)
         {
            case EquipmentsType.SHIP_ARMOUR:
               this.shipArmor = param1;
               break;
            case EquipmentsType.SHIP_CANNON:
               this.shipCannon = param1;
               break;
            case EquipmentsType.SHIP_FIGUREHEAD:
               this.shipPrimeMinister = param1;
               break;
            case EquipmentsType.SHIP_SAILS:
               this.shipSails = param1;
               break;
            case EquipmentsType.SHIP_WALLPIECE:
               this.shipBoard = param1;
               break;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function get hasEquip() : Boolean
      {
         return this.shipArmor != null || this.shipCannon != null || this.shipPrimeMinister != null || this.shipSails != null || this.shipBoard != null;
      }
      
      public function get equipsList() : Array
      {
         var _loc1_:Array = [];
         this.shipArmor != null && _loc1_.push(this.shipArmor);
         this.shipCannon != null && _loc1_.push(this.shipCannon);
         this.shipPrimeMinister != null && _loc1_.push(this.shipPrimeMinister);
         this.shipSails != null && _loc1_.push(this.shipSails);
         this.shipBoard != null && _loc1_.push(this.shipBoard);
         return _loc1_;
      }
   }
}

