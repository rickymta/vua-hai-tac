package blacksmith.ui
{
   import flash.display.Sprite;
   
   public class BlacksmithUI extends Sprite
   {
      
      public var heroList:HeroListPanel;
      
      public var equipmentList:EquipmentList;
      
      public var unuseEquipment:UnusedEquipmentList;
      
      public var refresh:RefreshPanelComponet;
      
      public function BlacksmithUI()
      {
         super();
         this.initHero();
         this.initEquipments();
         this.initUnuseEquipments();
         this.initRefresh();
      }
      
      private function initRefresh() : void
      {
         this.refresh = new RefreshPanelComponet();
         this.refresh.x = 243;
         this.refresh.y = 4;
         addChild(this.refresh);
      }
      
      private function initUnuseEquipments() : void
      {
         this.unuseEquipment = new UnusedEquipmentList();
         addChild(this.unuseEquipment);
         this.unuseEquipment.x = 7;
         this.unuseEquipment.y = 302;
      }
      
      private function initEquipments() : void
      {
         this.equipmentList = new EquipmentList();
         addChild(this.equipmentList);
         this.equipmentList.x = 126;
      }
      
      private function initHero() : void
      {
         this.heroList = new HeroListPanel();
         this.heroList.x = 7;
         addChild(this.heroList);
      }
   }
}

