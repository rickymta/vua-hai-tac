package game.items.framework.interfaces
{
   public interface IShipEquipmentInterface
   {
      
      function get type() : int;
      
      function get lvLimit() : int;
      
      function get baseLife() : int;
      
      function get basePhyAtt() : int;
      
      function get basePhyDef() : int;
      
      function get baseHR() : int;
      
      function get baseFT() : int;
      
      function get baseDod() : int;
      
      function get level() : int;
      
      function get canUpgrade() : int;
      
      function get strengthenID() : int;
   }
}

