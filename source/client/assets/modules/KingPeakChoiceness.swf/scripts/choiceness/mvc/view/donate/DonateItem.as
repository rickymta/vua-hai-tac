package choiceness.mvc.view.donate
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.IBaseSlotItem;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class DonateItem extends UISprite
   {
      
      private var _slot:Icon;
      
      private var _itemNumTxt:Label;
      
      private var _container:UISprite;
      
      private var pos:UISprite;
      
      private var _slotItem:IBaseSlotItem;
      
      private var temp:IBasicInterface;
      
      public var _data:Object;
      
      private var value:int;
      
      private var _slot_front:UISkin;
      
      public function DonateItem()
      {
         super();
         buttonMode = true;
         useHandCursor = true;
         doubleClickEnabled = false;
         this._container = new UISprite();
         addChild(this._container);
         this.createUI();
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
         this.doubleClickEnabled = true;
         addEventListener(MouseEvent.DOUBLE_CLICK,this.clickHandler);
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new MouseEvent("DOUBLE_CLICK"));
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         IconInfoMC.hide();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         if(this.temp != null)
         {
            if(this._slotItem is SlotTemplete)
            {
               IconInfoMC.setContent(this.temp,null);
            }
            else
            {
               IconInfoMC.setContent(this.temp,SlotItem(this._slotItem).item);
            }
            _loc2_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
            IconInfoMC.show(_loc2_,this.width);
         }
      }
      
      public function setItems(param1:Object) : void
      {
         this.clearItems();
         this._data = param1;
         var _loc2_:Item = param1.slotItem.item;
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.item = _loc2_;
         _loc3_.num = param1.num;
         _loc3_.gid = 0;
         this._slotItem = _loc3_;
         this._itemNumTxt.text = _loc3_.num.toString();
         this.temp = _loc2_.template as IBasicInterface;
         this._slot.setData(UrlManager.getItemImgUrl(_loc3_.item.itemSmall));
         this.setQualityBox(this.temp.quality);
      }
      
      private function setQualityBox(param1:int) : void
      {
         this._slot_front = Slot.getQualityBorder(param1);
         this._slot_front && this.pos.addChild(this._slot_front);
      }
      
      public function clearItems() : void
      {
         var _loc1_:Point = null;
         if(stage)
         {
            _loc1_ = this._container.globalToLocal(new Point(stage.mouseX,stage.mouseY));
            if(Boolean(this._slot) && Boolean(_loc1_.x <= this._slot.width) && _loc1_.y <= this._slot.height)
            {
               IconInfoMC.hide();
            }
         }
         mouseChildren = false;
         buttonMode = false;
         if(this._slot_front)
         {
            this._slot_front.dispose();
            this._slot_front.parent && this._slot_front.parent.removeChild(this._slot_front);
         }
      }
      
      private function createUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("slot_bg");
         _loc1_.x = 7;
         _loc1_.y = 8;
         this._container.addChild(_loc1_);
         this.pos = new UISprite();
         this.pos.x = 7;
         this.pos.y = 8;
         this._container.addChild(this.pos);
         this._slot = new Icon();
         this._slot.x = 7;
         this._slot.y = 8;
         this._container.addChild(this._slot);
         var _loc2_:UISkin = UIManager.getUISkin("slot_mask");
         _loc2_.x = 7;
         _loc2_.y = 8;
         this._container.addChild(_loc2_);
         this._itemNumTxt = new Label("",TextFormatLib.format_0xFFFFFF_12px,[FilterLib.glow_0x272727],false);
         this._itemNumTxt.autoSize = "right";
         this._itemNumTxt.x = 7;
         this._itemNumTxt.y = 38;
         this._itemNumTxt.width = 48;
         this._container.addChild(this._itemNumTxt);
      }
   }
}

