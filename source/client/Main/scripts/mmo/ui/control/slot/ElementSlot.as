package mmo.ui.control.slot
{
   import game.items.framework.consts.EquipmentsType;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class ElementSlot extends EquipmentSlot
   {
      
      public function ElementSlot(param1:int, param2:UISkin = null)
      {
         _equipClass = param1;
         super(param1,param2 ? param2 : this.getSlotBg());
      }
      
      override public function get toolTipData() : Object
      {
         return EquipmentsType.getElementNameByType(this._equipClass);
      }
      
      override protected function getSlotBg() : UISkin
      {
         var _loc1_:UISkin = null;
         switch(this._equipClass)
         {
            case 1:
               _loc1_ = UIManager.getUISkin("elementAttack");
               break;
            case 2:
               _loc1_ = UIManager.getUISkin("elementDefend");
               break;
            case 3:
               _loc1_ = UIManager.getUISkin("elementDefend");
               break;
            case 4:
               _loc1_ = UIManager.getUISkin("elementDefend");
               break;
            case 5:
               _loc1_ = UIManager.getUISkin("elementDefend");
               break;
            case 6:
               _loc1_ = UIManager.getUISkin("elementLife");
               break;
            case 7:
               _loc1_ = UIManager.getUISkin("elementSkill");
               break;
            case 8:
               _loc1_ = UIManager.getUISkin("elementSkill");
         }
         return _loc1_;
      }
   }
}

