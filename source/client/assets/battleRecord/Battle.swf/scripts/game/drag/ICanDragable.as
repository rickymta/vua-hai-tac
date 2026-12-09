package game.drag
{
   import flash.events.IEventDispatcher;
   
   public interface ICanDragable extends IEventDispatcher
   {
      
      function dragOver() : void;
      
      function getData() : Object;
   }
}

