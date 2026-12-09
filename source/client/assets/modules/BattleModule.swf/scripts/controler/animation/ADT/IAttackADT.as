package controler.animation.ADT
{
   public interface IAttackADT
   {
      
      function get actorID() : uint;
      
      function get skillID() : uint;
      
      function get attackAction() : uint;
      
      function get underAttackers() : Array;
   }
}

