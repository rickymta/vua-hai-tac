package pushtowerfight.view.formation
{
   import flash.display.DisplayObject;
   import flash.events.Event;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class IconSlotOfTowerFight extends FormationPersonSlotOfTowerFight
   {
      
      private var _hasHero:Boolean;
      
      private var _heroData:HeroData;
      
      private var _leftHero:Boolean = false;
      
      private var selectIcon:DisplayObject;
      
      public function IconSlotOfTowerFight(param1:String = "", param2:UISkin = null)
      {
         super(param1,param2,true);
         _itemSp.x -= 2;
         _itemSp.y -= 2;
         overbg.x -= 2;
         overbg.y -= 2;
      }
      
      public function get leftHero() : Boolean
      {
         return this._leftHero;
      }
      
      public function set leftHero(param1:Boolean) : void
      {
         this._leftHero = param1;
      }
      
      public function get heroData() : HeroData
      {
         return this._heroData;
      }
      
      public function set heroData(param1:HeroData) : void
      {
         this._heroData = param1;
      }
      
      public function get hasHero() : Boolean
      {
         return this._hasHero;
      }
      
      public function set hasHero(param1:Boolean) : void
      {
         this._hasHero = param1;
      }
      
      override public function setState(param1:int) : void
      {
         if(param1 != STATE_DRAG)
         {
            _currentState = param1;
            enable = _currentState == STATE_OPEN;
         }
         else if(_currentState == STATE_OPEN && !this._hasHero)
         {
            bg = UIManager.getUISkin("person_use");
            enable = true;
            addChildAt(bg,0);
         }
      }
      
      override public function setItem(param1:HeroData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         this._hasHero = true;
         this._heroData = param1;
         super.setItem(param1,param2,param3,param4);
         _slotbg && _slotbg.parent && _slotbg.parent.removeChild(_slotbg);
      }
      
      override public function setDraging() : void
      {
         if(_currentState == STATE_OPEN)
         {
            this.setState(STATE_DRAG);
         }
         else if(_currentState == STATE_UNUSE)
         {
            this.setState(STATE_DRAG);
         }
      }
      
      override public function clearInfo() : void
      {
         super.clearInfo();
         this._hasHero = false;
         this._heroData = null;
      }
      
      public function setStopDraging() : void
      {
         bg && bg.parent && removeChild(bg);
         bg = null;
      }
      
      override public function get width() : Number
      {
         return _itemSp.width;
      }
      
      override public function get height() : Number
      {
         return _itemSp.height;
      }
      
      override public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         super.dragHandler(param1,param2,param3);
         switch(param1)
         {
            case DragManager.DROP:
               (param3 as DisplayObject).dispatchEvent(new Event("IconSlotOfTowerFight_Drop",true));
         }
      }
      
      public function showSelected(param1:Boolean) : void
      {
         this.selectIcon && this.selectIcon.parent && this.selectIcon.parent.removeChild(this.selectIcon);
         if(!param1)
         {
            return;
         }
         this.selectIcon = addChild(UIManager.getUISkin("bj_2")) as UISkin;
         this.selectIcon.x = 30;
      }
   }
}

