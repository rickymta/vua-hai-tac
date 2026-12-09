package controler.animation.ADT
{
   public interface IDefenseADT
   {
      
      function get uid() : uint;
      
      function getAttackValueByName(param1:uint) : int;
      
      function get attackKindsNumber() : uint;
      
      function get totalHurt() : int;
   }
}

