package blacksmith.ui
{
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class EquipUpGoldUI extends UISprite
   {
      
      public var bagEquip:UnusedEquipmentList;
      
      public var upSp:EquipUpGradeGoldSp;
      
      public function EquipUpGoldUI()
      {
         super();
         this.initBagItems();
         this.initUpsp();
         var _loc1_:Label = new Label(Globalization.getString("equipUpgrade.30"),TextFormatLib.format_0x00FF00_14px,[FilterLib.glow_0x272727]);
         _loc1_.x = 16;
         _loc1_.y = 372;
         addChild(_loc1_);
      }
      
      private function initUpsp() : void
      {
         this.upSp = new EquipUpGradeGoldSp();
         this.upSp.x = 212;
         this.upSp.y = -4;
         addChild(this.upSp);
      }
      
      private function initBagItems() : void
      {
         this.bagEquip = new UnusedEquipmentList(202,370,3,6,3);
         this.bagEquip.x = 7;
         addChild(this.bagEquip);
      }
   }
}

