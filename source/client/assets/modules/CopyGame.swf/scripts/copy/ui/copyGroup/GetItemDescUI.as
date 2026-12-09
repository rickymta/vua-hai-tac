package copy.ui.copyGroup
{
   import flash.display.Sprite;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   
   public class GetItemDescUI extends Sprite
   {
      
      public var itemSlot:Slot;
      
      public var itemDropDesc:Label;
      
      public function GetItemDescUI()
      {
         super();
         this.itemSlot = new Slot();
         this.addChild(this.itemSlot);
         this.itemDropDesc = new Label("",TextFormatLib.format_0xFFF5CE_12px);
         this.itemDropDesc.y = this.itemSlot.height;
         this.addChild(this.itemDropDesc);
      }
      
      public function updateDescLocation() : void
      {
         var _loc1_:int = this.itemSlot.width - this.itemDropDesc.width;
         this.itemDropDesc.x = this.itemSlot.x + int(_loc1_ / 2);
      }
   }
}

