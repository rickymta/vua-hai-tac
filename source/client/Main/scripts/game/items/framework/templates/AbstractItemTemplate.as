package game.items.framework.templates
{
   public class AbstractItemTemplate
   {
      
      protected var _xml:XML;
      
      public function AbstractItemTemplate()
      {
         super();
      }
      
      public function set xml(param1:XML) : void
      {
         this._xml = param1;
      }
   }
}

