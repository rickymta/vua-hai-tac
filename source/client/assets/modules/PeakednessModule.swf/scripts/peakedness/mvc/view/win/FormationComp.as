package peakedness.mvc.view.win
{
   import flash.filters.ColorMatrixFilter;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class FormationComp extends UISprite
   {
      
      private var _formationSlots:UISprite;
      
      public var startBtn:ImgButton;
      
      public var bossInfoPane:BossInfoMCOfTowerFight;
      
      public var formationSlots:Dictionary;
      
      public function FormationComp()
      {
         var _loc3_:int = 0;
         var _loc4_:FormationSlot = null;
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin("formation_bg")) as UISkin;
         _loc1_.setSize(263,245);
         this._formationSlots = addChild(new UISprite()) as UISprite;
         this._formationSlots.x = 11;
         this._formationSlots.y = 4;
         this.formationSlots = new Dictionary();
         var _loc2_:* = 2;
         while(_loc2_ >= 0)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ = this._formationSlots.addChild(new FormationSlot()) as FormationSlot;
               _loc4_.x = _loc2_ * (_loc4_.width + 7);
               _loc4_.y = _loc3_ * (_loc4_.width + 7);
               _loc4_.name = "slot_" + (_loc3_ + (2 - _loc2_) * 3);
               this.formationSlots[_loc3_ + (2 - _loc2_) * 3] = _loc4_;
               _loc3_++;
            }
            _loc2_--;
         }
         this.startBtn = new ImgButton(UIManager.getMultiUISkin("expeditionWorldPK"));
         this.startBtn.x = 30;
         this.startBtn.y = 280;
         this.startBtn.visible = false;
         this._formationSlots.addChild(this.startBtn);
      }
      
      public function updateDragable(param1:Boolean = true) : void
      {
         var _loc2_:* = 8;
         while(_loc2_ > -1)
         {
            (this._formationSlots.getChildAt(_loc2_) as FormationSlot).dragable = param1;
            _loc2_--;
         }
         if(param1)
         {
            this.filters = [];
         }
         else
         {
            this.filters = [new ColorMatrixFilter([0.31,0.61,0.08,0,0,0.31,0.61,0.08,0,0,0.31,0.61,0.08,0,0,0,0,0,1,0])];
         }
      }
      
      public function updateData(param1:Object, param2:Dictionary, param3:Boolean = true) : void
      {
         var _loc4_:FormationSlot = null;
         var _loc5_:* = 8;
         while(_loc5_ > -1)
         {
            _loc4_ = this.formationSlots[_loc5_] as FormationSlot;
            _loc4_.clearInfo();
            _loc4_.updateState(FormationSlot.STATE_DRAG);
            if(param1[_loc5_])
            {
               _loc4_.addItem(param2[String(param1[_loc5_])],param3,true,true);
            }
            _loc4_.dragable = param3;
            _loc5_--;
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:FormationSlot = null;
         for each(_loc1_ in this.formationSlots)
         {
            _loc1_.dispose();
         }
         this.formationSlots = null;
         super.dispose();
      }
   }
}

