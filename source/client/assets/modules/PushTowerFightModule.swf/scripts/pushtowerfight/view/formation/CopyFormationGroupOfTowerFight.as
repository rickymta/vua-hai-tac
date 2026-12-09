package pushtowerfight.view.formation
{
   import flash.events.DataEvent;
   import game.data.MainData;
   import game.data.formation.FormationData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class CopyFormationGroupOfTowerFight extends UISprite implements IDropable
   {
      
      public static const space:int = 2;
      
      public static const STATE_FORMATION:int = 0;
      
      public static const STATE_NPCFORMATION:int = 1;
      
      private var formationSlots:Vector.<FormationPersonSlotOfTowerFight>;
      
      private var container:UISprite;
      
      private var bgSkin:UISkin;
      
      private var _width:int = 0;
      
      private var _height:int = 0;
      
      private var _currentState:int = -1;
      
      public function CopyFormationGroupOfTowerFight()
      {
         super();
         this.bgSkin = UIManager.getUISkin("formation_bg");
         addChild(this.bgSkin);
         this.formationSlots = new Vector.<FormationPersonSlotOfTowerFight>();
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
         var _loc3_:FormationPersonSlotOfTowerFight = null;
         var _loc1_:* = 2;
         while(_loc1_ >= 0)
         {
            _loc2_ = 0;
            while(_loc2_ < 3)
            {
               _loc3_ = new FormationPersonSlotOfTowerFight(DragSourceTypeLib.FORMATION_HERO_LAYOUT);
               _loc3_.addEventListener("addHero",this.addHero_Handler);
               _loc3_.addEventListener("addNPCHero",this.addNPC_handler);
               _loc3_.addEventListener("updateHeroFormation",this.updateHeroFormationHandler);
               _loc3_.name = this.formationSlots.length.toString();
               _loc3_.x = _loc1_ * (_loc3_.width + 10);
               _loc3_.y = _loc2_ * (_loc3_.width + 3);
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
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget as FormationPersonSlotOfTowerFight);
         dispatchEvent(new DataEvent("updateHeroFormation",false,false,param1.data + "_" + _loc2_));
      }
      
      private function addHero_Handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget as FormationPersonSlotOfTowerFight);
         dispatchEvent(new DataEvent("addHeroFormation",false,false,_loc2_ + "_" + param1.data));
      }
      
      private function addNPC_handler(param1:DataEvent) : void
      {
         param1.stopImmediatePropagation();
         var _loc2_:int = this.formationSlots.indexOf(param1.currentTarget as FormationPersonSlotOfTowerFight);
         dispatchEvent(new DataEvent("addNPCHero",false,false,_loc2_ + "_" + param1.data));
      }
      
      private function resetFormationSlot(param1:FormationPersonSlotOfTowerFight, param2:int, param3:Vector.<FormationPersonSlotOfTowerFight>) : void
      {
         param1.clearInfo();
         param1.setState(FormationPersonSlotOfTowerFight.STATE_UNUSE);
      }
      
      public function setData(param1:FormationData) : void
      {
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:HeroDetailData = null;
         this._currentState = STATE_FORMATION;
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
               this.formationSlots[_loc6_].setState(FormationPersonSlotOfTowerFight.STATE_UNOPEN);
               this.formationSlots[_loc6_].setUnLockLv(param1.openPositionLv[_loc5_]);
            }
            else
            {
               this.formationSlots[_loc6_].setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
               if(_loc4_[_loc6_] != 0)
               {
                  if(MainData.getInstance().groupData.indexHeroByid(_loc4_[_loc6_]) != null)
                  {
                     this.formationSlots[_loc6_].setItem(MainData.getInstance().groupData.getHeroDataByHeroID(_loc4_[_loc6_]),true,true,true);
                  }
                  else
                  {
                     _loc7_ = new Object();
                     _loc7_.htid = _loc4_[_loc6_];
                     _loc7_.hid = _loc4_[_loc6_];
                     _loc8_ = new HeroDetailData(_loc7_);
                     this.formationSlots[_loc6_].setItem(_loc8_,true,true,true);
                  }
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
      
      public function setNPCData(param1:Array, param2:Array, param3:Array) : void
      {
         var _loc5_:HeroDetailData = null;
         this._currentState = STATE_NPCFORMATION;
         this.formationSlots.forEach(this.resetFormationSlot);
         var _loc4_:uint = 0;
         while(_loc4_ < param3.length)
         {
            if(param2.indexOf(_loc4_.toString()) != -1)
            {
               this.formationSlots[_loc4_].setState(FormationPersonSlotOfTowerFight.STATE_OPEN);
               if(param1.indexOf(_loc4_) != -1)
               {
                  _loc5_ = new HeroDetailData(null);
                  _loc5_.htid = param3[_loc4_];
                  _loc5_.name = HeroDataUtil.indexHeroNameBytid(param3[_loc4_]);
                  this.formationSlots[_loc4_].setItem(_loc5_,false,false,true);
                  this.formationSlots[_loc4_].showNPC();
               }
               else if(param3[_loc4_] > 1)
               {
                  this.formationSlots[_loc4_].setItem(MainData.getInstance().groupData.getHeroDataByHeroID(param3[_loc4_]),true,true,true);
               }
            }
            _loc4_++;
         }
         this.setSorts(param3);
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
      
      public function get currentState() : int
      {
         return this._currentState;
      }
      
      public function set currentState(param1:int) : void
      {
         this._currentState = param1;
      }
   }
}

