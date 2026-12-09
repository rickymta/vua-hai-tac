package control.IInterface
{
   public interface IWarAction extends IResueAble
   {
      
      function start() : void;
      
      function stop() : void;
      
      function resume() : void;
      
      function dispose() : void;
      
      function get hasDispatched() : Boolean;
      
      function set hasDispatched(param1:Boolean) : void;
   }
}

