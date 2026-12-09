package gildEquip.view
{
   import flash.display.Bitmap;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.group.HeroEquipmens;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.ICanDragable;
   import game.events.SlotEvent;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.interfaces.IEquipmentInterface;
   import game.items.framework.items.Equipment;
   import game.items.framework.templates.Template_Equipment;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import game.mvc.AppFacade;
   import gildEquip.mediator.GildEquipMediator;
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
      
      private var _effect:MovieClip;
      
      public var _slotItem:SlotItem;
      
      public var spStar:Sprite;
      
      private var pos:Sprite;
      
      private var temp:IBasicInterface;
      
      private var _slot_front:UISkin;
      
      private var glowFilter:UISkin;
      
      private var selectbg:UISkin;
      
      private var _canDrag:Boolean;
      
      public function EquipSlot()
      {
         var _loc1_:UISkin = null;
         super();
         this.buttonMode = true;
         _loc1_ = UIManager.getUISkin("board_bg");
         _loc1_.setSize(138,62);
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("slot_bg");
         _loc1_.x = 7;
         _loc1_.y = 8;
         addChild(_loc1_);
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
         this.spStar = new Sprite();
         addChild(this.spStar);
         var _loc2_:UISkin = UIManager.getUISkin("slot_mask");
         _loc2_.x = 7;
         _loc2_.y = 8;
         addChild(_loc2_);
         this.txt_name = new Label("",TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727]);
         this.txt_name.x = 58;
         this.txt_name.y = 6;
         addChild(this.txt_name);
         _loc1_ = UIManager.getUISkin("split_line2");
         _loc1_.width = 84;
         _loc1_.x = 53;
         _loc1_.y = 26;
         addChild(_loc1_);
         this.txt_refore = new Label("",TextFormatLib.format_0x00FF00_12px_verdana,[FilterLib.glow_0x272727]);
         this.txt_refore.x = 82;
         this.txt_refore.y = 34;
         addChild(this.txt_refore);
         addEventListener(MouseEvent.ROLL_OVER,this.rollOverHandler);
         addEventListener(MouseEvent.ROLL_OUT,this.rollOutHandler);
      }
      
      public function addStar(param1:String) : void
      {
         var _loc2_:UISkin = null;
         _loc2_ = UIManager.getUISkin(param1);
         _loc2_.x = 60;
         _loc2_.y = 31;
         this.spStar.addChild(_loc2_);
      }
      
      public function clearStar() : void
      {
         while(this.spStar.numChildren)
         {
            this.spStar.removeChildAt(0);
         }
      }
      
      public function setData(param1:SlotItem, param2:Boolean = true) : void
      {
         this._slotItem = param1;
         this._canDrag = param2;
         this.temp = param1.item.template;
         this.slot.setData(UrlManager.getItemImgUrl(param1.item.itemSmall));
         if(this.temp is Template_Equipment && Template_Equipment(this.temp).suit_id > 0)
         {
            this.addEffect();
         }
         else if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
         this.setQualityBox(this.temp.quality);
      }
      
      public function addEffect() : void
      {
         if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
         this._effect = AssetManager.getMc("QulityZhuangbei");
         this._effect.mouseChildren = false;
         this._effect.mouseEnabled = false;
         if(this._effect)
         {
            this._effect.gotoAndPlay(1);
            this._effect.x = 34;
            this._effect.y = 30;
            this.addChild(this._effect);
         }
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
         _loc1_.data = this._slotItem;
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
      
      override public function dispose() : void
      {
         if(this._effect)
         {
            this._effect.gotoAndStop(1);
            this._effect.parent && this._effect.parent.removeChild(this._effect);
            this._effect = null;
         }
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
         var _loc3_:Point = null;
         var _loc4_:GildEquipMediator = null;
         var _loc5_:Equipment = null;
         this.glowFilter.visible = true;
         IconInfoMC.setContent(this.temp,SlotItem(this._slotItem).item);
         var _loc2_:Point = parent.localToGlobal(new Point(this.x + this.width,this.y));
         IconInfoMC.show(_loc2_,this.width);
         _loc3_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
         if(this.temp != null)
         {
            _loc4_ = AppFacade.instance.retrieveMediator(GildEquipMediator.NAME) as GildEquipMediator;
            if(_loc4_.selectHero == 0)
            {
               if(this.temp is IEquipmentInterface && Template_Equipment(this.temp).suit_id > 0)
               {
                  IconInfoMC.setContrastObjectContent([{
                     "txt":"",
                     "temp":this.temp,
                     "item":null
                  },{
                     "txt":"",
                     "temp":this.temp,
                     "item":null,
                     "append":true
                  }]);
                  _loc3_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
                  _loc3_ = this.parent.localToGlobal(_loc3_);
                  _loc3_.x += this.width;
                  IconInfoMC.showInfoMcs(_loc3_,this.width);
               }
            }
            else
            {
               _loc5_ = SlotItem(this._slotItem).item as Equipment;
               HeroEquipmens.showEquipSuit(_loc5_,_loc4_.selectHero,_loc3_,this);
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

