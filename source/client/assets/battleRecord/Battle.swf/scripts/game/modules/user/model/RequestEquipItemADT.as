package game.modules.user.model
{
   import game.items.framework.items.Item;
   
   public class RequestEquipItemADT
   {
      
      public var hid:uint;
      
      public var equipClass:uint;
      
      public var itemid:uint;
      
      public var item:Item;
      
      public function RequestEquipItemADT()
      {
         super();
      }
      
      public function dispose() : void
      {
         this.item = null;
      }
   }
}

