package display
{
   import flash.geom.Point;
   
   public interface IPlayerRole
   {
      
      function addBuff(param1:uint) : void;
      
      function removeBuff(param1:uint) : void;
      
      function get heartPoint() : Point;
      
      function get feetPoint() : Point;
      
      function get headPoint() : Point;
      
      function get uid() : uint;
   }
}

