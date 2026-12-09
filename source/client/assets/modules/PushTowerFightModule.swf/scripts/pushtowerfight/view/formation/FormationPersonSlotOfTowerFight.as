package pushtowerfight.view.formation
{
   import flash.events.DataEvent;
   import flash.text.TextFieldAutoSize;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSourceTypeLib;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.PersonSlot;
   import util.Globalization;
   
   public class FormationPersonSlotOfTowerFight extends PersonSlot
   {
      
      public static const STATE_UNUSE:int = 1;
      
      public static const STATE_OPEN:int = 2;
      
      public static const STATE_DRAG:int = 3;
      
      public static const STATE_UNOPEN:int = 4;
      
      private var lockMC:UISkin;
      
      private var unUseMC:UISkin;
      
      private var sortMC:UISkin;
      
      private var lockSp:UISprite;
      
      public var bg:UISkin;
      
      private var _lock:Boolean;
      
      protected var _currentState:int = 0;
      
      private var npc_bj:UISkin;
      
      public function FormationPersonSlotOfTowerFight(param1:String = "", param2:UISkin = null, param3:Boolean = false)
      {
         super(param1,param2);
         if(param3)
         {
            return;
         }
         this.bg = UIManager.getUISkin("slot_unUse");
         addChild(this.bg);
         this.lockMC = UIManager.getUISkin("lock");
         this.createLockSp();
         _itemSp.x = 13;
         _itemSp.y = 13;
         _slotbg.x = 13;
         _slotbg.y = 13;
         overbg.x = 13;
         overbg.y = 13;
      }
      
      private function createLockSp() : void
      {
         this.lockSp = new UISprite();
         this.lockMC.x = 25;
         this.lockMC.y = 7;
         this.lockSp.addChild(this.lockMC);
         var _loc1_:Label = new Label(Globalization.getString("copy.6"),TextFormatLib.format_0x00FF00_12px);
         _loc1_.autoSize = TextFieldAutoSize.CENTER;
         _loc1_.y = 40;
         _loc1_.x = 0;
         _loc1_.width = 75;
         this.lockSp.addChild(_loc1_);
         var _loc2_:Label = new Label("",TextFormatLib.format_0x00FF00_11px);
         _loc2_.name = "label";
         _loc2_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.y = 56;
         _loc2_.x = 0;
         _loc2_.width = 75;
         this.lockSp.addChild(_loc2_);
      }
      
      public function setUnLockLv(param1:int) : void
      {
         Label(this.lockSp.getChildByName("label")).setText("Lv." + param1);
      }
      
      public function setState(param1:int) : void
      {
         this._currentState = param1;
         this.lockSp.parent && removeChild(this.lockSp);
         this.bg.dispose();
         removeChild(this.bg);
         this.bg = null;
         switch(param1)
         {
            case STATE_UNUSE:
               this.bg = UIManager.getUISkin("slot_unUse");
               enable = false;
               break;
            case STATE_OPEN:
               this.bg = UIManager.getUISkin("slot_open");
               enable = true;
               break;
            case STATE_DRAG:
               this.bg = UIManager.getUISkin("slot_drag");
               enable = true;
               break;
            case STATE_UNOPEN:
               this.bg = UIManager.getUISkin("slot_unUse");
               enable = false;
               addChild(this.lockSp);
         }
         addChildAt(this.bg,0);
      }
      
      public function setDraging() : void
      {
         if(this._currentState == STATE_OPEN)
         {
            this.setState(STATE_DRAG);
         }
      }
      
      public function setSort(param1:int) : void
      {
         if(param1 == 0)
         {
            this.sortMC && this.sortMC.parent && removeChild(this.sortMC);
            this.sortMC = null;
            return;
         }
         this.sortMC = UIManager.getUISkin("sort_" + param1);
         this.sortMC.x = 60;
         addChild(this.sortMC);
      }
      
      override protected function setDefaultOverHandler() : void
      {
      }
      
      override protected function setDefaultDropHandler() : void
      {
         var _loc1_:Object = DragManager.dragTarget.sourceSp.getData();
         if(_loc1_.type == DragSourceTypeLib.FORMATION_HERO_LAYOUT || _loc1_.type == DragSourceTypeLib.FORMATION_HERO_LAYOUT)
         {
            dispatchEvent(new DataEvent("underHeroFormation",true,false,HeroData(_loc1_.hero).hid.toString()));
         }
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this.npc_bj && this.npc_bj.parent && removeChild(this.npc_bj);
         this.npc_bj = null;
         this.sortMC && this.sortMC.parent && removeChild(this.sortMC);
         this.sortMC = null;
         _slotbg.parent && removeChild(_slotbg);
         addChildAt(_slotbg,0);
      }
      
      public function showNPC() : void
      {
         this.npc_bj = this.npc_bj || UIManager.getUISkin("NPC");
         this.npc_bj.parent || addChild(this.npc_bj);
      }
      
      override public function setItem(param1:HeroData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         addChildAt(_slotbg,1);
         super.setItem(param1,param2,param3,param4);
      }
      
      override public function get width() : Number
      {
         return this.bg.width;
      }
      
      override public function get height() : Number
      {
         return this.bg.height;
      }
   }
}

