package strengthen.mvc.view.mc
{
   import flash.events.DataEvent;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.drag.DragSourceTypeLib;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.Item;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import util.Globalization;
   
   public class FruitSlot extends UISprite
   {
      
      public var slotItem:Slot;
      
      public var slotName:Label;
      
      public var slotNum:Label;
      
      public var isHasId:int = 0;
      
      public var itemId:int;
      
      private var tarFruit:DevilFruit;
      
      public function FruitSlot()
      {
         super();
         this.slotItem = new Slot();
         addChild(this.slotItem);
         this.slotName = new Label("",TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         this.slotName.width = 50;
         this.slotName.autoSize = "center";
         this.slotName.y = 50;
         addChild(this.slotName);
         this.slotNum = new Label("",TextFormatLib.greenEquipment_12px,[FilterLib.glow_0x272727]);
         this.slotNum.width = 50;
         this.slotNum.autoSize = "center";
         this.slotNum.y = 70;
         addChild(this.slotNum);
      }
      
      private function clickItem_Handler(param1:MouseEvent) : void
      {
         this.slotItem.clearInfo();
         this.itemId = 0;
         var _loc2_:SlotItem = param1.currentTarget.slotItem;
         dispatchEvent(new BaseEvent("FRUITUNINSTALL",_loc2_));
      }
      
      private function moveItem_Handler(param1:DataEvent) : void
      {
         var _loc2_:Array = param1.data.split(",");
         this.tarFruit = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]) as DevilFruit;
         if(this.tarFruit)
         {
            if(this.tarFruit.template.id == this.isHasId)
            {
               this.slotItem.setItem(this.getSlotItem(this.tarFruit,this.tarFruit.template),true,true,true);
               this.slotItem.addEventListener(DataEvent.DATA,this.moveItem_Handler);
               this.itemId = this.tarFruit.item_id;
            }
            else
            {
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("expeditionWorld.85"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
            }
         }
      }
      
      public function setDelData() : void
      {
         this.slotItem.clearInfo();
         this.itemId = 0;
      }
      
      public function setNewData(param1:DevilFruit) : void
      {
         this.slotItem.clearInfo();
         this.slotItem.setItem(this.getSlotItem(param1,param1.template),true,true,true);
         this.itemId = param1.item_id;
         this.slotItem.addEventListener(DataEvent.DATA,this.moveItem_Handler);
         this.slotItem.addEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.FUSION_DEVILFRUIT;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      public function setData(param1:int, param2:int = 1, param3:Boolean = false, param4:Boolean = true, param5:Boolean = true, param6:int = 0) : void
      {
         var _loc7_:IBasicInterface = null;
         var _loc8_:SlotTemplete = null;
         var _loc9_:int = 0;
         if(param4)
         {
            this.slotItem.clearInfo();
            _loc7_ = ItemManager.getInstance().getItemTemplate(param1.toString());
            _loc8_ = new SlotTemplete();
            _loc8_.tempID = _loc7_.id;
            _loc8_.num = param2;
            this.isHasId = 0;
            if(param5)
            {
               this.slotItem.setItem(_loc8_,false,false,true,false);
            }
            else
            {
               this.slotItem.setItem(_loc8_,false,false,false,false);
            }
            this.slotItem.addEventListener(DataEvent.DATA,this.moveItem_Handler);
            this.slotItem.hasEventListener(MouseEvent.DOUBLE_CLICK) && this.slotItem.removeEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
         }
         else
         {
            _loc7_ = ItemManager.getInstance().getItemTemplate(param1.toString());
            this.isHasId = _loc7_.id;
            this.slotItem.setItem(this.getSlotItem(null,null),true,true,true);
            this.slotItem.addEventListener(DataEvent.DATA,this.moveItem_Handler);
            this.slotItem.hasEventListener(MouseEvent.DOUBLE_CLICK) && this.slotItem.removeEventListener(MouseEvent.DOUBLE_CLICK,this.clickItem_Handler);
         }
         if(param3)
         {
            this.slotNum.visible = true;
            _loc9_ = int(MainData.getInstance().bagData.userBag.numItems(param1));
            this.slotName.text = _loc7_.name;
            this.slotNum.text = _loc9_ + "/" + param2;
            if(_loc9_ < param2)
            {
               this.slotNum.textColor = 15810387;
            }
            else
            {
               this.slotNum.textColor = 4521813;
            }
         }
         else
         {
            this.slotNum.visible = false;
            this.slotName.text = _loc7_.name;
         }
      }
      
      public function clearInfo() : void
      {
         this.slotItem.clearInfo();
         this.itemId = 0;
         this.slotName.text = "";
         this.slotNum.text = "";
      }
      
      override public function get height() : Number
      {
         return 70;
      }
      
      override public function get width() : Number
      {
         return 50;
      }
   }
}

