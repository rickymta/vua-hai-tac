package ordeal.mvc.view.ui.formation
{
   import flash.filters.ColorMatrixFilter;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class FormationBattleComp extends UISprite
   {
      
      private var _formationSlots:UISprite;
      
      public var bossInfoPane:BossInfoMCOfTowerFight;
      
      public var formationSlots:Dictionary;
      
      private var _isEnemy:Boolean;
      
      public function FormationBattleComp(param1:Boolean = false)
      {
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:FormationBattleSlot = null;
         var _loc6_:* = 0;
         var _loc7_:int = 0;
         var _loc8_:FormationBattleSlot = null;
         super();
         var _loc2_:UISkin = addChild(UIManager.getUISkin("copy_for_bg")) as UISkin;
         this._formationSlots = addChild(new UISprite()) as UISprite;
         this._formationSlots.x = 11;
         this._formationSlots.y = 4;
         this._isEnemy = param1;
         this.formationSlots = new Dictionary();
         if(this._isEnemy)
         {
            _loc3_ = 0;
            while(_loc3_ <= 2)
            {
               _loc4_ = 0;
               while(_loc4_ < 3)
               {
                  _loc5_ = this._formationSlots.addChild(new FormationBattleSlot(param1)) as FormationBattleSlot;
                  _loc5_.x = _loc3_ * (_loc5_.width + 1) + 2;
                  _loc5_.y = _loc4_ * (_loc5_.width + 1) + 5;
                  _loc5_.name = "slot_" + (_loc4_ + _loc3_ * 3);
                  this.formationSlots[_loc3_ * 3 + _loc4_] = _loc5_;
                  _loc4_++;
               }
               _loc3_++;
            }
         }
         else
         {
            _loc6_ = 2;
            while(_loc6_ >= 0)
            {
               _loc7_ = 0;
               while(_loc7_ < 3)
               {
                  _loc8_ = this._formationSlots.addChild(new FormationBattleSlot()) as FormationBattleSlot;
                  _loc8_.x = _loc6_ * (_loc8_.width + 1) + 2;
                  _loc8_.y = _loc7_ * (_loc8_.width + 1) + 5;
                  _loc8_.name = "slot_" + (_loc7_ + (2 - _loc6_) * 3);
                  this.formationSlots[_loc7_ + (2 - _loc6_) * 3] = _loc8_;
                  _loc7_++;
               }
               _loc6_--;
            }
         }
      }
      
      public function updateDragable(param1:Boolean = true) : void
      {
         var _loc2_:* = 8;
         while(_loc2_ > -1)
         {
            (this._formationSlots.getChildAt(_loc2_) as FormationBattleSlot).dragable = param1;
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
         var _loc4_:FormationBattleSlot = null;
         var _loc5_:* = 8;
         while(_loc5_ > -1)
         {
            _loc4_ = this.formationSlots[_loc5_] as FormationBattleSlot;
            _loc4_.clearInfo();
            if(param1[_loc5_])
            {
               _loc4_.addItem(param2[String(param1[_loc5_])],param3,true,false);
            }
            _loc4_.updateState(param3 ? FormationBattleSlot.STATE_DRAG : FormationBattleSlot.STATE_UNUSE);
            _loc5_--;
         }
      }
      
      override public function dispose() : void
      {
         var _loc1_:FormationBattleSlot = null;
         for each(_loc1_ in this.formationSlots)
         {
            _loc1_.dispose();
         }
         this.formationSlots = null;
         super.dispose();
      }
   }
}

