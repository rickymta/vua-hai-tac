package game.data.group
{
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.ElementItem;
   import game.items.framework.items.Item;
   
   public class HeroElementList
   {
      
      public var element1:ElementItem;
      
      public var element2:ElementItem;
      
      public var element3:ElementItem;
      
      public var element4:ElementItem;
      
      public var element5:ElementItem;
      
      public var element6:ElementItem;
      
      public var element7:ElementItem;
      
      public var element8:ElementItem;
      
      public function HeroElementList()
      {
         super();
      }
      
      public function removeAll() : void
      {
         this.element1 = null;
         this.element2 = null;
         this.element3 = null;
         this.element4 = null;
         this.element5 = null;
         this.element6 = null;
         this.element7 = null;
         this.element8 = null;
      }
      
      public function getElementAt(param1:int) : Item
      {
         switch(param1)
         {
            case EquipmentsType.ELEMENT_1:
               return this.element1;
            case EquipmentsType.ELEMENT_2:
               return this.element2;
            case EquipmentsType.ELEMENT_3:
               return this.element3;
            case EquipmentsType.ELEMENT_4:
               return this.element4;
            case EquipmentsType.ELEMENT_5:
               return this.element5;
            case EquipmentsType.ELEMENT_6:
               return this.element6;
            case EquipmentsType.ELEMENT_7:
               return this.element7;
            case EquipmentsType.ELEMENT_8:
               return this.element8;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function setElementAt(param1:ElementItem, param2:int) : void
      {
         switch(param2)
         {
            case EquipmentsType.ELEMENT_1:
               this.element1 = param1;
               break;
            case EquipmentsType.ELEMENT_2:
               this.element2 = param1;
               break;
            case EquipmentsType.ELEMENT_3:
               this.element3 = param1;
               break;
            case EquipmentsType.ELEMENT_4:
               this.element4 = param1;
               break;
            case EquipmentsType.ELEMENT_5:
               this.element5 = param1;
               break;
            case EquipmentsType.ELEMENT_6:
               this.element6 = param1;
               break;
            case EquipmentsType.ELEMENT_7:
               this.element7 = param1;
               break;
            case EquipmentsType.ELEMENT_8:
               this.element8 = param1;
               break;
            default:
               throw new Error("错误的装备位");
         }
      }
      
      public function get hasElement() : Boolean
      {
         return this.element1 != null || this.element2 != null || this.element3 != null || this.element4 != null || this.element5 != null || this.element6 != null || this.element7 != null || this.element8 != null;
      }
      
      public function get elementList() : Array
      {
         var _loc1_:Array = [];
         this.element1 != null && _loc1_.push(this.element1);
         this.element2 != null && _loc1_.push(this.element2);
         this.element3 != null && _loc1_.push(this.element3);
         this.element4 != null && _loc1_.push(this.element4);
         this.element5 != null && _loc1_.push(this.element5);
         this.element6 != null && _loc1_.push(this.element6);
         this.element7 != null && _loc1_.push(this.element7);
         this.element8 != null && _loc1_.push(this.element8);
         return _loc1_;
      }
   }
}

