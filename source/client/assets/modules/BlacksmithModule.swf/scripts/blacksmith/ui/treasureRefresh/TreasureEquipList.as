package blacksmith.ui.treasureRefresh
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroData;
   import game.data.group.TreasureSuitProperty;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.items.Item;
   import game.items.framework.items.TreasureItem;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.TreasureSlot;
   import util.Globalization;
   
   public class TreasureEquipList extends Sprite
   {
      
      public static const SELECT_EQUIP:String = "selectEquip";
      
      private var _treasureSlot1:TreasureSlot;
      
      private var _treasureSlot2:TreasureSlot;
      
      private var _treasureSlot3:TreasureSlot;
      
      private var _treasureSlot4:TreasureSlot;
      
      private var _treasureSlot5:TreasureSlot;
      
      private var _treasureSlot6:TreasureSlot;
      
      private var _selectItemId:int;
      
      private var _heroData:HeroData;
      
      public function TreasureEquipList(param1:int)
      {
         super();
         var _loc2_:UISkin = UIManager.getUISkin("pane_bg");
         _loc2_.setSize(114,param1);
         addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("treasureSmith.24"),TextFormatLib.format_0xebce82_12px);
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc3_.x = 12;
         _loc3_.y = 3;
         _loc3_.width = 89;
         addChild(_loc3_);
         this._treasureSlot1 = new TreasureSlot(EquipmentsType.TREASURE_1);
         this._treasureSlot1.x = 7;
         this._treasureSlot1.y = 31;
         addChild(this._treasureSlot1);
         this._treasureSlot1.mouseChildren = false;
         this._treasureSlot1.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot1.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this._treasureSlot2 = new TreasureSlot(EquipmentsType.TREASURE_2);
         this._treasureSlot2.x = 59;
         this._treasureSlot2.y = 31;
         addChild(this._treasureSlot2);
         this._treasureSlot2.mouseChildren = false;
         this._treasureSlot2.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot2.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this._treasureSlot3 = new TreasureSlot(EquipmentsType.TREASURE_3);
         this._treasureSlot3.x = 7;
         this._treasureSlot3.y = 84;
         addChild(this._treasureSlot3);
         this._treasureSlot3.mouseChildren = false;
         this._treasureSlot3.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot3.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this._treasureSlot4 = new TreasureSlot(EquipmentsType.TREASURE_4);
         this._treasureSlot4.x = 59;
         this._treasureSlot4.y = 84;
         addChild(this._treasureSlot4);
         this._treasureSlot4.mouseChildren = false;
         this._treasureSlot4.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot4.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this._treasureSlot5 = new TreasureSlot(EquipmentsType.TREASURE_5);
         this._treasureSlot5.x = 7;
         this._treasureSlot5.y = 136;
         addChild(this._treasureSlot5);
         this._treasureSlot5.mouseChildren = false;
         this._treasureSlot5.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot5.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
         this._treasureSlot6 = new TreasureSlot(EquipmentsType.TREASURE_6);
         this._treasureSlot6.x = 59;
         this._treasureSlot6.y = 136;
         addChild(this._treasureSlot6);
         this._treasureSlot6.mouseChildren = false;
         this._treasureSlot6.addEventListener(MouseEvent.MOUSE_OVER,this.onTreasureMouseOver);
         this._treasureSlot6.addEventListener(MouseEvent.MOUSE_OUT,this.onTreasureMouseOut);
      }
      
      private function onTreasureMouseOver(param1:MouseEvent) : void
      {
         var _loc2_:Slot = param1.currentTarget as Slot;
         if(!_loc2_.slotItem)
         {
            return;
         }
         var _loc3_:TreasureItem = (_loc2_.slotItem as SlotItem).item as TreasureItem;
         var _loc4_:Point = new Point(param1.currentTarget.x,param1.currentTarget.y);
         TreasureSuitProperty.showTreasureSuit(_loc3_,this._heroData.hid,_loc4_,_loc2_);
      }
      
      private function onTreasureMouseOut(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      private function showTreasure(param1:Slot, param2:Item, param3:Boolean) : void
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
         this._treasureSlot1.select = false;
         this._treasureSlot2.select = false;
         this._treasureSlot3.select = false;
         this._treasureSlot4.select = false;
         this._treasureSlot5.select = false;
         this._treasureSlot6.select = false;
      }
      
      public function setTreasureEquipmentsInfo(param1:HeroData) : void
      {
         this.clearSelect();
         this._heroData = param1;
         this.showTreasure(this._treasureSlot1,param1.getTreasureAt(EquipmentsType.TREASURE_1),true);
         this.showTreasure(this._treasureSlot2,param1.getTreasureAt(EquipmentsType.TREASURE_2),true);
         this.showTreasure(this._treasureSlot3,param1.getTreasureAt(EquipmentsType.TREASURE_3),true);
         this.showTreasure(this._treasureSlot4,param1.getTreasureAt(EquipmentsType.TREASURE_4),true);
         this.showTreasure(this._treasureSlot5,param1.getTreasureAt(EquipmentsType.TREASURE_5),true);
         this.showTreasure(this._treasureSlot6,param1.getTreasureAt(EquipmentsType.TREASURE_6),true);
      }
      
      public function clickDefaultTreasure() : void
      {
         if(this._treasureSlot1.slotItem)
         {
            this._treasureSlot1.dispatchEvent(new MouseEvent(MouseEvent.CLICK));
         }
      }
      
      public function set selectItemId(param1:int) : void
      {
         this._selectItemId = param1;
      }
   }
}

