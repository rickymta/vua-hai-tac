package game.modules.elementLevelUp.view.component
{
   import game.items.framework.items.ElementItem;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class ElementLevelUpSlot extends Slot
   {
      
      private var lvlTxt:Label;
      
      public function ElementLevelUpSlot(param1:UISkin = null)
      {
         super(param1);
         this.lvlTxt = new Label("Lv.5",TextFormatLib.format_0xFFED89_11px,[FilterLib.glow_0x272727],false);
         this.lvlTxt.autoSize = "right";
         this.lvlTxt.x = 0;
         this.lvlTxt.y = 28;
         this.lvlTxt.width = 48;
         this.lvlTxt.mouseEnabled = false;
         this.addChild(this.lvlTxt);
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.lvlTxt.text = "";
      }
      
      override public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
      {
         super.setItem(param1,param2,param3,param4,param5);
         if(param1 is SlotItem && SlotItem(param1).item != null)
         {
            this.lvlTxt.text = "Lv." + (SlotItem(param1).item as ElementItem).level;
         }
      }
   }
}

