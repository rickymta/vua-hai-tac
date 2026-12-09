package game.data.group
{
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Item;
   import game.items.framework.items.TreasureItem;
   
   public class HeroTreasureList
   {
      
      public var treasure1:TreasureItem;
      
      public var treasure2:TreasureItem;
      
      public var treasure3:TreasureItem;
      
      public var treasure4:TreasureItem;
      
      public var treasure5:TreasureItem;
      
      public var treasure6:TreasureItem;
      
      public function HeroTreasureList()
      {
         super();
      }
      
      public function removeAll() : void
      {
         this.treasure1 = null;
         this.treasure2 = null;
         this.treasure3 = null;
         this.treasure4 = null;
         this.treasure5 = null;
         this.treasure6 = null;
      }
      
      public function getTreasureAt(param1:int) : Item
      {
         switch(param1)
         {
            case EquipmentsType.TREASURE_1:
               return this.treasure1;
            case EquipmentsType.TREASURE_2:
               return this.treasure2;
            case EquipmentsType.TREASURE_3:
               return this.treasure3;
            case EquipmentsType.TREASURE_4:
               return this.treasure4;
            case EquipmentsType.TREASURE_5:
               return this.treasure5;
            case EquipmentsType.TREASURE_6:
               return this.treasure6;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function setTreasureAt(param1:TreasureItem, param2:int) : void
      {
         switch(param2)
         {
            case EquipmentsType.TREASURE_1:
               this.treasure1 = param1;
               break;
            case EquipmentsType.TREASURE_2:
               this.treasure2 = param1;
               break;
            case EquipmentsType.TREASURE_3:
               this.treasure3 = param1;
               break;
            case EquipmentsType.TREASURE_4:
               this.treasure4 = param1;
               break;
            case EquipmentsType.TREASURE_5:
               this.treasure5 = param1;
               break;
            case EquipmentsType.TREASURE_6:
               this.treasure6 = param1;
               break;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function get hasTreasure() : Boolean
      {
         return this.treasure1 != null || this.treasure2 != null || this.treasure3 != null || this.treasure4 != null || this.treasure5 != null || this.treasure6 != null;
      }
      
      public function get treasuresList() : Array
      {
         var _loc1_:Array = [];
         this.treasure1 != null && _loc1_.push(this.treasure1);
         this.treasure2 != null && _loc1_.push(this.treasure2);
         this.treasure3 != null && _loc1_.push(this.treasure3);
         this.treasure4 != null && _loc1_.push(this.treasure4);
         this.treasure5 != null && _loc1_.push(this.treasure5);
         this.treasure6 != null && _loc1_.push(this.treasure6);
         return _loc1_;
      }
   }
}

