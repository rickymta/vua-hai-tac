package game.rooms.framework.templates
{
   public class AbstractRoomTemplate
   {
      
      protected var _xml:XML;
      
      public function AbstractRoomTemplate()
      {
         super();
      }
      
      public function set xml(param1:XML) : void
      {
         this._xml = param1;
      }
   }
}

