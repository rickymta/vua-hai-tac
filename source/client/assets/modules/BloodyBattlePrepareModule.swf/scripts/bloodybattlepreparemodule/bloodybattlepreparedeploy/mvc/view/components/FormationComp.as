package bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.view.components
{
   import bloodybattlepreparemodule.bloodybattlepreparedeploy.mvc.model.vo.FormationHeroVO;
   import bloodybattlepreparemodule.utils.Texture;
   import flash.filters.ColorMatrixFilter;
   import flash.utils.Dictionary;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   
   public class FormationComp extends UISprite
   {
      
      private var _formationSlots:UISprite;
      
      public function FormationComp()
      {
         var _loc3_:int = 0;
         var _loc4_:FormationSlot = null;
         super();
         var _loc1_:UISkin = addChild(UIManager.getUISkin(Texture.FORMATION_BG)) as UISkin;
         _loc1_.setSize(263,245);
         this._formationSlots = addChild(new UISprite()) as UISprite;
         this._formationSlots.x = 11;
         this._formationSlots.y = 4;
         var _loc2_:* = 2;
         while(_loc2_ >= 0)
         {
            _loc3_ = 0;
            while(_loc3_ < 3)
            {
               _loc4_ = this._formationSlots.addChild(new FormationSlot()) as FormationSlot;
               _loc4_.x = _loc2_ * (_loc4_.width + 7);
               _loc4_.y = _loc3_ * (_loc4_.width + 7);
               _loc3_++;
            }
            _loc2_--;
         }
      }
      
      public function updateDragable(param1:Boolean) : void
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
      
      public function updateData(param1:Array, param2:Dictionary, param3:Boolean) : void
      {
         var _loc4_:FormationHeroVO = null;
         var _loc5_:FormationSlot = null;
         var _loc6_:* = 8;
         while(_loc6_ > -1)
         {
            _loc5_ = this._formationSlots.getChildAt(_loc6_) as FormationSlot;
            _loc5_.clearInfo();
            _loc5_.updateState(FormationSlot.STATE_DRAG);
            if(param1[_loc6_])
            {
               _loc4_ = param2[String(param1[_loc6_])] as FormationHeroVO;
               _loc5_.addItem(_loc4_.hero,param3,true,true);
               _loc5_.updateSort(_loc4_.order);
            }
            _loc5_.dragable = param3;
            _loc6_--;
         }
      }
   }
}

