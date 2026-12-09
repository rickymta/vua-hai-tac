package game.drag
{
   import flash.events.IEventDispatcher;
   
   public interface IDropable extends IEventDispatcher
   {
      
      function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void;
   }
}

