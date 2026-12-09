package mmo.ui.control.slot
{
   import flash.events.Event;
   import flash.geom.Point;
   import flash.geom.Rectangle;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.consts.EquipmentsType;
   import game.items.framework.interfaces.IDressInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.interfaces.IPartnerDress;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.templates.Template_Element;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.modules.user.event.HeroesInfoPanelSlotEvent;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.CustomToolTipManager;
   import mmo.ui.control.customTooltip.IToolTipAble;
   import mmo.ui.control.customTooltip.SingleTextToolTipContent;
   
   public class EquipmentSlot extends Slot implements IToolTipAble
   {
      
      public static const OUT_EVT_NAME:String = "equipSlotDropOut";
      
      protected var _equipClass:int;
      
      private var _heroid:uint;
      
      public var dispathOutEvent:Boolean = false;
      
      public var outRec:Rectangle;
      
      public function EquipmentSlot(param1:int, param2:UISkin = null)
      {
         this._equipClass = param1;
         super(param2 ? param2 : this.getSlotBg());
         CustomToolTipManager.instance.add(this);
      }
      
      public function isEquipClass(param1:SlotItem) : Boolean
      {
         if(Boolean(param1) && Boolean(param1.item) && param1.item.itemClass == 2)
         {
            if(param1.item is Equipment)
            {
               if(param1.item.template is IEquipmentInterface)
               {
                  return (param1.item.template as IEquipmentInterface).type == this._equipClass;
               }
            }
         }
         else if(param1.item is FashionDress && param1.item.itemClass == 14)
         {
            if(param1.item.template is IDressInterface)
            {
               return (param1.item.template as IDressInterface).type == this._equipClass;
            }
         }
         else if(param1.item is PartnerDress && param1.item.itemClass == 21)
         {
            if(param1.item.template is IPartnerDress)
            {
               return (param1.item.template as IPartnerDress).type == this._equipClass;
            }
         }
         else
         {
            if(param1.item.template is Template_Treasure)
            {
               return Template_Treasure(param1.item.template).type == this._equipClass;
            }
            if(param1.item.template is Template_Element)
            {
               return Template_Element(param1.item.template).type == this._equipClass;
            }
         }
         return false;
      }
      
      public function get toolTipData() : Object
      {
         return EquipmentsType.getNameByType(this._equipClass);
      }
      
      public function get toolTipContentClass() : Class
      {
         return SingleTextToolTipContent;
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         var _loc4_:SlotItem = null;
         var _loc5_:HeroesInfoPanelSlotEvent = null;
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               _loc4_ = param2.data as SlotItem;
               if(_loc4_)
               {
                  if(this.isEquipClass(_loc4_) && (this.slotItem == null || (this.slotItem as SlotItem).item == null || (this.slotItem as SlotItem).item.item_id != _loc4_.item.item_id))
                  {
                     _loc5_ = new HeroesInfoPanelSlotEvent();
                     _loc5_.item = _loc4_.item;
                     if(Boolean(param2) && (param2.sourceSp is EquipmentSlot || param2.sourceSp is FashionDressSlot || param2.sourceSp is PartnerDressSlot || param2.sourceSp is TreasureSlot))
                     {
                        _loc5_.hid = (param2.sourceSp as EquipmentSlot).heroid;
                        _loc5_.equipClass = (param2.sourceSp as EquipmentSlot).equipClass;
                     }
                     this.dispatchEvent(_loc5_);
                  }
               }
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      override public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
      {
         super.setItem(param1,param2,param3,param4,param5);
         this.slotItem.dragSourceType = DragSourceTypeLib.HEROES_PANEL_EQUIP;
         if(Boolean(this.slotItem && this.slotItem as SlotItem) && Boolean((this.slotItem as SlotItem).item) && (this.slotItem as SlotItem).item.item_id > 0)
         {
            CustomToolTipManager.instance.remove(this);
            if(this._slotbg.visible)
            {
               this._slotbg.visible = false;
            }
         }
         else
         {
            CustomToolTipManager.instance.add(this);
            if(!this._slotbg.visible)
            {
               this._slotbg.visible = true;
            }
         }
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         CustomToolTipManager.instance.remove(this);
         CustomToolTipManager.instance.add(this);
         if(!this._slotbg.visible)
         {
            this._slotbg.visible = true;
         }
      }
      
      override public function dispose() : void
      {
         CustomToolTipManager.instance.remove(this);
         super.dispose();
      }
      
      override protected function setDefaultDropHandler() : void
      {
         var _loc1_:DragSprite = null;
         if(!this.dispathOutEvent)
         {
            if(!this.outRec)
            {
               this.outRec = new Rectangle(301,87,269,291);
               this.outRec.x = this.localToGlobal(new Point(301,87)).x;
               this.outRec.y = this.localToGlobal(new Point(301,87)).y;
            }
            _loc1_ = DragManager.dragTarget;
            if(Boolean(_loc1_) && !this.outRec.contains(_loc1_.x,_loc1_.y))
            {
               this.dispatchEvent(new Event(OUT_EVT_NAME));
            }
         }
      }
      
      protected function getSlotBg() : UISkin
      {
         var _loc1_:UISkin = null;
         switch(this._equipClass)
         {
            case 1:
               _loc1_ = UIManager.getUISkin("wuqiSlot");
               break;
            case 2:
               _loc1_ = UIManager.getUISkin("jiezhiSlot");
               break;
            case 3:
               _loc1_ = UIManager.getUISkin("shuSlot");
               break;
            case 4:
               _loc1_ = UIManager.getUISkin("yifuSlot");
               break;
            case 5:
               _loc1_ = UIManager.getUISkin("maoziSlot");
               break;
            case 6:
               _loc1_ = UIManager.getUISkin("pifengSlot");
               break;
            case 7:
               _loc1_ = UIManager.getUISkin("xiangliangSlot");
               break;
            case 8:
               _loc1_ = UIManager.getUISkin("wuqiSlot");
         }
         return _loc1_;
      }
      
      private function setSlotTooltip() : void
      {
         switch(this._equipClass)
         {
            case 1:
               setToolTip("Vũ khí");
               break;
            case 2:
               setToolTip("Nhẫn");
               break;
            case 3:
               setToolTip("Ma khí");
               break;
            case 4:
               setToolTip("Áo");
               break;
            case 5:
               setToolTip("Mũ");
               break;
            case 6:
               setToolTip("Áo choàng");
               break;
            case 7:
               setToolTip("Dây chuyền");
               break;
            case 8:
               setToolTip("Bông tai");
         }
      }
      
      public function get equipClass() : int
      {
         return this._equipClass;
      }
      
      public function get heroid() : uint
      {
         return this._heroid;
      }
      
      public function set heroid(param1:uint) : void
      {
         this._heroid = param1;
      }
   }
}

