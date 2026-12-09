package mmo.ui.control.slot
{
   import game.items.framework.consts.EquipmentsType;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   
   public class TreasureSlot extends EquipmentSlot
   {
      
      public function TreasureSlot(param1:int, param2:UISkin = null)
      {
         _equipClass = param1;
         super(param1,param2 ? param2 : this.getSlotBg());
      }
      
      override public function get toolTipData() : Object
      {
         return EquipmentsType.getTreasureNameByType(this._equipClass);
      }
      
      override protected function getSlotBg() : UISkin
      {
         var _loc1_:UISkin = null;
         switch(this._equipClass)
         {
            case 1:
               _loc1_ = UIManager.getUISkin("treasure1Slot");
               break;
            case 2:
               _loc1_ = UIManager.getUISkin("treasure2Slot");
               break;
            case 3:
               _loc1_ = UIManager.getUISkin("treasure3Slot");
               break;
            case 4:
               _loc1_ = UIManager.getUISkin("treasure4Slot");
               break;
            case 5:
               _loc1_ = UIManager.getUISkin("treasure5Slot");
               break;
            case 6:
               _loc1_ = UIManager.getUISkin("treasure6Slot");
         }
         return _loc1_;
      }
   }
}

