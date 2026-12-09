package view.mc
{
   import game.data.group.HeroData;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class IconSlotOfTowerFight extends FormationPersonSlotOfTowerFight
   {
      
      private var hasHero:Boolean;
      
      public function IconSlotOfTowerFight(param1:String = "", param2:UISkin = null)
      {
         super(param1,param2,true);
         _itemSp.x -= 2;
         _itemSp.y -= 2;
         overbg.x -= 2;
         overbg.y -= 2;
      }
      
      override public function setState(param1:int) : void
      {
         if(param1 != STATE_DRAG)
         {
            _currentState = param1;
            enable = _currentState == STATE_OPEN;
         }
         else if(_currentState == STATE_OPEN && !this.hasHero)
         {
            bg = UIManager.getUISkin("person_use");
            enable = true;
            addChildAt(bg,0);
         }
      }
      
      override public function setItem(param1:HeroData, param2:Boolean = true, param3:Boolean = true, param4:Boolean = false) : void
      {
         this.hasHero = true;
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
         this.hasHero = false;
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
   }
}

