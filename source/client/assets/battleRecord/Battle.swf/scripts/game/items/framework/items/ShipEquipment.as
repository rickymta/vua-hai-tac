package game.items.framework.items
{
   import game.items.framework.templates.Template_ShipEquipment;
   
   public class ShipEquipment extends Item
   {
      
      private var _reinforce_level:int;
      
      public function ShipEquipment(param1:*)
      {
         super(param1);
      }
      
      public function get reinforce_level() : int
      {
         return this._reinforce_level;
      }
      
      public function set reinforce_level(param1:int) : void
      {
         this._reinforce_level = param1;
      }
      
      public function get shipEquipmentTem() : Template_ShipEquipment
      {
         return this.template as Template_ShipEquipment;
      }
      
      public function get baseLife() : int
      {
         return this.shipEquipmentTem.baseLife;
      }
      
      public function get basePhyAtt() : int
      {
         return this.shipEquipmentTem.basePhyAtt;
      }
      
      public function get basePhyDef() : int
      {
         return this.shipEquipmentTem.basePhyDef;
      }
      
      public function get baseHR() : int
      {
         return this.shipEquipmentTem.baseHR;
      }
      
      public function get baseFT() : int
      {
         return this.shipEquipmentTem.baseFT;
      }
      
      public function get baseDod() : int
      {
         return this.shipEquipmentTem.baseDod;
      }
   }
}

