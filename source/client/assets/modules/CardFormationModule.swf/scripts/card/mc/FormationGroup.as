package card.mc
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.FormationPersonSlot;
   import mmo.ui.control.slot.PersonSlot;
   import util.Globalization;
   import util.createLabel;
   
   public class FormationGroup extends UISprite implements IDropable
   {
      
      public static const space:int = 2;
      
      private var formationSlots:Vector.<FormationPersonSlot>;
      
      public var container:UISprite;
      
      private var bgSkin:UISkin;
      
      private var _width:int = 0;
      
      private var _height:int = 0;
      
      public function FormationGroup()
      {
         super();
         this.bgSkin = UIManager.getUISkin("pane_bg");
         this.bgSkin.setSize(294,378);
         addChild(this.bgSkin);
         createLabel(Globalization.getString("cardFormation.9"),2,2,290,this,"center",TextFormatLib.format_0xebce82_12px);
         this.bgSkin = UIManager.getUISkin("formation_bg");
         this.bgSkin.setSize(263,245);
         this.bgSkin.x = 16;
         this.bgSkin.y = 32;
         addChild(this.bgSkin);
         this.formationSlots = new Vector.<FormationPersonSlot>();
         this.container = new UISprite();
         this.container.x = 27;
         this.container.y = 36;
         addChild(this.container);
         this.initSlot();
      }
      
      private function initSlot() : void
      {
         var _loc2_:int = 0;
         var _loc3_:FormationPersonSlot = null;
         var _loc1_:* = 2;
         while(_loc1_ >= 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = new FormationPersonSlot(DragSourceTypeLib.FORMATION_HERO_LAYOUT,null,true);
               _loc3_.addEventListener("addHero",this.addHero_Handler);
               _loc3_.addEventListener("updateHeroFormation",this.updateHeroFormationHandler);
               _loc3_.addEventListener(MouseEvent.CLICK,this.clickHandler);
               _loc3_.addEventListener(PersonSlot.STARTDRAG,this.startDragHandler);
               _loc3_.addEventListener(PersonSlot.STOPDRAG,this.stopDragHandler);
               _loc3_.name = this.formationSlots.length.toString();
               _loc3_.x = _loc1_ * (_loc3_.width + 7);
               _loc3_.y = _loc2_ * (_loc3_.width + 7);
               this.container.addChild(_loc3_);
               this.formationSlots.push(_loc3_);
               _loc2_++;
            }
            _loc1_--;
         }
      }
      
      private function stopDragHandler(param1:Event) : void
      {
         this.setDragState(FormationPersonSlot.STATE_OPEN);
      }
      
      private function startDragHandler(param1:Event) : void
      {
         this.setDragState();
      }
      
      private function clickHandler(param1:MouseEvent) : void
      {
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget);
         dispatchEvent(new DataEvent("seeHeroInfo",false,false,_loc2_.toString()));
      }
      
      private function updateHeroFormationHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget);
         dispatchEvent(new DataEvent("updateHeroFormation",false,false,param1.data + "_" + _loc2_));
      }
      
      private function addHero_Handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget);
         dispatchEvent(new DataEvent("addHeroFormation",false,false,_loc2_ + "_" + param1.data));
      }
      
      public function setData(param1:Array) : void
      {
         this.formationSlots.forEach(this.resetFormationSlot);
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            this.formationSlots[_loc3_].setState(FormationPersonSlot.STATE_OPEN);
            if(param1[_loc3_] != 0)
            {
               this.formationSlots[_loc3_].setItem(new HeroData({
                  "htid":param1[_loc3_],
                  "hid":param1[_loc3_]
               }),true,true,true);
            }
            _loc3_++;
         }
         this.setSorts(param1);
      }
      
      public function setDragState(param1:int = 3) : void
      {
         var _loc2_:uint = 0;
         while(_loc2_ < this.formationSlots.length)
         {
            if(param1 == FormationPersonSlot.STATE_DRAG)
            {
               this.formationSlots[_loc2_].setDraging();
            }
            else
            {
               this.formationSlots[_loc2_].setState(param1);
            }
            _loc2_++;
         }
      }
      
      private function setSorts(param1:Array) : void
      {
         var _loc2_:uint = 1;
         var _loc3_:uint = 0;
         while(_loc3_ < param1.length)
         {
            if(param1[_loc3_] != 0)
            {
               this.formationSlots[_loc3_].setSort(_loc2_);
               _loc2_++;
            }
            _loc3_++;
         }
      }
      
      private function resetFormationSlot(param1:FormationPersonSlot, param2:int, param3:Vector.<FormationPersonSlot>) : void
      {
         param1.clearInfo();
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.DROP:
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

