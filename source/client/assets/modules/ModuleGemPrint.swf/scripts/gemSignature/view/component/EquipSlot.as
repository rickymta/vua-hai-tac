package gemSignature.view.component
{
   import flash.display.Bitmap;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.TreasureSuitProperty;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.events.SlotEvent;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.ITreasureInterface;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_Treasure;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import gemSignature.mediator.GemPrintMediator;
   import mmo.Core;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   
   public class EquipSlot extends UISprite implements ICanDragable
   {
      
      public var txt_name:Label;
      
      public var txt_refore:Label;
      
      public var slot:Icon;
      
      public var _slotItem:SlotItem;
      
      public var _hid:int;
      
      private var pos:Sprite;
      
      private var temp:IBasicInterface;
      
      private var _slot_front:UISkin;
      
      private var glowFilter:UISkin;
      
      private var selectbg:UISkin;
      
      private var _canDrag:Boolean;
      
      public function EquipSlot()
      {
         super();
         this.buttonMode = true;
         var _loc1_:UISkin = UIManager.getUISkin("board_bg");
         _loc1_.setSize(138,62);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("slot_bg");
         _loc2_.x = 7;
         _loc2_.y = 8;
         addChild(_loc2_);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(146,70);
         this.selectbg.x = -4;
         this.selectbg.y = -4;
         this.selectbg.visible = false;
         addChild(this.selectbg);
         this.glowFilter = UIManager.getUISkin("glow_blue");
         this.glowFilter.setSize(146,70);
         this.glowFilter.x = -4;
         this.glowFilter.y = -4;
         this.glowFilter.visible = false;
         addChild(this.glowFilter);
         this.pos = new Sprite();
         this.pos.x = 7;
         this.pos.y = 8;
         addChild(this.pos);
         this.slot = new Icon();
         this.slot.x = 7;
         this.slot.y = 8;
         addChild(this.slot);
         var _loc3_:UISkin = UIManager.getUISkin("slot_mask");
         _loc3_.x = 7;
         _loc3_.y = 8;
         addChild(_loc3_);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 58;
         this.txt_name.y = 6;
         addChild(this.txt_name);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 84;
         _loc1_.x = 53;
         _loc1_.y = 26;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("state_print");
         _loc1_.x = 60;
         _loc1_.y = 35;
         addChild(_loc1_);
         this.txt_refore = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         this.txt_refore.x = 82;
         this.txt_refore.y = 34;
         addChild(this.txt_refore);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      public function setData(param1:SlotItem, param2:Boolean = true, param3:int = 0) : void
      {
         this._slotItem = param1;
         this._hid = param3;
         this._canDrag = param2;
         this.temp = param1.item.template;
         this.slot.setData(UrlManager.getItemImgUrl(param1.item.itemSmall));
         this.setQualityBox(this.temp.quality);
         param2 && addEventListener(MouseEvent.MOUSE_DOWN,this.mouseDown_Handler);
      }
      
      private function mouseDown_Handler(param1:MouseEvent) : void
      {
         this._canDrag && addEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
      }
      
      private function itemMove_Handler(param1:MouseEvent) : void
      {
         if(param1.buttonDown == false)
         {
            removeEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
            return;
         }
         removeEventListener(MouseEvent.MOUSE_MOVE,this.itemMove_Handler);
         var _loc2_:DragSprite = this.createDragSp();
         DragManager.dragBase.addChild(_loc2_);
         DragManager.setDefaultDropHandler(this.setDefaultDropHandler);
         DragManager.setDefaultOverHandler(this.setDefaultOverHandler);
         DragManager.startDrag(_loc2_);
         dispatchEvent(new Event(SlotEvent.START_DRAG));
      }
      
      private function createDragSp() : DragSprite
      {
         var _loc1_:DragSprite = new DragSprite();
         var _loc2_:Bitmap = Core.dataLib.getImg(UrlManager.getItemImgUrl(this._slotItem.item.itemSmall));
         _loc1_.sourceSp = this;
         if(this._hid != 0)
         {
            _loc1_.data = {
               "slotItem":this._slotItem,
               "hid":this._hid
            };
         }
         else
         {
            _loc1_.data = this._slotItem;
         }
         _loc2_.x = -_loc2_.width / 2;
         _loc2_.y = -_loc2_.height / 2;
         _loc1_.addChild(_loc2_);
         _loc1_.x = Core.mainView.mouseX;
         _loc1_.y = Core.mainView.mouseY;
         return _loc1_;
      }
      
      private function setDefaultOverHandler() : void
      {
      }
      
      private function setDefaultDropHandler() : void
      {
      }
      
      private function setQualityBox(param1:int) : void
      {
         this._slot_front = Slot.getQualityBorder(param1);
         this._slot_front && this.pos.addChild(this._slot_front);
      }
      
      private function rollOutHandler(param1:MouseEvent) : void
      {
         this.glowFilter.visible = false;
         IconInfoMC.hide();
      }
      
      private function rollOverHandler(param1:MouseEvent) : void
      {
         var _loc2_:Point = null;
         var _loc3_:GemPrintMediator = null;
         var _loc4_:Point = null;
         var _loc5_:TreasureItem = null;
         this.glowFilter.visible = true;
         if(this.temp != null)
         {
            IconInfoMC.setContent(this.temp,SlotItem(this._slotItem).item);
            _loc2_ = parent.localToGlobal(new Point(this.x + this.width,this.y));
            IconInfoMC.show(_loc2_,this.width);
            _loc3_ = AppFacade.instance.retrieveMediator(GemPrintMediator.NAME) as GemPrintMediator;
            if(_loc3_ == null)
            {
               return;
            }
            _loc4_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
            if(_loc3_.selectHero == 0)
            {
               if(this.temp is ITreasureInterface && Template_Treasure(this.temp).suit_id > 0)
               {
                  IconInfoMC.setContrastObjectContent([{
                     "txt":"",
                     "temp":this.temp,
                     "item":SlotItem(this._slotItem).item
                  },{
                     "txt":"",
                     "item":SlotItem(this._slotItem).item,
                     "append":true
                  }]);
                  _loc4_ = this.parent.localToGlobal(_loc4_);
                  _loc4_.x += this.width;
                  IconInfoMC.showInfoMcs(_loc4_,this.width);
               }
            }
            else
            {
               _loc5_ = SlotItem(this._slotItem).item as TreasureItem;
               TreasureSuitProperty.showTreasureSuit(_loc5_,_loc3_.selectHero,_loc4_,this);
            }
         }
      }
      
      public function dragOver() : void
      {
      }
      
      public function getData() : Object
      {
         return this._slotItem.item;
      }
      
      override public function set filters(param1:Array) : void
      {
         if(param1.length)
         {
            this.selectbg.visible = true;
         }
         else
         {
            this.selectbg.visible = false;
         }
      }
   }
}

