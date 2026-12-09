package game.behavior
{
   public interface IBehavior
   {
      
      function addBehaviorAt(param1:Object, ... rest) : void;
      
      function removeBehavior() : void;
      
      function checkUsed() : Boolean;
      
      function getTarget() : Object;
      
      function getArgs() : Array;
   }
}

