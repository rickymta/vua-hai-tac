package game.mvc.module
{
   public interface IModulePart
   {
      
      function show(param1:Object) : void;
      
      function close() : void;
      
      function dispose() : void;
      
      function get isLive() : Boolean;
      
      function set isLive(param1:Boolean) : void;
   }
}

