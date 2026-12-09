package blacksmith.mc
{
   import blacksmith.mediator.BlacksmithMediator;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroEquipmens;
   import game.items.framework.items.Equipment;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import util.Globalization;
   
   public class EquipPanelMC extends Sprite
   {
      
      public var title:Label;
      
      public var hat:Slot;
      
      public var cloak:Slot;
      
      public var cloth:Slot;
      
      public var necklace:Slot;
      
      public var equip:Slot;
      
      public var ring:Slot;
      
      public var book:Slot;
      
      public function EquipPanelMC()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg");
         _loc1_.setSize(114,298);
         addChild(_loc1_);
         this.title = new Label(Globalization.getString("Strengthen.51"),TextFormatLib.format_0xebce82_12px,[FilterLib.glow_0x272727]);
         this.title.autoSize = TextFieldAutoSize.CENTER;
         this.title.x = 12;
         this.title.y = 3;
         this.title.width = 89;
         addChild(this.title);
         this.hat = new Slot(UIManager.getUISkin("maoziSlot"));
         this.hat.x = 7;
         this.hat.y = 31;
         addChild(this.hat);
         this.hat.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.cloak = new Slot(UIManager.getUISkin("pifengSlot"));
         this.cloak.x = 59;
         this.cloak.y = 31;
         addChild(this.cloak);
         this.cloak.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.cloth = new Slot(UIManager.getUISkin("yifuSlot"));
         this.cloth.x = 59;
         this.cloth.y = 84;
         addChild(this.cloth);
         this.cloth.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.equip = new Slot(UIManager.getUISkin("wuqiSlot"));
         this.equip.x = 59;
         this.equip.y = 137;
         addChild(this.equip);
         this.equip.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.book = new Slot(UIManager.getUISkin("shuSlot"));
         this.book.x = 59;
         this.book.y = 190;
         addChild(this.book);
         this.book.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.necklace = new Slot(UIManager.getUISkin("xiangliangSlot"));
         this.necklace.x = 59;
         this.necklace.y = 243;
         addChild(this.necklace);
         this.necklace.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
         this.ring = new Slot(UIManager.getUISkin("jiezhiSlot"));
         this.ring.x = 7;
         this.ring.y = 243;
         addChild(this.ring);
         this.ring.addEventListener(MouseEvent.ROLL_OVER,this.onItemOver);
      }
      
      private function onItemOver(param1:MouseEvent) : void
      {
         var _loc3_:BlacksmithMediator = null;
         var _loc4_:Equipment = null;
         var _loc5_:Point = null;
         var _loc2_:Slot = param1.target as Slot;
         if(_loc2_)
         {
            if(_loc2_.slotItem)
            {
               _loc3_ = AppFacade.instance.retrieveMediator(BlacksmithMediator.NAME) as BlacksmithMediator;
               _loc4_ = (_loc2_.slotItem as SlotItem).item as Equipment;
               _loc5_ = new Point(param1.currentTarget.x,param1.currentTarget.y);
               HeroEquipmens.showEquipSuit(_loc4_,_loc3_.selectHero,_loc5_,_loc2_);
            }
            param1.stopImmediatePropagation();
         }
      }
   }
}

