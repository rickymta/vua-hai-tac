package controler.animation.baseAction
{
   public interface IAction
   {
      
      function start() : void;
      
      function stop() : void;
      
      function resume() : void;
      
      function dispose() : void;
      
      function get actionName() : String;
      
      function get hasDispatched() : Boolean;
      
      function set hasDispatched(param1:Boolean) : void;
   }
}

