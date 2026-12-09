package mmo.ui.control.slot
{
   import game.items.framework.consts.EquipmentsType;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import util.DisplayHelper;
   
   public class PartnerDressSlot extends EquipmentSlot
   {
      
      public function PartnerDressSlot(param1:int, param2:UISkin = null)
      {
         super(param1);
         this.addSlotBackGround();
         DisplayHelper.removeFromStage(overbg);
         overbg = UIManager.getUISkin("fashionDressFocus");
         this.overbg.x = -3;
         this.overbg.y = -3;
      }
      
      override public function get toolTipData() : Object
      {
         return EquipmentsType.getPartnerDressNameByType(this._equipClass);
      }
      
      protected function addSlotBackGround() : void
      {
         var _loc1_:UISkin = null;
         var _loc2_:UISkin = null;
         var _loc3_:int = 0;
         if(this._slotbg)
         {
            _loc1_ = UIManager.getUISkin("slot_bg");
            _loc2_ = UIManager.getUISkin("partnerDressSlot");
            if(_loc2_ != null)
            {
               _loc3_ = this._slotbg.parent.getChildIndex(this._slotbg);
               DisplayHelper.removeFromStage(this._slotbg);
               this._slotbg = _loc2_;
               this.addChildAt(this._slotbg,_loc3_);
               this._slotbg.x = -(_loc2_.width - _loc1_.width) / 2;
               this._slotbg.y = -(_loc2_.height - _loc1_.height) / 2;
            }
         }
      }
      
      override public function setItem(param1:IBaseSlotItem, param2:Boolean = true, param3:Boolean = true, param4:Boolean = true, param5:Boolean = true) : void
      {
         super.setItem(param1,param2,param3,param4,param5);
         this._slotbg.visible = true;
      }
   }
}

