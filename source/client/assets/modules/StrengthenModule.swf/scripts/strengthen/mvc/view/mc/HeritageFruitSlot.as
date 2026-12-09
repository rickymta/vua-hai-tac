package strengthen.mvc.view.mc
{
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.templates.Template_DevilFruit;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class HeritageFruitSlot extends Slot
   {
      
      public static const SET_HERITAGE_QUEIP:String = "setHeritageQueip";
      
      private var label_itemName:Label;
      
      private var label_force_lv:Label;
      
      public function HeritageFruitSlot(param1:UISkin = null)
      {
         super(param1);
         this.label_itemName = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.label_itemName.autoSize = "center";
         this.label_itemName.y = -22;
         this.label_itemName.x = -6;
         this.label_itemName.width = 60;
         var _loc2_:UISkin = UIManager.getUISkin("hammer");
         _loc2_.y = 50;
         addChild(_loc2_);
         this.label_force_lv = new Label("",TextFormatLib.format_0x00FF00_12px,[FilterLib.glow_0x272727]);
         this.label_force_lv.y = 49;
         this.label_force_lv.x = 22;
         addChild(this.label_itemName);
         addChild(this.label_force_lv);
         buttonMode = false;
         _itemSp.buttonMode = true;
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:int = 0;
         switch(param1)
         {
            case DragManager.DROP:
               if(!(param2.sourceSp is HeritageEquipSlot))
               {
                  _loc4_ = param2.data as SlotItem;
                  if(_loc4_)
                  {
                     dispatchEvent(new BaseEvent(HeritageFruitSlot.SET_HERITAGE_QUEIP,_loc4_));
                  }
                  else
                  {
                     _loc4_ = param2.data.slotItem as SlotItem;
                     _loc5_ = int(param2.data.hid);
                     dispatchEvent(new BaseEvent(HeritageFruitSlot.SET_HERITAGE_QUEIP,{
                        "item":_loc4_,
                        "hid":_loc5_
                     }));
                  }
                  param2.sourceSp.dragOver();
               }
               param2.dragOver();
         }
      }
      
      override public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
      {
         super.setItem(param1,param2,param3,param4,param5);
         if(param1 is SlotItem)
         {
            this.label_itemName.text = SlotItem(param1).item.name;
            if(DevilFruit(SlotItem(param1).item).level >= Template_DevilFruit(SlotItem(param1).item.template).max_lv)
            {
               this.label_force_lv.text = Globalization.getString("infoMc.4");
            }
            else
            {
               this.label_force_lv.text = "+" + DevilFruit(SlotItem(param1).item).level;
            }
         }
      }
      
      override public function dragOver() : void
      {
         this.clearInfo();
         dispatchEvent(new BaseEvent(HeritageFruitSlot.SET_HERITAGE_QUEIP,null));
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.label_itemName.text = "";
         this.label_force_lv.text = "";
      }
   }
}

