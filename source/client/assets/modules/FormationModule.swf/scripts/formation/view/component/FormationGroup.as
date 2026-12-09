package formation.view.component
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.slot.FormationPersonSlot;
   
   public class FormationGroup extends UISprite implements IDropable
   {
      
      public static const space:int = 2;
      
      private var formationSlots:Vector.<FormationPersonSlot>;
      
      private var container:UISprite;
      
      private var bgSkin:UISkin;
      
      private var _width:int = 0;
      
      private var _height:int = 0;
      
      public function FormationGroup()
      {
         super();
         this.bgSkin = UIManager.getUISkin("formation_bg");
         addChild(this.bgSkin);
         this.formationSlots = new Vector.<FormationPersonSlot>();
         this.container = new UISprite();
         this.container.x = 11;
         this.container.y = 4;
         addChild(this.container);
         this.initSlot();
         this.bgSkin.setSize(263,245);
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
               _loc3_ = new FormationPersonSlot(DragSourceTypeLib.FORMATION_HERO_LAYOUT);
               _loc3_.addEventListener("addHero",this.addHero_Handler);
               _loc3_.addEventListener("updateHeroFormation",this.updateHeroFormationHandler);
               _loc3_.addEventListener("delHeroBench",this.delHeroBenchHandler);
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
      
      private function delHeroBenchHandler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         dispatchEvent(new DataEvent("delHeroBench",false,false));
      }
      
      public function setData(param1:FormationData) : void
      {
         var _loc6_:int = 0;
         var _loc2_:Array = param1.openSort;
         var _loc3_:Array = param1.openPositionLv;
         var _loc4_:Array = param1.heroList;
         this.formationSlots.forEach(this.resetFormationSlot);
         var _loc5_:int = 0;
         while(_loc5_ < _loc3_.length)
         {
            _loc6_ = int(_loc2_[_loc5_]);
            if(param1.level < _loc3_[_loc5_])
            {
               this.formationSlots[_loc6_].setState(FormationPersonSlot.STATE_UNOPEN);
               this.formationSlots[_loc6_].setUnLockLv(param1.openPositionLv[_loc5_]);
            }
            else
            {
               this.formationSlots[_loc6_].setState(FormationPersonSlot.STATE_OPEN);
               if(_loc4_[_loc6_] != 0)
               {
                  this.formationSlots[_loc6_].setItem(MainData.getInstance().groupData.getHeroDataByHeroID(_loc4_[_loc6_]),true,true,true);
               }
            }
            _loc5_++;
         }
         this.setSorts(_loc4_);
      }
      
      public function setDragState() : void
      {
         var _loc1_:uint = 0;
         while(_loc1_ < this.formationSlots.length)
         {
            this.formationSlots[_loc1_].setDraging();
            _loc1_++;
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
         param1.setState(FormationPersonSlot.STATE_UNUSE);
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

