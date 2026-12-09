package servicechallengeworship.util
{
   import flash.display.DisplayObject;
   import game.data.group.HeroData;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ui.control.UISkin;
   
   public class IconSlotWorld extends FormationPersonSlotWorld
   {
      
      private var _hasHero:Boolean;
      
      private var _heroData:HeroData;
      
      private var _leftHero:Boolean = false;
      
      private var selectIcon:DisplayObject;
      
      public var index:int = 0;
      
      private var dearIcon:UISkin;
      
      public function IconSlotWorld(param1:String = "", param2:UISkin = null)
      {
         super(param1,param2,true);
         _itemSp.x -= 2;
         _itemSp.y -= 2;
         overbg.x -= 2;
         overbg.y -= 2;
         this.dearIcon = UIManager.getUISkin("deathIcon");
         this.dearIcon.x = -10;
         this.dearIcon.y = -10;
         this.dearIcon.visible = false;
         addChild(this.dearIcon);
      }
      
      public function setDear(param1:Boolean) : void
      {
         if(param1)
         {
            this.dearIcon.visible = false;
         }
         else
         {
            this.dearIcon.visible = true;
         }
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
         this.dearIcon.visible = false;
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
         var _loc4_:IconSlotWorld = null;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:int = 0;
         switch(param1)
         {
            case DragManager.DROP:
               _loc4_ = param2.sourceSp as IconSlotWorld;
               _loc5_ = int(_loc4_.heroData.hid);
               _loc6_ = _loc4_.index;
               _loc7_ = this.heroData ? int(this.heroData.hid) : 0;
               _loc8_ = this.index;
               AppFacade.instance.sendNotification(NoticeConst.CS_EXPEDITIONWORLDFORMAT,[_loc5_,_loc6_,_loc7_,_loc8_]);
               param2.sourceSp.dragOver();
               param2.dragOver();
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

